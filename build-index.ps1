$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$distPath = Join-Path $root "dist"
$pagesPath = Join-Path $distPath "pages"
$introPath = Join-Path $root "textes\intro.md"

function Convert-Paragraph([string]$text) {
  $latexBlocks = [Collections.Generic.List[string]]::new()
  $protected = [Regex]::Replace($text, '\$\$.+?\$\$|\$.+?\$', {
    param($m)
    $latexBlocks.Add($m.Value)
    return "___LATEX$($latexBlocks.Count-1)___"
  })

  $encoded = [System.Net.WebUtility]::HtmlEncode($protected.Trim())
  $encoded = [Regex]::Replace($encoded, "\*\*(.+?)\*\*", "<strong>`$1</strong>")

  for ($i = 0; $i -lt $latexBlocks.Count; $i++) {
    $encoded = $encoded.Replace("___LATEX${i}___", $latexBlocks[$i])
  }

  return "<p>$encoded</p>"
}

function Convert-Markdown([string]$content) {
  $result = [Collections.Generic.List[string]]::new()
  $paragraph = [Collections.Generic.List[string]]::new()

  function Write-Paragraph {
    if ($paragraph.Count -eq 0) { return }
    $result.Add((Convert-Paragraph ($paragraph -join " ")))
    $paragraph.Clear()
  }

  foreach ($line in ($content -split "`r?`n")) {
    $displayMathMatch = [Regex]::Match($line.Trim(), '^\$\$(?<formula>.+?)\$\$$')
    if ($displayMathMatch.Success) {
      Write-Paragraph
      $formula = $displayMathMatch.Groups["formula"].Value.Replace("<", "&lt;").Replace(">", "&gt;")
      $result.Add('<div class="math-display">$$' + $formula + '$$</div>')
    } elseif ($line -match "^\s*#{1,5}\s*$") {
      Write-Paragraph
    } elseif ($line -match "^\s*(#{1,5})\s+(.+?)\s*$") {
      Write-Paragraph
      $level = [Math]::Min($Matches[1].Length + 1, 6)
      $heading = [System.Net.WebUtility]::HtmlEncode($Matches[2].Trim("* ").Trim())
      $result.Add("<h$level>$heading</h$level>")
    } elseif ([string]::IsNullOrWhiteSpace($line)) {
      Write-Paragraph
    } else {
      $paragraph.Add($line.Trim())
    }
  }
  Write-Paragraph
  return ($result -join "`n")
}

if (-not (Test-Path -LiteralPath $introPath -PathType Leaf)) {
  throw "Texte introuvable : $introPath"
}
$intro = Convert-Markdown (Get-Content -Raw -LiteralPath $introPath)

$pageOrder = @(
  "mecanique-classique.html"
  "mecanique-des-fluides.html"
  "thermodynamique-classique.html"
  "thermodynamique-statistique.html"
  "optique.html"
  "electromagnetisme.html"
  "relativite-restreinte.html"
  "relativite-generale.html"
  "mecanique-quantique.html"
  "physique-des-particules.html"
)

$entries = Get-ChildItem -LiteralPath $pagesPath -Filter "*.html" -File |
  Where-Object { (Get-Content -Raw -LiteralPath $_.FullName) -notmatch '<meta name="site-index" content="false">' } |
  Sort-Object { $pageOrder.IndexOf($_.Name) }, Name |
  ForEach-Object {
    $content = Get-Content -Raw -LiteralPath $_.FullName
    if ($content -notmatch "<h1[^>]*>\s*(?<title>.*?)\s*</h1>") {
      throw "La page $($_.Name) doit contenir un titre h1."
    }
    [PSCustomObject]@{
      Title = [System.Net.WebUtility]::HtmlDecode($Matches.title)
      Url = "pages/$($_.Name)"
    }
  }
