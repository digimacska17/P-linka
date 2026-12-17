$ErrorActionPreference = 'Stop'
$root = 'C:\Users\softm\OneDrive\Dokumentumok\P' + [char]0x00E1 + 'linka'
Set-Location -LiteralPath $root
$utf8 = [System.Text.UTF8Encoding]::new($false)
$log = Join-Path $root 'scripts\tmp-ascii-summary.txt'
[System.IO.File]::WriteAllText($log, 'started', $utf8)

try {
  $up = 'P' + [char]0x00C1 + 'LINKA'
  [System.IO.File]::WriteAllText($log, 'stage:pairs', $utf8)
  $pairs = @(
    @($up + '_', 'PALINKA_'),
    @($up + '-BUILD-ID', 'PALINKA-BUILD-ID'),
    @($up + '-CPU', 'PALINKA-CPU'),
    @($up + '-SOURCE', 'PALINKA-SOURCE'),
    @($up + '-Launcher', 'PALINKA-Launcher'),
    @($up + '-Setup', 'PALINKA-Setup'),
    @($up + '-QuickPlay', 'PALINKA-QuickPlay'),
    @($up + '-CORE', 'PALINKA-CORE'),
    @($up + '.desktop', 'PALINKA.desktop'),
    @($up + '.lnk', 'PALINKA.lnk'),
    @($up + ' (quick play).lnk', 'PALINKA (quick play).lnk')
  )

  $skipExact = @('CHANGELOG.md', 'README.md', 'README.en.md', 'scripts/tmp-audit.txt', 'scripts/tmp-ascii-ids.ps1')
  $binExt = @('.png', '.ico', '.zip', '.exe', '.dll', '.woff', '.woff2', '.gz', '.jpg', '.jpeg', '.webp', '.pdf', '.bin', '.dat', '.pak', '.mp3', '.ogg')

  $changed = 0
  [System.IO.File]::WriteAllText($log, 'stage:targets', $utf8)
  $targets = @(git grep -l -e ($up + '_') -e ($up + '-') -e ($up + '\.') -- . ':(exclude)CHANGELOG.md' ':(exclude)README.md' ':(exclude)README.en.md' ':(exclude)scripts/tmp-ascii-summary.txt' ':(exclude)scripts/tmp-ascii-ids.ps1')
  foreach ($rel in $targets) {
    [System.IO.File]::WriteAllText($log, "stage:file $rel", $utf8)
    try {
      $full = Join-Path $root ($rel -replace '/', '\')
      $text = [System.IO.File]::ReadAllText($full)
      $orig = $text
      foreach ($pair in $pairs) { $text = $text.Replace($pair[0], $pair[1]) }
      if ($text -ne $orig) {
        [System.IO.File]::WriteAllText($full, $text, $utf8)
        $changed++
      }
    } catch {
      [System.IO.File]::AppendAllText($log, "`nERR $rel :: $($_.Exception.Message)", $utf8)
    }
  }
  [System.IO.File]::WriteAllText($log, "loop done, files rewritten: $changed", $utf8)

  $sum = @()
  [System.IO.File]::WriteAllText($log, 'stage:summary', $utf8)
  $sum += "files rewritten: $changed"
  $left = (git grep -l -e ($up + '_') -e ($up + '-') -- . ':(exclude)CHANGELOG.md' ':(exclude)README.md' ':(exclude)README.en.md' ':(exclude)scripts/tmp-ascii-summary.txt' | Measure-Object).Count
  $sum += "accented separator leftovers (files): $left"
  $idFiles = (git grep -l 'PALINKA_BUILD_ID' | Measure-Object).Count
  $sum += "files with ASCII PALINKA_BUILD_ID: $idFiles"
  $setupFiles = (git grep -l 'PALINKA-Setup' | Measure-Object).Count
  $sum += "files with ASCII PALINKA-Setup: $setupFiles"
  foreach ($needle in @('PALINKA-BUILD-ID', 'PALINKA-CPU', 'PALINKA-SOURCE', 'PALINKA-Launcher', 'PALINKA-QuickPlay', 'PALINKA-CORE', 'PALINKA.desktop', 'PALINKA.lnk', 'PALINKA_TEST_')) {
    $n = (git grep -l -F $needle -- . ':(exclude)CHANGELOG.md' ':(exclude)README.md' ':(exclude)README.en.md' ':(exclude)scripts/tmp-ascii-ids.ps1' | Measure-Object).Count
    $sum += "$needle in files: $n"
  }
  [System.IO.File]::WriteAllLines($log, $sum, $utf8)
} catch {
  [System.IO.File]::WriteAllText($log, ('ERROR: ' + $_.Exception.Message), $utf8)
  throw
}
