#!/usr/bin/env python3
"""Offline tests for the PR submission and verification helpers."""

import importlib.util
from pathlib import Path
import unittest
from unittest.mock import patch


SPEC = importlib.util.spec_from_file_location("submit_pr", Path(__file__).with_name("submit_pr.py"))
submit_pr = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(submit_pr)


def pull_request():
    return {
        "number": 12,
        "title": "Test proof",
        "state": "open",
        "merged_at": None,
        "merge_commit_sha": None,
        "head": {"ref": "proof/test", "sha": "a" * 40},
        "base": {"sha": "b" * 40},
    }


def workflow_run(attempt=1, status="completed", conclusion="success", sha=None):
    return {
        "id": 100 + attempt,
        "run_attempt": attempt,
        "head_sha": sha or "a" * 40,
        "status": status,
        "conclusion": conclusion,
        "created_at": f"2026-01-01T00:00:0{attempt}Z",
        "html_url": f"https://example.test/run/{100 + attempt}",
    }


class SubmitPrTests(unittest.TestCase):
    def test_wait_selects_the_submitted_head(self):
        pr = pull_request()
        other = workflow_run(sha="c" * 40, conclusion="failure")
        current = workflow_run()

        def fake_api(token, method, path, payload=None, **kwargs):
            if path.endswith("/pulls/12"):
                return pr
            if "/actions/runs?" in path:
                return {"workflow_runs": [other, current]}
            raise AssertionError(path)

        with patch.object(submit_pr, "api", side_effect=fake_api):
            result = submit_pr.wait_for_pr_verification("token", "owner/repo", pr, 0, 1, 30)
        self.assertIs(result, pr)

    def test_wait_reruns_a_failed_attempt_only_once(self):
        pr = pull_request()
        failed = workflow_run(attempt=1, conclusion="failure")
        succeeded = workflow_run(attempt=2, conclusion="success")
        responses = [[failed], [failed], [succeeded]]
        reruns = []

        def fake_api(token, method, path, payload=None, **kwargs):
            if path.endswith("/pulls/12"):
                return pr
            if "/actions/runs?" in path:
                return {"workflow_runs": responses.pop(0)}
            if path.endswith("/actions/runs/101/rerun-failed-jobs"):
                reruns.append(path)
                return {}
            raise AssertionError(path)

        with (patch.object(submit_pr, "api", side_effect=fake_api),
              patch.object(submit_pr, "pause", return_value=None)):
            result = submit_pr.wait_for_pr_verification("token", "owner/repo", pr, 1, 1, 30)
        self.assertIs(result, pr)
        self.assertEqual(len(reruns), 1)
        self.assertFalse(responses)

    def test_terminal_failure_is_not_retried_without_authorization(self):
        pr = pull_request()
        failed = workflow_run(conclusion="failure")

        def fake_api(token, method, path, payload=None, **kwargs):
            if path.endswith("/pulls/12"):
                return pr
            if "/actions/runs?" in path:
                return {"workflow_runs": [failed]}
            raise AssertionError(path)

        with (patch.object(submit_pr, "api", side_effect=fake_api),
              patch.object(submit_pr, "report_failed_jobs") as report):
            with self.assertRaisesRegex(RuntimeError, "PR verification failed"):
                submit_pr.wait_for_pr_verification("token", "owner/repo", pr, 0, 1, 30)
        report.assert_called_once_with("token", "owner/repo", 101)

    def test_merge_refuses_a_changed_head(self):
        pr = pull_request()
        changed = pull_request()
        changed["head"] = {"ref": "proof/test", "sha": "d" * 40}

        with patch.object(submit_pr, "api", return_value=changed) as api:
            with self.assertRaisesRegex(RuntimeError, "base or head changed"):
                submit_pr.merge_verified_pr("token", "owner/repo", pr)
        api.assert_called_once()

    def test_main_wait_requires_the_exact_merge_sha(self):
        merge_sha = "e" * 40
        other = workflow_run(sha="f" * 40, conclusion="failure")
        merged = workflow_run(sha=merge_sha)

        def fake_api(token, method, path, payload=None, **kwargs):
            self.assertIn("branch=main", path)
            return {"workflow_runs": [other, merged]}

        with patch.object(submit_pr, "api", side_effect=fake_api):
            result = submit_pr.wait_for_main_verification("token", "owner/repo", merge_sha, 1, 30)
        self.assertEqual(result["head_sha"], merge_sha)


if __name__ == "__main__":
    unittest.main()
