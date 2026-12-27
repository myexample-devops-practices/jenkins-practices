robocopy "C:\JenkinsConfig\JenkinsWorkspace\mysample-project-1-qa" "C:\JenkinsConfig\PipelineConfig\mysample-project-1\qa\Package\Content\D_C\Build\Jenkins\workspace\CICD\cicd\obj\Release\Package\PackageTmp" /e

echo off
cls
echo
set Folder=C:\JenkinsConfig\PipelineConfig\mysample-project-1\qa\Deploy
set ZIPFILE=%Folder%\mysample-project-1-qa.zip
set SrcFolder=C:\JenkinsConfig\PipelineConfig\mysample-project-1\qa\Package\*

@echo on

cd %Folder%

del %ZIPFILE%

"c:\Program Files\7-Zip\7z.exe" a %ZIPFILE% "%SrcFolder%"
