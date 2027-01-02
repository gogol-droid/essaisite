$ErrorActionPreference = "Stop"
$root = $PSScriptRoot
$distPath = Join-Path $root "dist"
$distPagesPath = Join-Path $distPath "pages"
if (-not (Test-Path -LiteralPath $distPagesPath -PathType Container)) {
  New-Item -ItemType Directory -Path $distPagesPath -Force | Out-Null
}

$pages = @(
  @{ Page = "mecanique-classique-exemples-calculs.html"; Title = "Exemple de mouvement à force centrale"; Text = "MecaniqueClassique_Gravitation.md"; Parent = "mecanique-classique.html"; ParentTitle = "Mécanique classique"; Index = $false },
  @{ Page = "mecanique-classique-exemples-oscillateur.html"; Title = "Oscillateur harmonique"; Text = "MecaniqueClassique_Oscillateur.md"; Parent = "mecanique-classique.html"; ParentTitle = "Mécanique classique"; Index = $false },
  @{ Page = "mecanique-classique.html"; Title = "Mécanique classique"; Text = "MecaniqueClassique.md"; Photo = "illustMecaClass.png"; Caption = "Elle explique la quasi totalité des phénomènes physiques de notre quotidien, mais ne représente qu'une infime fraction de la réalité fondamentale de l'Univers."; Width = 437; Height = 497 },
  @{ Page = "thermodynamique-classique.html"; Title = "Thermodynamique classique"; Text = "Thermodynamique.md"; Photo = "illustThermoClass.png"; Caption = "Pour produire un travail, il faut (au moins) une différence de température."; Width = 446; Height = 431 },
  @{ Page = "thermodynamique-classique-exemples-equilibre.html"; Title = "Température d'équilibre entre deux corps"; Text = "souspage1Thermo.md"; Parent = "thermodynamique-classique.html"; ParentTitle = "Thermodynamique classique"; Index = $false; Eyebrow = "Exemple de calcul" },
  @{ Page = "thermodynamique-classique-exemples-pression.html"; Title = "La pression d'équilibre entre deux compartiments"; Text = "souspage2Thermo.md"; Parent = "thermodynamique-classique.html"; ParentTitle = "Thermodynamique classique"; Index = $false; Eyebrow = "Exemple de calcul" },
  @{ Page = "thermodynamique-statistique.html"; Title = "Thermodynamique statistique"; Text = "ThermodynamiqueStatistique.md"; Photo = "illustThermoStat.png"; Caption = "Le démon de Maxwell cherchant à violer le second principe de la thermodynamique."; Width = 567; Height = 802 },
  @{ Page = "thermodynamique-statistique-exemples-potentiel.html"; Title = "Potentiel chimique et équilibre thermodynamique"; Text = "ThermoStat_potentielchimique.md"; Parent = "thermodynamique-statistique.html"; ParentTitle = "Thermodynamique statistique"; Index = $false; Eyebrow = "Approfondissement" },
  @{ Page = "ThermoStatGazParfait.html"; Title = "Gaz parfait classique : statistique de Maxwell-Boltzmann"; Text = "ThermoStatGazParfait.md"; Parent = "thermodynamique-statistique.html"; ParentTitle = "Thermodynamique statistique"; Index = $false; Eyebrow = "Approfondissement" },
  @{ Page = "ThermoStatCorpsNoir.html"; Title = "Corps noir et gaz de photons"; Text = "ThermoStatCorpsNoir.md"; Parent = "thermodynamique-statistique.html"; ParentTitle = "Thermodynamique statistique"; Index = $false; Eyebrow = "Approfondissement" },
  @{ Page = "ThermoStatFermi.html"; Title = "Distribution de Fermi-Dirac"; Text = "ThermoStatFermi.md"; Parent = "thermodynamique-statistique.html"; ParentTitle = "Thermodynamique statistique"; Index = $false; Eyebrow = "Approfondissement" },
  @{ Page = "ThermoStatMarcheAleatoire.html"; Title = "Marche aléatoire et diffusion"; Text = "ThermoStatMarcheAleatoire.md"; Parent = "thermodynamique-statistique.html"; ParentTitle = "Thermodynamique statistique"; Index = $false; Eyebrow = "Approfondissement" },
  @{ Page = "mecanique-quantique.html"; Title = "Mécanique quantique"; Text = "MecaniqueQuantique.md"; Photo = "illustMecaQ.png"; Caption = "Illustration de Mécanique quantique."; Width = 1125; Height = 630 },
  @{ Page = "mecanique-quantique-formalisme.html"; Title = "Formalisme quantique"; Text = "MecaQ_Formalisme.md"; Parent = "mecanique-quantique.html"; ParentTitle = "Mécanique quantique"; Index = $false; Eyebrow = "Sous-page 1" },
  @{ Page = "mecanique-quantique-dynamique.html"; Title = "Dynamique quantique"; Text = "MecaQ_dynamique.md"; Parent = "mecanique-quantique.html"; ParentTitle = "Mécanique quantique"; Index = $false; Eyebrow = "Sous-page 2" },
  @{ Page = "electromagnetisme.html"; Title = "Électromagnétisme"; Text = "Electromag.md"; Photo = "illustElectromag.png"; Caption = "Benjamin Franklin en 1752, mène une expérience qui conduira à l'invention du paratonnerre."; Width = 818; Height = 630 },
  @{ Page = "electromagnetisme-sources.html"; Title = "Sources des champs électromagnétiques"; Text = "sources_champs_electromagnetiques.md"; Parent = "electromagnetisme.html"; ParentTitle = "Électromagnétisme"; Index = $false; Eyebrow = "Sous-page 1" },
  @{ Page = "electromagnetisme-matiere.html"; Title = "Le champ électromagnétique et la matière"; Text = "champ_electromagnetique_matiere.md"; Parent = "electromagnetisme.html"; ParentTitle = "Électromagnétisme"; Index = $false; Eyebrow = "Sous-page 2" },
  @{ Page = "electromagnetisme-circuits-electriques.html"; Title = "Circuits électriques : des champs aux dipôles"; Text = "Champ_Electromagnetique_Circuits_Electriques.md"; Parent = "electromagnetisme.html"; ParentTitle = "Électromagnétisme"; Index = $false; Eyebrow = "Sous-page 3" },
  @{ Page = "relativite-restreinte.html"; Title = "Relativité restreinte"; Text = "Relativite.md"; Photo = "illustRelatRest.png"; Caption = "Illustration de la relativité restreinte."; Width = 832; Height = 682 },
  @{ Page = "relativite-generale.html"; Title = "Relativité générale"; Text = "RelativiteGen.md"; Photo = "IllustRelatGen.png"; Caption = "Illustration de la relativité générale."; Width = 700; Height = 487 },
  @{ Page = "optique.html"; Title = "Optique"; Text = "Optique.md"; Photo = "illustOptic.png"; Caption = "Illustration de l'optique."; Width = 4032; Height = 3024 },
  @{ Page = "physique-des-particules.html"; Title = "Physique des particules"; Text = "PhysParticule.md"; Photo = "illustPhysParticule.png"; Caption = "Illustration de la physique des particules."; Width = 612; Height = 582 },
  @{ Page = "mecanique-des-fluides.html"; Title = "Mécanique des fluides"; Text = "Mecafluide.md"; Photo = "Mecafluide.png"; Caption = "On commencera par l'eau sèche (sans viscosité, sans tension superficielle) et on finira par l'eau qui mouille."; Width = 1060; Height = 790 }
)

