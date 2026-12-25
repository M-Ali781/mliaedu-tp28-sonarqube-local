$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($env:SONAR_TOKEN)) {
    throw 'Définir SONAR_TOKEN dans la session PowerShell après avoir généré le jeton dans SonarQube.'
}

mvn.cmd -B clean verify org.sonarsource.scanner.maven:sonar-maven-plugin:5.5.0.6356:sonar `
    '-Dsonar.host.url=http://localhost:9000' `
    "-Dsonar.token=$env:SONAR_TOKEN"

if ($LASTEXITCODE -ne 0) {
    throw "L'analyse SonarQube a échoué (code $LASTEXITCODE)."
}

Write-Host 'Analyse terminée. Ouvrir http://localhost:9000/dashboard?id=tp28-sonarqube-local'