$links = ($entries | ForEach-Object {
  $title = [System.Net.WebUtility]::HtmlEncode($_.Title)
  "            <li><a href=`"$($_.Url)`">$title</a></li>"
}) -join "`n"
$count = $entries.Count

$output = @"
<!doctype html>
<html lang="fr">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Security-Policy" content="default-src 'self'; script-src 'self' https://cdn.jsdelivr.net 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; font-src 'self' https://cdn.jsdelivr.net; connect-src 'self'; base-uri 'none'">
    <meta name="description" content="Une page locale pour organiser des ressources de physique.">
    <title>Toute la Physique</title>
    <link rel="stylesheet" href="styles.css">
    <script>
      window.MathJax = {
        tex: { inlineMath: [['`$','`$'], ['\\(','\\)']], displayMath: [['`$`$','`$`$'], ['\\[','\\]']] },
        svg: { fontCache: 'global' }
      };
    </script>
    <script id="MathJax-script" async src="https://cdn.jsdelivr.net/npm/mathjax@3.2.2/es5/tex-mml-chtml.js"></script>
  </head>
  <body>
    <header class="site-header">
      <div class="container">
        <p class="eyebrow">Carnet d'exploration</p>
        <h1>Toute la Physique</h1>
        <p class="intro">Un point de départ simple pour classer des cours, des images et des programmes.</p>
      </div>
    </header>
    <main class="container">
      <section class="panel intro-content" aria-labelledby="intro-title">
        <p class="eyebrow">Point de départ</p>
        <h2 id="intro-title">Avant de commencer</h2>
        $intro
      </section>
      <section class="panel" aria-labelledby="topics-title">
        <div class="section-heading">
          <div><p class="eyebrow">Les domaines</p><h2 id="topics-title">Pages de physique</h2></div>
          <span class="count">$count liens</span>
        </div>
        <ul class="link-list">
$links
        </ul>
      </section>
      <section class="resource-grid" aria-label="Ressources">
        <article class="panel resource-card">
          <p class="eyebrow">À regarder</p><h2>Schémas pédagogiques</h2>
          <p>Des sources d'images et de schémas à sélectionner pour expliquer les phénomènes.</p>
          <ul class="resource-list">
            <li><a href="https://commons.wikimedia.org/wiki/Category:Physics" target="_blank" rel="noopener noreferrer">Photos de physique sur Wikimedia Commons</a></li>
            <li><a href="https://commons.wikimedia.org/wiki/Category:Physics_diagrams" target="_blank" rel="noopener noreferrer">Schémas scientifiques</a></li>
          </ul>
        </article>
        <article class="panel resource-card">
          <p class="eyebrow">À expérimenter</p><h2>Simulations et outils</h2>
          <p>Des simulations locales et des outils externes classés par usage.</p>
          <ul class="resource-list">
            <li><a href="progjava/Pendule.html">Simulation locale : pendule simple</a></li>
            <li><a href="progjava/Double-Pendule.html">Simulation locale : Double Pendule</a></li>
            <li><a href="progjava/random_walk.html">Simulation locale : marche aléatoire</a></li>
            <li><a href="progjava/Binet.html">Simulation locale : orbites gravitationnelles</a></li>
            <li><a href="progjava/resonance.html">Simulation locale : phénomène de résonance</a></li>
            <li><a href="progjava/Resonnance_RLC.html">Simulation locale : courbee de résonance RLC</a></li>
            <li><a href="progjava/tableau_periodique.html">Simulation locale : tableau périodique</a></li>
            <li><a href="progjava/Equilibre_reaction.html">Simulation locale : équilibre chimique</a></li>
            <li><a href="progjava/gazpiston.html">Simulation locale : équilibre thermodynamique entre deux gaz</a></li>
            <li><a href="https://www.scilab.org/" target="_blank" rel="noopener noreferrer">Scilab</a></li>
          </ul>
        </article>
      </section>
      <section class="panel support-panel" aria-labelledby="support-title">
        <div>
          <p class="eyebrow">Faire vivre le projet</p>
          <h2 id="support-title">Soutenir le projet sur Tipeee</h2>
          <p>Ce site, mes simulations et mes vidéos sont produits bénévolement et sans pub. Si ce travail vous est utile, vous pouvez m'aider à dégager plus de temps pour créer.</p>
          <p class="support-note">Merci beaucoup ! Soutien libre, sans obligation, non éligible à déduction fiscale.</p>
        </div>
        <a class="support-button" href="https://fr.tipeee.com/benbennymathsphysique/" target="_blank" rel="noopener noreferrer">Soutenir sur Tipeee</a>
      </section>
    </main>
    <footer class="site-footer"><div class="container"><p>Version locale — la liste des pages est lue dans le dossier pages.</p></div></footer>
  </body>
</html>
"@
[IO.File]::WriteAllText((Join-Path $distPath "index.html"), $output, [Text.UTF8Encoding]::new($false))
Write-Host "Index généré dans dist/index.html depuis les pages HTML présentes dans dist/pages."