function Convert-Paragraph([string]$text) {
  # 1. On protège les formules LaTeX avant tout encodage
  $latexBlocks = [Collections.Generic.List[string]]::new()
  $protected = [Regex]::Replace($text, '(?s:\$\$.*?\$\$|\\\[.*?\\\]|\$.*?\$|\\\(.*?\\\))', {
    param($m)
    $formula = [Regex]::Replace($m.Value, '\\\\(?=[A-Za-z])', '\')
    $latexBlocks.Add($formula)
    return "___LATEX$($latexBlocks.Count-1)___"
  })

  $encoded = [System.Net.WebUtility]::HtmlEncode($protected.Trim())
  $encoded = [Regex]::Replace($encoded, "\*\*(.+?)\*\*", "<strong>`$1</strong>")
  $encoded = [Regex]::Replace($encoded, '(?<!\*)\*([^*]+?)\*(?!\*)', "<em>`$1</em>")

  $pageLinks = [Collections.Generic.List[string]]::new()
  $encoded = [Regex]::Replace($encoded, '\[(?<label>[^\]]+)\]\((?<path>[^)]+\.html)\)', {
    param($m)
    $route = $m.Groups["path"].Value
    $page = $pages | Where-Object { $_.Page.Replace("\", "/") -eq $route } | Select-Object -First 1
    if ($page) {
      $href = $route
    } elseif ($route -match '(?i)^progjava[\\/](?<fileName>[a-z0-9._-]+\.html)$') {
      $fileName = $Matches.fileName
      $programPath = Join-Path $root "progjava\$fileName"
      if (-not (Test-Path -LiteralPath $programPath -PathType Leaf)) {
        throw "Programme mentionné mais introuvable : $programPath"
      }
      $href = "../progjava/$fileName"
    } else {
      throw "Lien vers une page introuvable : $route"
    }
    $pageLinks.Add("<a href=`"$href`">$($m.Groups["label"].Value)</a>")
    return "___PAGELINK$($pageLinks.Count-1)___"
  })

  # 2. Gestion des liens progjava (ton code d'origine)
  $programPattern = '(?i)(?:[a-z]:[\\/]+Users[\\/]+[^\\/\r\n]+[\\/]+(?:OneDrive[\\/]+Documents[\\/]+)?PagePerso[\\/]+)?progjava[\\/]+([a-z0-9._-]+\.html)'
  foreach ($match in [Regex]::Matches($text, $programPattern)) {
    $fileName = $match.Groups[1].Value
    $programPath = Join-Path $root "progjava\$fileName"
    if (-not (Test-Path -LiteralPath $programPath -PathType Leaf)) {
      throw "Programme mentionné mais introuvable : $programPath"
    }
    $encodedMention = [System.Net.WebUtility]::HtmlEncode($match.Value)
    $link = "<a href=`"../progjava/$fileName`">$fileName</a>"
    $encoded = $encoded.Replace($encodedMention, $link)
  }

  # 3. On restaure les formules LaTeX sans les encoder
  for ($i = 0; $i -lt $latexBlocks.Count; $i++) {
    $formula = $latexBlocks[$i].Replace("<", "&lt;").Replace(">", "&gt;")
    $encoded = $encoded.Replace("___LATEX${i}___", $formula)
  }
  for ($i = 0; $i -lt $pageLinks.Count; $i++) {
    $encoded = $encoded.Replace("___PAGELINK${i}___", $pageLinks[$i])
  }

  return "<p>$encoded</p>"
}

function Convert-Markdown([string]$content) {
  $result = [Collections.Generic.List[string]]::new()
  $paragraph = [Collections.Generic.List[string]]::new()
  $listItems = [Collections.Generic.List[string]]::new()
  $content = [Regex]::Replace($content, '\\([#*_{}])', {
    param($m)
    $m.Groups[1].Value
  })
  $lines = $content -split "`r?`n"

  function Write-Paragraph {
    if ($paragraph.Count -eq 0) { return }
    $result.Add((Convert-Paragraph ($paragraph -join " ")))
    $paragraph.Clear()
  }

  function Write-List {
    if ($listItems.Count -eq 0) { return }
    $items = foreach ($item in $listItems) {
      "<li>$((Convert-Paragraph $item) -replace '^<p>|</p>$', '')</li>"
    }
    $result.Add("<ul>`n$($items -join "`n")`n</ul>")
    $listItems.Clear()
  }

  function Convert-TableRow([string]$line) {
    return @($line.Trim().Trim('|').Split('|') | ForEach-Object { $_.Trim() })
  }

  for ($lineIndex = 0; $lineIndex -lt $lines.Count; $lineIndex++) {
    $line = $lines[$lineIndex]
    if (
      $line -match '^\s*\|.+\|\s*$' -and
      $lineIndex + 1 -lt $lines.Count -and
      $lines[$lineIndex + 1] -match '^\s*\|[\s:|-]+\|\s*$'
    ) {
      $headers = @(Convert-TableRow $line)
      $separators = @(Convert-TableRow $lines[$lineIndex + 1])
      if ($headers.Count -ne $separators.Count -or @($separators | Where-Object { $_ -notmatch '^:?-{3,}:?$' }).Count -gt 0) {
        throw "Séparateur de tableau Markdown invalide à la ligne $($lineIndex + 2)."
      }

      Write-List
      Write-Paragraph
      $tableHtml = [Collections.Generic.List[string]]::new()
      $tableHtml.Add('<div class="table-scroll" role="region" aria-label="Tableau" tabindex="0">')
      $tableHtml.Add('<table><thead><tr>')
      foreach ($header in $headers) {
        $tableHtml.Add("<th scope=`"col`">$((Convert-Paragraph $header) -replace '^<p>|</p>$', '')</th>")
      }
      $tableHtml.Add('</tr></thead><tbody>')

      $lineIndex += 2
      while ($lineIndex -lt $lines.Count -and $lines[$lineIndex] -match '^\s*\|.+\|\s*$') {
        $cells = @(Convert-TableRow $lines[$lineIndex])
        if ($cells.Count -ne $headers.Count) {
          throw "Nombre de cellules incorrect dans le tableau Markdown à la ligne $($lineIndex + 1)."
        }
        $tableHtml.Add('<tr>')
        foreach ($cell in $cells) {
          $tableHtml.Add("<td>$((Convert-Paragraph $cell) -replace '^<p>|</p>$', '')</td>")
        }
        $tableHtml.Add('</tr>')
        $lineIndex++
      }
      $lineIndex--
      $tableHtml.Add('</tbody></table></div>')
      $result.Add(($tableHtml -join "`n"))
      continue
    }

    if ($line -match '^\s*(?:-{3,}|\*{3,}|_{3,})\s*$') {
      Write-List
      Write-Paragraph
      $result.Add("<hr>")
      continue
    }

    $displayMathMatch = [Regex]::Match($line.Trim(), '^\$\$(?<formula>.+?)\$\$$')
    if ($displayMathMatch.Success) {
      Write-List
      Write-Paragraph
      $formula = $displayMathMatch.Groups["formula"].Value.Replace("<", "&lt;").Replace(">", "&gt;")
      $result.Add('<div class="math-display">$$' + $formula + '$$</div>')
    } elseif ($line.Trim() -eq '$$') {
      Write-List
      Write-Paragraph
      $formulaLines = [Collections.Generic.List[string]]::new()
      $lineIndex++
      while ($lineIndex -lt $lines.Count -and $lines[$lineIndex].Trim() -ne '$$') {
        $formulaLines.Add($lines[$lineIndex].Trim())
        $lineIndex++
      }
      if ($lineIndex -ge $lines.Count) {
        throw "Bloc LaTeX non fermé dans le fichier Markdown."
      }
      $formula = ($formulaLines -join "`n").Replace("<", "&lt;").Replace(">", "&gt;")
      $result.Add('<div class="math-display">$$' + $formula + '$$</div>')
    } else {
      $imageMatch = [Regex]::Match($line.Trim(), '^!\[(?<alt>[^\]]+)\]\((?<path>\.\./photos/(?<file>[A-Za-z0-9._-]+\.png))\)$')
      if ($imageMatch.Success) {
        Write-List
        Write-Paragraph
        $imagePath = Join-Path $root "photos\$($imageMatch.Groups["file"].Value)"
        if (-not (Test-Path -LiteralPath $imagePath -PathType Leaf)) {
          throw "Image mentionnée mais introuvable : $imagePath"
        }
        $alt = [System.Net.WebUtility]::HtmlEncode($imageMatch.Groups["alt"].Value)
        $path = $imageMatch.Groups["path"].Value
        $result.Add("<figure class=`"topic-figure`"><img class=`"topic-image`" src=`"$path`" alt=`"$alt`" loading=`"lazy`"><figcaption>$alt</figcaption></figure>")
      } elseif ($line -match '^\s*>\s?(?<text>.*)$') {
        Write-List
        Write-Paragraph
        $quoteParagraphs = [Collections.Generic.List[string]]::new()
        $quoteLines = [Collections.Generic.List[string]]::new()
        while ($lineIndex -lt $lines.Count -and $lines[$lineIndex] -match '^\s*>\s?(?<text>.*)$') {
          $quoteText = $Matches["text"]
          if ([string]::IsNullOrWhiteSpace($quoteText)) {
            if ($quoteLines.Count -gt 0) {
              $quoteParagraphs.Add((Convert-Paragraph ($quoteLines -join " ")))
              $quoteLines.Clear()
            }
          } else {
            $quoteLines.Add($quoteText.Trim())
          }
          $lineIndex++
        }
        if ($quoteLines.Count -gt 0) {
          $quoteParagraphs.Add((Convert-Paragraph ($quoteLines -join " ")))
        }
        $lineIndex--
        $result.Add("<blockquote>$($quoteParagraphs -join "`n")</blockquote>")
      } elseif ($line -match "^\s*-\s+(.+?)\s*$") {
        Write-Paragraph
        $listItems.Add($Matches[1])
      } elseif ($line -match "^\s*#{1,5}\s*$") {
        Write-List
        Write-Paragraph
      } elseif ($line -match "^\s*(#{1,5})\s+(.+?)\s*$") {
        Write-List
        Write-Paragraph
        $level = [Math]::Min($Matches[1].Length + 1, 4)
        $heading = [System.Net.WebUtility]::HtmlEncode($Matches[2].Trim("* ").Trim())
        # On ne doit pas encoder le LaTeX dans les titres non plus
        $result.Add("<h$level>$heading</h$level>")
      } elseif ([string]::IsNullOrWhiteSpace($line)) {
        Write-Paragraph
      } else {
        Write-List
        $paragraph.Add($line.Trim())
      }
    }
  }
  Write-List
  Write-Paragraph
  return ($result -join "`n")
}

foreach ($entry in $pages) {
  $title = [System.Net.WebUtility]::HtmlEncode($entry.Title)
  $pagePath = Join-Path $distPagesPath $entry.Page
  $pageDirectory = Split-Path -Parent $pagePath
  if (-not (Test-Path -LiteralPath $pageDirectory -PathType Container)) {
    New-Item -ItemType Directory -Path $pageDirectory -Force | Out-Null
  }
  $relativeRoot = "../" * (($entry.Page -split "[\\/]").Count)
  $stylesheet = "${relativeRoot}styles.css"
  $content = "<p>Cette page est prête à accueillir un texte et une illustration.</p>"
  if ($entry.Text) {
    $textPath = Join-Path $root "textes\$($entry.Text)"
    if (-not (Test-Path -LiteralPath $textPath)) { throw "Texte introuvable : $textPath" }
    $content = Convert-Markdown (Get-Content -Raw -LiteralPath $textPath)
  }
  $media = ""
  if ($entry.Photo) {
    $photoPath = Join-Path $root "photos\$($entry.Photo)"
    if (-not (Test-Path -LiteralPath $photoPath)) { throw "Photo introuvable : $photoPath" }
    $caption = [System.Net.WebUtility]::HtmlEncode($entry.Caption)
    $media = @"
        <figure class="topic-figure">
          <img class="topic-image" src="${relativeRoot}photos/$($entry.Photo)" width="$($entry.Width)" height="$($entry.Height)" alt="Illustration de $title" loading="lazy">
          <figcaption>$caption</figcaption>
        </figure>
"@
  }
  $returnHref = "../index.html"
  $returnTitle = "Toute la Physique"
  if ($entry.Parent) {
    $returnHref = $entry.Parent
    $returnTitle = $entry.ParentTitle
  }
  $returnTitle = [System.Net.WebUtility]::HtmlEncode($returnTitle)
  $topReturn = ""
  if ($entry.Parent) {
    $topReturn = "`n        <nav class=`"topic-navigation`" aria-label=`"Navigation de la page`"><a href=`"$returnHref`">← Retour à $returnTitle</a></nav>"
  }
  $eyebrow = "Domaine de physique"
  if ($entry.Eyebrow) {
    $eyebrow = $entry.Eyebrow
  } elseif ($entry.Parent) {
    $eyebrow = "Exemple de calcul"
  }
  $indexMetadata = ""
  if ($entry.Index -eq $false) {
    $indexMetadata = "`n    <meta name=`"site-index`" content=`"false`">"
  }
  $output = @"
<!doctype html>
<html lang="fr">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta http-equiv="Content-Security-Policy" content="default-src 'self'; script-src 'self' https://cdn.jsdelivr.net 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; font-src 'self' https://cdn.jsdelivr.net; connect-src 'self'; base-uri 'none'">$indexMetadata
    <title>$title — Toute la Physique</title>
    <link rel="stylesheet" href="$stylesheet">
    <script>
      window.MathJax = {
        tex: { inlineMath: [['`$','`$'], ['\\(','\\)']], displayMath: [['`$`$','`$`$'], ['\\[','\\]']] },
        svg: { fontCache: 'global' }
      };
    </script>
    <script id="MathJax-script" async src="https://cdn.jsdelivr.net/npm/mathjax@3.2.2/es5/tex-mml-chtml.js"></script>
  </head>
  <body>
    <main class="container">
      <section class="panel topic-page">
        <p class="eyebrow">$eyebrow</p>
        <h1>$title</h1>$topReturn
        $media
        <div class="topic-content">$content</div>
        <p><a href="$returnHref">← Retour à $returnTitle</a></p>
      </section>
    </main>
  </body>
</html>
"@
  [IO.File]::WriteAllText($pagePath, $output, [Text.UTF8Encoding]::new($false))
}

Write-Host "Pages générées depuis les fichiers textes/*.md avec support LaTeX."
