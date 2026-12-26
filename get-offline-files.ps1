# Downloads the OCR engine and the language data into a "vendor" folder.
# Run it once, from the folder where reader.html is (or any folder), then upload the "vendor" folder to the Notion-Widgets repo.
# Add or remove language codes here: eng spa fra deu ita por jpn chi_sim
$langs = @("eng", "spa", "jpn")

$ErrorActionPreference = "Stop"
$cdn = "https://cdn.jsdelivr.net/npm"
$root = Join-Path (Get-Location) "vendor\tesseract"
New-Item -ItemType Directory -Force (Join-Path $root "core") | Out-Null
New-Item -ItemType Directory -Force (Join-Path $root "lang") | Out-Null

$files = @(
  @("$cdn/tesseract.js@5/dist/tesseract.min.js", "tesseract.min.js"),
  @("$cdn/tesseract.js@5/dist/worker.min.js", "worker.min.js"),
  @("$cdn/tesseract.js-core@5/tesseract-core.wasm.js", "core\tesseract-core.wasm.js"),
  @("$cdn/tesseract.js-core@5/tesseract-core-simd.wasm.js", "core\tesseract-core-simd.wasm.js"),
  @("$cdn/tesseract.js-core@5/tesseract-core-lstm.wasm.js", "core\tesseract-core-lstm.wasm.js"),
  @("$cdn/tesseract.js-core@5/tesseract-core-simd-lstm.wasm.js", "core\tesseract-core-simd-lstm.wasm.js")
)
foreach ($l in $langs) {
  $files += ,@("$cdn/@tesseract.js-data/$l/4.0.0_best_int/$l.traineddata.gz", "lang\$l.traineddata.gz")
}
foreach ($f in $files) {
  $dest = Join-Path $root $f[1]
  Write-Host "Downloading $($f[1]) ..."
  Invoke-WebRequest -Uri $f[0] -OutFile $dest
}
Write-Host ""
Write-Host "Done. Upload the 'vendor' folder (next to reader.html) to your GitHub repo."
