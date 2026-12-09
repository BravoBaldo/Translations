# Struttura dei contenuti del libro

**on dare per scontato che il contenuto si trovi solo nelle directory `vol1/` e `vol2/`.** Questa directory contiene materiale condiviso e introduttivo da cui dipendono entrambi i volumi. Eliminarli o spostarli comprometterà la compilazione.

## Struttura delle directory

<table width="100%">
    <thead>
    <tr>
      <th width="25%">Path</th>
      <th width="75%">Scopo</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><b><code>shared/</code></b></td>
      <td>Contenuti utilizzati <b>sia</b> dal Volume I che dal Volume II (ad es. notazione, convenzioni).</td>
    </tr>
    <tr>
      <td><b><code>frontmatter/</code></b></td>
      <td>Contenuti introduttivi a livello di sito (informazioni, ringraziamenti, Socratiq, ecc.).</td>
    </tr>
    <tr>
      <td><b><code>index.qmd</code></b></td>
      <td>Indice del libro principale (sotto <code>frontmatter/</code> in alcune configurazioni).</td>
    </tr>
    <tr>
      <td><b><code>vol1/</code></b></td>
      <td>Volume I: Introduzione ai Sistemi di Machine Learning.</td>
    </tr>
    <tr>
      <td><b><code>vol2/</code></b></td>
      <td>Volume II: Scalabilità dei Sistemi di Machine Learning.</td>
    </tr>
  </tbody>
</table>

## Percorsi non relativi ai volumi richiesti

- **`shared/`** — Deve esistere. Contiene `notation.qmd` e qualsiasi altro materiale di riferimento condiviso.
- **`frontmatter/`** — Deve essere presente. Contiene informazioni, ringraziamenti e altro materiale introduttivo.

Gli script e gli strumenti che scorrono “tutto il contenuto” devono includere `shared/` e `frontmatter/` (e il file radice `index.qmd` ove applicabile), non solo `vol1/` e `vol2/`.
