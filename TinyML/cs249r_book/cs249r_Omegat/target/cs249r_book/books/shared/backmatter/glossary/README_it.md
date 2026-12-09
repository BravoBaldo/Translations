# Manutenzione del Glossario

Il libro ha due glossari indipendenti:

- Volume 1: `books/vol1/backmatter/glossary/glossary.qmd`
- Volume 2: `books/vol2/backmatter/glossary/glossary.qmd`

Questi file QMD sono la fonte di riferimento e i documenti pubblicati. Le configurazioni PDF, HTML ed EPUB generano direttamente questi file.

La precedente pipeline del glossario basata su JSON è stata dismessa. Non aggiungere file JSON a livello di capitolo o file JSON rigenerati per i dati del glossario. Questi file creavano una fonte di verità parallela obsoleta e non venivano letti direttamente dal processo di creazione del libro.

## Update Workflow [flusso di lavoro]

1. Modificare il file `glossary.qmd` del volume appropriato.
2. Mantenere separati i termini del Volume 1 e del Volume 2.
3. Aggiungere solo i termini utili ai lettori di quel volume.
4. Ricompilare il volume interessato.

Comando utile:

```bash
./binder/binder fix glossary paths
```

Questo comando visualizza i file del glossario canonico utilizzati dal libro.
