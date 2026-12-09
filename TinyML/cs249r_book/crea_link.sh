#!/bin/bash

FM_OMEGAT="/cs249r_Omegat/"
FM_AIBOOK="/cs249r_book/"

clear

FILES=(
  "books/index-vol1.qmd"
  "books/index-vol2.qmd"
  "books/index-vol3.qmd"
  "books/README.md"
  "books/DATA_PROVENANCE.md"
  "books/404.qmd"
  "books/vol1/README.md"
  "books/vol1/index.qmd"
  "books/vol1/parts/summaries.yml"
  "books/vol1/parts/build_principles.qmd"
  "books/vol1/parts/deploy_principles.qmd"
  "books/vol1/parts/foundations_principles.qmd"
  "books/vol1/parts/optimize_principles.qmd"
  "books/vol1/frontmatter/about.qmd"
  "books/vol1/frontmatter/_conventions.qmd"
  "books/vol1/frontmatter/acknowledgements.qmd"
  "books/vol1/frontmatter/ai_use.qmd"
  "books/vol1/frontmatter/author_note.qmd"
  "books/vol1/frontmatter/dedication.qmd"
  "books/vol1/frontmatter/foreword.qmd"
  "books/vol1/frontmatter/notation.qmd"
  "books/vol1/tex/before-body-includes.tex"
  "books/vol1/tex/copyright.tex"
  "books/vol1/tex/frontmatter.tex"
  "books/vol1/tex/halftitle.tex"
  "books/vol1/tex/theme-colors.tex"
  "books/vol1/tex/theme-colors-copyedit.tex"
  "books/vol1/01_introduction/01_introduction.qmd"
  "books/vol1/01_introduction/introduction_studysheet.tex"
  "books/vol1/02_system_paradigms/02_system_paradigms.qmd"
  "books/vol1/03_ml_lifecycle/03_ml_lifecycle.qmd"
  "books/vol1/04_data_engineering/04_data_engineering.qmd"
  "books/config/shared/base/citation-style.yml"
  "books/config/shared/base/crossref-labels.yml"
  "books/config/shared/base/custom-numbered-blocks.yml"
  "books/config/shared/base/execute-env.yml"
  "books/vol1/README.md"
  "books/shared/backmatter/glossary/README.md"
  "books/shared/README.md"
  "books/shared/STRUCTURE.md"
  "books/shared/_includes/tables/_table_1_physical_plant_state_actuation_and_kinematic_topology.qmd"
  "books/shared/_includes/tables/_table_2_rigid_body_contact_mechanics_friction_cones_and_centroidal_dynamics.qmd"
  "books/shared/_includes/tables/_table_3_geometry_spatial_transformations_and_perception_projections.qmd"
  "books/shared/_includes/tables/_table_4_classical_and_modern_control_state_space_observers_cbf_qps.qmd"
  "books/shared/_includes/tables/_table_5_deep_learning_for_robotics_diffusion_policies_act_vlas.qmd"
  "books/shared/_includes/tables/_table_6_embedded_systems_silicon_real_time_thermal_and_hardware_safety.qmd"
  "books/shared/_includes/tables/_table_cross_discipline_disambiguation_and_traditional_warts.qmd"
  "books/shared/_includes/tables/_table_general.qmd"
  "books/shared/_includes/tables/_table_governing_relationships.qmd"
  "books/shared/_includes/tables/_table_quick_reference_resolving_collisions.qmd"
  "books/shared/_includes/tables/_table_the_degradation_equation.qmd"
  "books/shared/_includes/tables/_table_the_energy_corollary.qmd"
  "books/shared/_includes/tables/_table_the_iron_law_of_ml_systems.qmd"
  "books/shared/_includes/_ai_use_body.qmd"
  "books/shared/_includes/_living_textbook.qmd"
  "books/shared/frontmatter/socratiq/socratiq.qnd"
  "books/shared/backmatter/glossary/README.md"
  "books/shared/tex/after-body-includes.tex"
  "books/shared/tex/header-includes.tex"
  "books/vol1/tex/layout-fixes.tex"
  "books/shared/tex/mlsys-stack-prototype.tex"
  "books/shared/tex/unnumbered-chapter-counters.tex"
  "slides/vol1.qmd"
  "slides/404.qmd"
  "slides/index.qmd"
  "slides/README.md"
  "slides/teaching.qmd"
  "slides/tinyml.qmd"
  "slides/tinyml-applications.qmd"
  "slides/tinyml-deploying.qmd"
  "slides/tinyml-fundamentals.qmd"
  "slides/tinyml-mlops.qmd"
  "slides/mlsysim_tutorial.tex"

)

