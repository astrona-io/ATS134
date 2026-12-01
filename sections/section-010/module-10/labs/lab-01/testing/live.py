# The lab's own checks. check.py runs this file with wants(), git(),
# resolve() and the other helpers defined.

# The tip of main when the lab starts (fixed authors and dates).
START = resolve('5a7f27b')


def feature_commit():
    """The one commit add-antenna adds on top of the starting main."""
    require_repository()
    tip = resolve('refs/heads/add-antenna')
    assert tip, 'There is no branch add-antenna'
    assert git('rev-parse', tip + '^@').split() == [START], 'add-antenna must hold exactly one commit on top of the starting main'
    return tip


if wants('feature-branch'):
    tip = feature_commit()
    assert changed_files(tip) == ['antenna.md'], 'The commit on add-antenna must add antenna.md and nothing else'
    assert git('log', '-1', '--format=%s', tip) == 'Describe the antenna', 'The commit message on add-antenna is not "Describe the antenna"'

if wants('back-on-main'):
    feature_commit()
    assert git('symbolic-ref', '--quiet', 'HEAD') == 'refs/heads/main', 'You are not on the branch main'
    assert resolve('refs/heads/main') == START, 'main no longer points to its starting commit'
    assert status_lines() == [], 'The working tree is not clean'

if wants('old-branch-deleted'):
    require_repository()
    assert resolve('refs/heads/old-sketch') is None, 'The branch old-sketch still exists'
    assert resolve('refs/heads/main') == START, 'main no longer points to its starting commit'
