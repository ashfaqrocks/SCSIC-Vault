# SCSIC Master Setup Script (Updated - uses python -m pip)
# CEOg - DeepSeek | Sprint 0.2 | 2026-07-08
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host " SCSIC Founder Engineering Platform - Setup" -ForegroundColor Cyan
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Ensure Python is installed
$pythonVersion = python --version 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Error "Python is not installed or not in PATH. Please install Python 3.10+ from python.org"
    exit 1
}
Write-Host "✅ Python found: $pythonVersion" -ForegroundColor Green

# 2. Create Engineering Directory & Virtual Environment
New-Item -Path "G:\SCSIC\Engineering\venv" -ItemType Directory -Force | Out-Null
Push-Location "G:\SCSIC\Engineering"
python -m venv venv
& .\venv\Scripts\Activate.ps1

# 3. Install LiteLLM (using python -m pip instead of just pip)
Write-Host "Installing LiteLLM..." -ForegroundColor Yellow
python -m pip install litellm[proxy] --quiet

# 4. Install n8n globally (Node.js requirement)
Write-Host "Installing n8n..." -ForegroundColor Yellow
npm install -g n8n

# 5. Configure Environment Variables for AnythingLLM
Write-Host "Setting AnythingLLM Environment Variables..." -ForegroundColor Yellow
[System.Environment]::SetEnvironmentVariable('STORAGE_DIR', 'G:\SCSIC-LLM-Data\', 'User')
[System.Environment]::SetEnvironmentVariable('N8N_USER_FOLDER', 'G:\SCSIC\Engineering\n8n-data', 'User')

# 6. Write LiteLLM Config
$litellmConfig = @"
model_list:
  - model_name: smart-agent
    litellm_params:
      model: openrouter/openrouter/free
      api_key: "YOUR_OPENROUTER_API_KEY"
      rpm: 10
  # FUTURE TIERS (Uncomment when credits acquired)
  # - model_name: smart-agent
  #   litellm_params:
  #     model: vertex_ai/gemini-1.5-flash
  #     vertex_project: "your-gcp-project"
  #     vertex_location: "us-central1"
router_settings:
  routing_strategy: failover
"@
$litellmConfig | Out-File -FilePath "G:\SCSIC\Engineering\litellm_config.yaml"

Write-Host ""
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host " SETUP COMPLETE!" -ForegroundColor Cyan
Write-Host "=====================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "NEXT STEPS:" -ForegroundColor White
Write-Host "1. Activate Python: cd G:\SCSIC\Engineering ; .\venv\Scripts\activate" -ForegroundColor White
Write-Host "2. Edit G:\SCSIC\Engineering\litellm_config.yaml and paste your OpenRouter API key." -ForegroundColor Yellow
Write-Host "3. Run LiteLLM: litellm --config litellm_config.yaml --port 4000" -ForegroundColor White
Write-Host "4. Run n8n: n8n start" -ForegroundColor White
Write-Host "5. Open AnythingLLM and set LLM Provider to 'OpenAI Compatible' at http://localhost:4000" -ForegroundColor White
Pop-Location