for percorso in "${FILES[@]}"; do
    # Isola percorso della cartella, nome del file ed estensione
    solo_path="$(dirname "$percorso")/"
    filename="$(basename "$percorso")"
    nome="${filename%.*}"
    estensione=".${filename##*.}"

    # Calcola il numero di blocchi/cartelle per risalire i livelli
    IFS='/' read -ra blocchi <<< "$percorso"
    contatore=$(( ${#blocchi[@]} + 2 ))
    contatoreB=$(( contatore - 2 ))

    prefisso=""
    for ((i=1; i<=contatore; i++)); do
        prefisso="${prefisso}../"
    done

    prefissoB=""
    for ((i=1; i<=contatoreB; i++)); do
        prefissoB="${prefissoB}../"
    done

    # Crea la cartella di destinazione se non esiste
    mkdir -p ".${FM_OMEGAT}source/cs249r_book/${solo_path}"
    echo ""

    # Crea il link simbolico nella cartella OmegaT (ln -sf sovrascrive se esiste già)
    ln -sf "${prefisso}cs249r_book/${solo_path}${nome}${estensione}" ".${FM_OMEGAT}source/cs249r_book/${solo_path}${nome}_it${estensione}"

    # Crea il link simbolico nella cartella AIBOOK
    ln -sf "${prefissoB}cs249r_Omegat/target/cs249r_book/${solo_path}${nome}_it${estensione}" ".${FM_AIBOOK}${solo_path}${nome}_it${estensione}"

    echo "----."
done

echo ""

# Link per le copertine (crea la cartella se non presente per evitare errori)
mkdir -p ".${FM_AIBOOK}books/vol1/covers"
ln -sf "../../../..${FM_OMEGAT}Docs/vol1/covers/cover-hardcover-book-vol1_it.png" ".${FM_AIBOOK}books/vol1/covers/cover-hardcover-book-vol1_it.png"
ln -sf "../../../..${FM_OMEGAT}Docs/vol1/covers/cover-image-title-vol1_it.png"    ".${FM_AIBOOK}books/vol1/covers/cover-image-title-vol1_it.png"
ln -sf "../../../..${FM_OMEGAT}Docs/vol1/covers/hardcover-mockup-vol1_it.png"     ".${FM_AIBOOK}books/vol1/covers/hardcover-mockup-vol1_it.png"


# ln -sf "../../../../cs249r_Omegat/Docs/vol1/covers/cover-hardcover-book-vol1_it.png" "./cs249r_book/books/vol1/covers/cover-hardcover-book-vol1_it.png"
# ln -sf "../../../../cs249r_Omegat/Docs/vol1/covers/cover-image-title-vol1_it.png" "./cs249r_book/books/vol1/covers/cover-image-title-vol1_it.png"
# ln -sf "../../../../cs249r_Omegat/Docs/vol1/covers/hardcover-mockup-vol1_it.png" "./cs249r_book/books/vol1/covers/hardcover-mockup-vol1_it.png"
# 
# ln -sf "../../../../cs249r_Omegat/Docs/vol1/covers/cover-hardcover-book-vol1_it.png" "./cover-hardcover-book-vol1_it.png"
# ln -sf "../../../../cs249r_Omegat/Docs/vol1/covers/cover-image-title-vol1_it.png"    "./cover-image-title-vol1_it.png"
# ln -sf "../../../../cs249r_Omegat/Docs/vol1/covers/hardcover-mockup-vol1_it.png"     "./hardcover-mockup-vol1_it.png"


clear

# Funzione di supporto per gestire il controllo binario e il backup dei file di configurazione
aggiorna_config() {
    local file_org="$1"
    local file_target="$2"
    local file_it="$3"
    local messaggio_errore="$4"
    local rinomina="$5"

    if [ ! -e "$file_org" ]; then
        # cmp -s equivale a fc /b >nul (confronto byte per byte silenzioso)
        if cmp -s "$file_it_org" "$file_target"; then
            if [ "$rinomina" = "true" ]; then
                mv "$file_target" "$file_org"
            fi
            ln -sf "$file_it" "$file_target"
        else
            echo "$messaggio_errore"
        fi
    fi
}

# Controllo e link per PDF
file_it_org=".${FM_OMEGAT}Docs/_quarto-pdf-vol1_org.yml"
aggiorna_config \
    ".${FM_AIBOOK}books/config/_quarto-pdf-vol1_org.yml" \
    ".${FM_AIBOOK}books/config/_quarto-pdf-vol1.yml" \
    "../../..${FM_OMEGAT}Docs/_quarto-pdf-vol1_it.yml" \
    "I file PDF sono diversi o si e' verificato un errore." \
    "true"

# Controllo e link per callouts.css
if [ ! -e ".${FM_AIBOOK}books/shared/assets/styles/epub/callouts_org.css" ]; then
    if cmp -s ".${FM_OMEGAT}Docs/callouts_org.css" ".${FM_AIBOOK}books/shared/assets/styles/epub/callouts.css"; then
        ln -sf "../../../../../..${FM_OMEGAT}Docs/callouts_it.css" ".${FM_AIBOOK}books/shared/assets/styles/epub/callouts_it.css"
    else
        echo "I file callouts.css sono diversi o si e' verificato un errore."
    fi
fi

# Controllo e link per EPUB
file_it_org=".${FM_OMEGAT}Docs/_quarto-epub-vol1_org.yml"
aggiorna_config \
    ".${FM_AIBOOK}books/config/_quarto-epub-vol1_org.yml" \
    ".${FM_AIBOOK}books/config/_quarto-epub-vol1.yml" \
    "../../..${FM_OMEGAT}Docs/_quarto-epub-vol1_it.yml" \
    "I file EPUB sono diversi o si e' verificato un errore." \
    "true"

# Controllo e link per HTML
file_it_org=".${FM_OMEGAT}Docs/_quarto-html-vol1_org.yml"
aggiorna_config \
    ".${FM_AIBOOK}books/config/_quarto-html-vol1_org.yml" \
    ".${FM_AIBOOK}books/config/_quarto-html-vol1.yml" \
    "../../..${FM_OMEGAT}Docs/_quarto-html-vol1_it.yml" \
    "I file HTML sono diversi o si e' verificato un errore." \
    "true"

