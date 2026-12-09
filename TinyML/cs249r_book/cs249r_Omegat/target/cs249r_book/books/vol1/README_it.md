# Volume I: Introduzione ai Sistemi di Machine Learning

*Fondamenti per sistemi di ML su singola macchina.*

[![Leggere Online](https://img.shields.io/badge/Read_Online-mlsysbook.ai-blue?logo=readthedocs)](https://mlsysbook.ai/vol1/)

---

## Informazioni Su Questo Volume

Il Volume I insegna come costruire, ottimizzare e implementare sistemi di machine learning su una singola macchina con da uno a otto acceleratori. Copre l'intero stack, dall'ingegneria dei dati alla distribuzione dei modelli, agganciando ogni concetto ai vincoli fisici dell'hardware reale: gerarchie di memoria, throughput di calcolo e budget di potenza.

Questo è il volume fondamentale. Stabilisce i framework quantitativi (la "Iron Law of ML Systems" [Legge di Ferro dei Sistemi di ML], la Tassonomia D.A.M. [Digital Asset Management]) su cui si basa il Volume II per la scalabilità a flotte di macchine.

## Stato

Il contenuto del Volume I è **completo e in fase di revisione editoriale finale.** È pronto per l'uso in aula. I capitoli sono in fase di revisione per la qualità della prosa, la coerenza delle figure e l'accuratezza dei riferimenti incrociati, ma il contenuto tecnico è stabile.

## Cosa Si Imparerà

<table width="100%">
    <thead>
    <tr>
      <th width="20%">Parte</th>
      <th width="20%">Focus</th>
      <th width="60%">Cosa Si Imparerà</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><b>I. Fondamenti</b></td>
      <td>Concetti chiave</td>
      <td>In che modo i sistemi di ML si differenziano dal software tradizionale, "Iron Law framework", l'ingegneria dei dati su larga scala</td>
    </tr>
    <tr>
      <td><b>II. Sviluppo</b></td>
      <td>Elementi costitutivi</td>
      <td>Calcolo neurale, architetture dei modelli, dettagli interni dei framework, sistemi di training [addestramento]</td>
    </tr>
    <tr>
      <td><b>III. Ottimizzazione</b></td>
      <td>Velocizzarlo</td>
      <td>Selezione dei dati, compressione dei modelli, accelerazione hardware, metodologia di benchmarking</td>
    </tr>
    <tr>
      <td><b>IV. Implementazione</b></td>
      <td>Farlo funzionare</td>
      <td>Erogazione di modelli, MLOps, ingegneria responsabile</td>
    </tr>
  </tbody>
</table>

## Mappa dei Capitoli

<table width="100%">
    <thead>
    <tr>
      <th width="5%">#</th>
      <th width="20%">Capitolo</th>
      <th width="20%">Directory</th>
      <th width="55%">Domanda Chiave</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>1</td>
      <td><b>Introduzione</b></td>
      <td><code>introduction/</code></td>
      <td>Cosa sono i sistemi di ML e perché necessitano di ingegneria?</td>
    </tr>
    <tr>
      <td>2</td>
      <td><b>Paradigmi di Sistema</b></td>
      <td><code>02_system_paradigms/</code></td>
      <td>In che modo i vincoli di implementazione influenzano la progettazione del sistema?</td>
    </tr>
    <tr>
      <td>3</td>
      <td><b>Ciclo di vita del ML</b></td>
      <td><code>03_ml_lifecycle/</code></td>
      <td>Come si presenta la pipeline di ML end-to-end?</td>
    </tr>
    <tr>
      <td>4</td>
      <td><b>Ingegneria dei Dati</b></td>
      <td><code>data_engineering/</code></td>
      <td>Come si costruiscono pipeline di dati che alimentano il ML?</td>
    </tr>
    <tr>
      <td>5</td>
      <td><b>Calcolo Neurale</b></td>
      <td><code>nn_computation/</code></td>
      <td>Come si trasforma la matematica in operazioni su hardware?</td>
    </tr>
    <tr>
      <td>6</td>
      <td><b>Architetture</b></td>
      <td><code>nn_architectures/</code></td>
      <td>In che modo le reti neurali convoluzionali (CNN), le reti neurali ricorrenti (RNN) e i Transformer differiscono come sistemi?</td>
    </tr>
    <tr>
      <td>7</td>
      <td><b>Framework</b></td>
      <td><code>frameworks/</code></td>
      <td>Come funzionano PyTorch e TensorFlow internamente?</td>
    </tr>
    <tr>
      <td>8</td>
      <td><b>Training</b></td>
      <td><code>training/</code></td>
      <td>Come si addestrano i modelli in modo efficiente su hardware reale?</td>
    </tr>
    <tr>
      <td>9</td>
      <td><b>Selezione dei Dati</b></td>
      <td><code>data_selection/</code></td>
      <td>Come si scelgono i dati giusti per l'addestramento?</td>
    </tr>
    <tr>
      <td>10</td>
      <td><b>Compressione del Modello</b></td>
      <td><code>model_compression/</code></td>
      <td>Come si riducono le dimensioni dei modelli senza perdere precisione?</td>
    </tr>
    <tr>
      <td>11</td>
      <td><b>Accelerazione Hardware</b></td>
      <td><code>hw_acceleration/</code></td>
      <td>Come eseguono le reti neurali GPU, TPU e acceleratori?</td>
    </tr>
    <tr>
      <td>12</td>
      <td><b>Benchmarking</b></td>
      <td><code>benchmarking/</code></td>
      <td>Come si misurano e si confrontano le prestazioni dei sistemi di ML?</td>
    </tr>
    <tr>
      <td>13</td>
      <td><b>Distribuzione dei Modelli</b></td>
      <td><code>model_serving/</code></td>
      <td>Come si distribuiscono i modelli per servire utenti reali?</td>
    </tr>
    <tr>
      <td>14</td>
      <td><b>MLOps</b></td>
      <td><code>ml_ops/</code></td>
      <td>Come si mantengono i sistemi di ML in produzione?</td>
    </tr>
    <tr>
      <td>15</td>
      <td><b>Ingegneria Responsabile</b></td>
      <td><code>responsible_engr/</code></td>
      <td>Come si costruiscono sistemi di ML equi, sicuri e affidabili?</td>
    </tr>
    <tr>
      <td>16</td>
      <td><b>Conclusione</b></td>
      <td><code>conclusion/</code></td>
      <td>Come si integrano dati, algoritmi e hardware nell'intera architettura?</td>
    </tr>
  </tbody>
</table>

## Prerequisiti

Il Volume I presuppone una formazione universitaria in informatica/ingegneria elettronica: sistemi operativi, architettura dei computer, strutture dati e algoritmi, algebra lineare, calcolo differenziale e integrale e probabilità di base.

## Come Leggere

I capitoli sono pensati per essere letti in ordine. Ogni capitolo si basa sui modelli e sul vocabolario introdotti nei capitoli precedenti. La "Iron Law" [Legge di Ferro], presentata nel capitolo iniziale, viene utilizzata in tutto il volume per analizzare i colli di bottiglia delle prestazioni.

Se si è un docente che adotta questo libro per un corso, la suddivisione naturale è la seguente:
- **Parti I e II** (Capitoli da 1 a 8) per un corso introduttivo
- **Parti III e IV** (Capitoli da 9 a 16) per un corso di ottimizzazione e implementazione

## Feedback

Se si riscontra un errore, si trova una spiegazione che potrebbe essere più chiara o si ha un suggerimento, preghiamo di [aprire una segnalazione](https://github.com/harvard-edge/cs249r_book/issues) o [avviare una discussione](https://github.com/harvard-edge/cs249r_book/discussions). Anche le piccole correzioni contribuiscono a migliorare il libro per ogni lettore.

## Collegamenti

<table width="100%">
    <thead>
    <tr>
      <th width="25%">Risorsa</th>
      <th width="75%">Link</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><b>Leggere Online</b></td>
      <td><a href="https://mlsysbook.ai/vol1/">mlsysbook.ai/vol1</a></td>
    </tr>
    <tr>
      <td><b>Volume II</b></td>
      <td><a href="../vol2/">books/vol2/</a></td>
    </tr>
    <tr>
      <td><b>Main README</b></td>
      <td><a href="../../../../README.md">Repository root</a></td>
    </tr>
    <tr>
      <td><b>Full textbook</b></td>
      <td><a href="https://mlsysbook.ai/book/">mlsysbook.ai/book</a></td>
    </tr>
    <tr>
      <td><b>Discussions</b></td>
      <td><a href="https://github.com/harvard-edge/cs249r_book/discussions">GitHub Discussions</a></td>
    </tr>
  </tbody>
</table>
