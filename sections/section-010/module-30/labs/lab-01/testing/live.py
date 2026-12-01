# The lab's own checks. check.py runs this file with wants(), git(),
# resolve() and the other helpers defined.

# The branch tips when the lab starts (fixed authors and dates).
MAIN = resolve('f6a80cb')
QUIET = resolve('66665fb')
EXPECTED = ['# Signal settings', '', 'Volume: 2', 'Tone: high', '', 'Repeat: every 5 seconds']


def merge_commit():
    """The newest commit on main, which must merge quiet-hours into main."""
    require_repository()
    tip = resolve('refs/heads/main')
    assert tip, 'There is no branch main'
    assert git('rev-parse', tip + '^@').split() == [MAIN, QUIET], 'The newest commit on main is not a merge of quiet-hours into main'
    return tip


if wants('merge-commit'):
    merge_commit()

if wants('resolved-content'):
    tip = merge_commit()
    lines = [line.rstrip() for line in git('show', tip + ':signals.md').splitlines()]
    assert not any(line.startswith(('<<<<<<<', '=======', '>>>>>>>')) for line in lines), 'signals.md still holds conflict markers'
    assert lines == EXPECTED, 'signals.md does not hold Volume: 2, Tone: high and Repeat: every 5 seconds'

if wants('merge-finished'):
    merge_commit()
    assert git_result('rev-parse', '--verify', '--quiet', 'MERGE_HEAD').returncode != 0, 'A merge is still in progress'
    assert git('symbolic-ref', '--quiet', 'HEAD') == 'refs/heads/main', 'You are not on the branch main'
    assert status_lines() == [], 'The working tree is not clean: commit or delete the leftover files'
