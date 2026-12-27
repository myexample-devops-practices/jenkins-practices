robocopy "C:\JenkinsConfig\JenkinsWorkspace\mysample-project-2-qa" "C:\JenkinsConfig\PipelineConfig\mysample-project-2\qa\Package\Content\D_C\Build\Jenkins\workspace\CICD\cicd\obj\Release\Package\PackageTmp" /e

echo off
cls
echo
set Folder=C:\JenkinsConfig\PipelineConfig\mysample-project-2\qa\Deploy
set ZIPFILE=%Folder%\mysample-project-2-qa.zip
set SrcFolder=C:\JenkinsConfig\PipelineConfig\mysample-project-2\qa\Package\*

@echo on

cd %Folder%

del %ZIPFILE%

"c:\Program Files\7-Zip\7z.exe" a %ZIPFILE% "%SrcFolder%"
