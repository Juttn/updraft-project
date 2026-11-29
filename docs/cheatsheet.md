| command | Beschreibung |
|---|---|
| ``salt-key`` | Anzeigen des aktuellen Keystores |
| ``salt-key -a id`` | Akzeptieren des Keys vom is-Minion |
| ``salt-master --versions-report`` | Ausgeben von Installationsinformationen des Salt-Services |
| ``salt '*' state.apply [test=True]`` | Durchführung eines Highstate Tests auf den Zielservern, '*' trifft alle Server |
| ``salt 'minion01*' state.sls basic_tools [test=True]`` | Direktes Anwenden eines spezifischen States, statt der definierten Zuweisung des Top States |