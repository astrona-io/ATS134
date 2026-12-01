# The lab's own checks. check.py runs this file with wants(), git(),
# resolve() and the other helpers defined.

# The branch tips when the lab starts (fixed authors and dates).
SCHEDULE = resolve('7c0d897')
CONTACTS = resolve('f94a4ca')


def main_tip():
    require_repository()
    tip = resolve('refs/heads/main')
    assert tip, 'There is no branch main'
    return tip


def merge_parents():
    """The parents of the newest commit on main."""
    return git('rev-parse', main_tip() + '^@').split()


if wants('fast-forward'):
    first_parent_line = git('rev-list', '--first-parent', main_tip()).split()
    assert SCHEDULE in first_parent_line, 'main did not take in add-schedule as a fast-forward'

if wants('merge-commit'):
    assert merge_parents() == [SCHEDULE, CONTACTS], 'The newest commit on main is not a merge of add-contacts on top of add-schedule'
    assert git('log', '-1', '--format=%s', main_tip()) == 'Merge the contact list', 'The merge commit message is not "Merge the contact list"'

if wants('branches-deleted'):
    assert merge_parents() == [SCHEDULE, CONTACTS], 'Merge both branches into main first'
    assert resolve('refs/heads/add-schedule') is None, 'The branch add-schedule still exists'
    assert resolve('refs/heads/add-contacts') is None, 'The branch add-contacts still exists'
    assert git('symbolic-ref', '--quiet', 'HEAD') == 'refs/heads/main', 'You are not on the branch main'
    assert status_lines() == [], 'The working tree is not clean'
