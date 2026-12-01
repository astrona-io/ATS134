# The lab's own checks. check.py runs this file with wants(), git(),
# resolve() and the other helpers defined.

# The branch tips when the lab starts (fixed authors and dates).
MAIN = resolve('6a38bc6')
SENSORS = resolve('1dc2d09')


def hotfix():
    """The one new commit on main."""
    require_repository()
    tip = resolve('refs/heads/main')
    assert tip and tip != MAIN, 'main has no new commit'
    assert git('rev-parse', tip + '^@').split() == [MAIN], 'main must hold exactly one new commit on top of its starting commit'
    return tip


if wants('hotfix-commit'):
    tip = hotfix()
    assert changed_files(tip) == ['checklist.md'], 'The hotfix commit must change checklist.md and nothing else'
    assert git('log', '-1', '--format=%s', tip) == 'Fix the checklist typo', 'The hotfix commit message is not "Fix the checklist typo"'
    text = git('show', tip + ':checklist.md')
    assert 'Check the fuel.' in text and 'Chek' not in text, 'checklist.md in the hotfix commit still has the typo'

if wants('release-tag'):
    tip = hotfix()
    assert git_result('rev-parse', '--verify', '--quiet', 'refs/tags/v1.0.1').returncode == 0, 'There is no tag v1.0.1'
    assert git('cat-file', '-t', 'refs/tags/v1.0.1') == 'tag', 'v1.0.1 is a lightweight tag; make an annotated tag'
    assert resolve('refs/tags/v1.0.1') == tip, 'v1.0.1 does not point to the hotfix commit'
    assert git('tag', '-l', '--format=%(contents:subject)', 'v1.0.1') == 'Hotfix release 1.0.1', 'The message of v1.0.1 is not "Hotfix release 1.0.1"'
    assert resolve('refs/tags/v1.0.0') == MAIN, 'v1.0.0 must still point to its old commit'

if wants('work-restored'):
    hotfix()
    assert git('symbolic-ref', '--quiet', 'HEAD') == 'refs/heads/add-sensors', 'You are not on the branch add-sensors'
    assert resolve('refs/heads/add-sensors') == SENSORS, 'add-sensors must still point to its starting commit; do not commit the unfinished work'
    assert status_lines() == [' M sensors.md'], 'sensors.md must be the only changed file, changed but not staged'
    assert read(WORKSPACE + '/sensors.md').splitlines()[-1].strip() == '- radar', 'The unfinished radar line is missing from sensors.md'
    assert git('stash', 'list') == '', 'The stash list is not empty'
