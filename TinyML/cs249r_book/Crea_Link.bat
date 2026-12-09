@echo off

set "FM_OMEGAT=\cs249r_Omegat\"
set "FM_AIBOOK=\cs249r_book\"

cls
setlocal enabledelayedexpansion

for %%F in (
  books\index-vol1.qmd
  books\index-vol2.qmd
  books\index-vol3.qmd
  books\README.md
  books\DATA_PROVENANCE.md
  books\404.qmd

  books\vol1\README.md

  books\vol1\index.qmd
  books\vol1\parts\summaries.yml

  books\vol1\parts\build_principles.qmd
  books\vol1\parts\deploy_principles.qmd
  books\vol1\parts\foundations_principles.qmd
  books\vol1\parts\optimize_principles.qmd


  books\vol1\frontmatter\about.qmd
  books\vol1\frontmatter\_conventions.qmd
  books\vol1\frontmatter\acknowledgements.qmd
  books\vol1\frontmatter\ai_use.qmd
  books\vol1\frontmatter\author_note.qmd
  books\vol1\frontmatter\dedication.qmd
  books\vol1\frontmatter\foreword.qmd
  books\vol1\frontmatter\notation.qmd


  books\vol1\tex\before-body-includes.tex
  books\vol1\tex\copyright.tex
  books\vol1\tex\frontmatter.tex
  books\vol1\tex\halftitle.tex
  books\vol1\tex\theme-colors.tex
  books\vol1\tex\theme-colors-copyedit.tex

  books\vol1\01_introduction\01_introduction.qmd
  books\vol1\01_introduction\introduction_studysheet.tex
  
  books\vol1\02_system_paradigms\02_system_paradigms.qmd
  books\vol1\03_ml_lifecycle\03_ml_lifecycle.qmd
  books\vol1\04_data_engineering\04_data_engineering.qmd

  books\config\shared\base\citation-style.yml
  books\config\shared\base\crossref-labels.yml
  books\config\shared\base\custom-numbered-blocks.yml
  books\config\shared\base\execute-env.yml

  books\vol1\README.md
  books\shared\backmatter\glossary\README.md

  books\shared\README.md
  books\shared\STRUCTURE.md
  
  books\shared\_includes\tables\_table_1_physical_plant_state_actuation_and_kinematic_topology.qmd
  books\shared\_includes\tables\_table_2_rigid_body_contact_mechanics_friction_cones_and_centroidal_dynamics.qmd
  books\shared\_includes\tables\_table_3_geometry_spatial_transformations_and_perception_projections.qmd
  books\shared\_includes\tables\_table_4_classical_and_modern_control_state_space_observers_cbf_qps.qmd
  books\shared\_includes\tables\_table_5_deep_learning_for_robotics_diffusion_policies_act_vlas.qmd
  books\shared\_includes\tables\_table_6_embedded_systems_silicon_real_time_thermal_and_hardware_safety.qmd
  books\shared\_includes\tables\_table_cross_discipline_disambiguation_and_traditional_warts.qmd
  books\shared\_includes\tables\_table_general.qmd
  books\shared\_includes\tables\_table_governing_relationships.qmd
  books\shared\_includes\tables\_table_quick_reference_resolving_collisions.qmd
  books\shared\_includes\tables\_table_the_degradation_equation.qmd
  books\shared\_includes\tables\_table_the_energy_corollary.qmd
  books\shared\_includes\tables\_table_the_iron_law_of_ml_systems.qmd

  
  books\shared\_includes\_ai_use_body.qmd
  books\shared\_includes\_living_textbook.qmd

  books\shared\frontmatter\socratiq\socratiq.qnd

  books\shared\backmatter\glossary\README.md

  books\shared\tex\after-body-includes.tex
  books\shared\tex\header-includes.tex
  books\vol1\tex\layout-fixes.tex
  books\shared\tex\mlsys-stack-prototype.tex
  books\shared\tex\unnumbered-chapter-counters.tex  

  slides\vol1.qmd
  slides\404.qmd
  slides\index.qmd
  slides\README.md
  slides\teaching.qmd
  slides\tinyml.qmd
  slides\tinyml-applications.qmd
  slides\tinyml-deploying.qmd
  slides\tinyml-fundamentals.qmd
  slides\tinyml-mlops.qmd
  slides\mlsysim_tutorial.tex
  
) do (
    set "percorso=%%F"
    set /a contatore=0
    set "temp=!percorso:\=;!"
    set "blocchi="!temp:;=" "!""
    for %%A in (!blocchi!) do ( set /a contatore+=1 )
    set /a contatore+=2
    set /a contatoreB=!contatore!-2
 
    set "prefisso="
    for /L %%I in (1,1,!contatore!) do ( set "prefisso=!prefisso!..\" )

    set "prefissoB="
    for /L %%I in (1,1,!contatoreB!) do ( set "prefissoB=!prefissoB!..\" )
    
	set "intero=%%F"
	set "nome=%%~nF"
	set "estensione=%%~xF"

	:: Rimuove nome ed estensione dalla fine per isolare il solo percorso relativo
	call set "solo_path=%%intero:!nome!!estensione!=%%"

    mkdir       .%FM_OMEGAT%source\cs249r_book\!solo_path!  2> NUL
    Echo.	

Rem    echo Percorso: !percorso!, Backslash: !contatore!, BackslashB: !contatoreB!, Prefisso: !prefisso!, PrefissoB: !prefissoB!
Rem	Echo Altro "Full=%%~pF, Var=%%F, Nome= %%~nF, Estensione=%%~xF "
Rem	for %%X in ("%%F") do Echo "risultato_senza_ext=%%~pX ovvero %%F"
		
Rem del /Q      .!FM_OMEGAT!source\cs249r_book\%%F_it.md       2> NUL
    del /Q      .!FM_OMEGAT!source\cs249r_book\!solo_path!%%~nF_it%%~xF       2> NUL
	
Rem mklink      .!FM_OMEGAT!source\cs249r_book\%%F_it.md         !prefisso!cs249r_book\%%F.md
    mklink      .!FM_OMEGAT!source\cs249r_book\!solo_path!%%~nF_it%%~xF  !prefisso!cs249r_book\!solo_path!%%~nF%%~xF
    
	
Rem del /Q        .%FM_AIBOOK%%%F_it.md       2> NUL
    del /Q        .%FM_AIBOOK%!solo_path!%%~nF_it%%~xF       2> NUL
	
Rem mklink        .%FM_AIBOOK%%%F_it.md     !prefissoB!cs249r_Omegat\target\cs249r_book\%%F_it.md
    mklink        .%FM_AIBOOK%!solo_path!%%~nF_it%%~xF      !prefissoB!cs249r_Omegat\target\cs249r_book\!solo_path!%%~nF_it%%~xF
    Echo ----.
)

Echo.

Rem goto NotExec

del /Q  .%FM_AIBOOK%books\vol1\covers\cover-hardcover-book-vol1_it.png   2> NUL
mklink  .%FM_AIBOOK%books\vol1\covers\cover-hardcover-book-vol1_it.png   ..\..\..\..%FM_OMEGAT%Docs\vol1\covers\cover-hardcover-book-vol1_it.png

del /Q  .%FM_AIBOOK%books\vol1\covers\cover-image-title-vol1_it.png      2> NUL
mklink  .%FM_AIBOOK%books\vol1\covers\cover-image-title-vol1_it.png     ..\..\..\..%FM_OMEGAT%Docs\vol1\covers\cover-image-title-vol1_it.png

del /Q  .%FM_AIBOOK%books\vol1\covers\hardcover-mockup-vol1_it.png       2> NUL
mklink  .%FM_AIBOOK%books\vol1\covers\hardcover-mockup-vol1_it.png      ..\..\..\..%FM_OMEGAT%Docs\vol1\covers\hardcover-mockup-vol1_it.png

cls

Rem Rinomina e copia se NON esiste *_org E i file originali sono identici
IF NOT EXIST                                          .%FM_AIBOOK%books\config\_quarto-pdf-vol1_org.yml (
   fc /b ".%FM_OMEGAT%Docs\_quarto-pdf-vol1_org.yml" ".%FM_AIBOOK%books\config\_quarto-pdf-vol1.yml" >nul
   if errorlevel 1 (
   	echo I file PDF  sono diversi o si e' verificato un errore.
   ) else (
     rename        .%FM_AIBOOK%books\config\_quarto-pdf-vol1.yml _quarto-pdf-vol1_org.yml
       del /Q      .%FM_AIBOOK%books\config\_quarto-pdf-vol1.yml   2> NUL
     mklink        .%FM_AIBOOK%books\config\_quarto-pdf-vol1.yml    ..\..\..%FM_OMEGAT%Docs\_quarto-pdf-vol1_it.yml
  )
)


IF NOT EXIST                                   .%FM_AIBOOK%books\shared\assets\styles\epub\callouts_org.css (
    fc /b ".%FM_OMEGAT%Docs\callouts_org.css" ".%FM_AIBOOK%books\shared\assets\styles\epub\callouts.css" >nul
    if errorlevel 1 (
    	echo I file callouts.css  sono diversi o si e' verificato un errore.
    ) else (
      del /Q  .%FM_AIBOOK%books\shared\assets\styles\epub\callouts_it.css   2> NUL
      mklink  .%FM_AIBOOK%books\shared\assets\styles\epub\callouts_it.css     ..\..\..\..\..\..%FM_OMEGAT%Docs\callouts_it.css
    )
)

IF NOT EXIST                                            .%FM_AIBOOK%books\config\_quarto-epub-vol1_org.yml (
    fc /b ".%FM_OMEGAT%Docs\_quarto-epub-vol1_org.yml" ".%FM_AIBOOK%books\config\_quarto-epub-vol1.yml" >nul
    if errorlevel 1 (
        echo I file EPUB sono diversi o si e' verificato un errore.
    ) else (
       IF NOT EXIST .%FM_AIBOOK%books\config\_quarto-epub-vol1_org.yml (
          rename .%FM_AIBOOK%books\config\_quarto-epub-vol1.yml _quarto-epub-vol1_org.yml
       )
         del /Q      .%FM_AIBOOK%books\config\_quarto-epub-vol1.yml   2> NUL
       mklink        .%FM_AIBOOK%books\config\_quarto-epub-vol1.yml    ..\..\..%FM_OMEGAT%Docs\_quarto-epub-vol1_it.yml
    )
)

IF NOT EXIST                                            .%FM_AIBOOK%books\config\_quarto-html-vol1_org.yml (
    fc /b ".%FM_OMEGAT%Docs\_quarto-html-vol1_org.yml" ".%FM_AIBOOK%books\config\_quarto-html-vol1.yml" >nul
    if errorlevel 1 (
        echo I file HTML sono diversi o si e' verificato un errore.
    ) else (
       IF NOT EXIST .%FM_AIBOOK%books\config\_quarto-html-vol1_org.yml (
          rename .%FM_AIBOOK%books\config\_quarto-html-vol1.yml _quarto-html-vol1_org.yml
       )
         del /Q      .%FM_AIBOOK%books\config\_quarto-html-vol1.yml   2> NUL
       mklink        .%FM_AIBOOK%books\config\_quarto-html-vol1.yml    ..\..\..%FM_OMEGAT%Docs\_quarto-html-vol1_it.yml
    )
)

:NotExec

goto :EOF

:EOF

