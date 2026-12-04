### 🌷 SSH Honeypot Lab

Mali lokalni lab za praćenje SSH sesije. Cowrie bilježi događaje, a PowerShell skripta ih pretvara u kratak sažetak.

`Cowrie` · `Docker` · `WSL 2` · `PowerShell`

**🎀 Rezultat demonstracije**

| SSH veze | Uspješne prijave | Zabilježene komande |
| :---: | :---: | :---: |
| 1 | 1 | `pwd`, `exit` |

Spajanje je izvedeno lokalno na `127.0.0.1:2222`. U simuliranom shellu komanda `pwd` vratila je `/root`, a `exit` je završio sesiju.

[🩷 Zapis sesije](demo/session-example.txt) · [🪻 Skripta za analizu](Analyze-Session.ps1)

**Kako nastaje sažetak**

Cowrie zapiše SSH vezu i unesene komande. Skripta pročita spremljeni zapis, prebroji veze i uspješne prijave te prikaže komande redom kojim su unesene.

<details>
<summary>Pokretanje i ponavljanje demonstracije</summary>

1. Pokreni lokalni Cowrie iz PowerShella:

   ```powershell
   docker run --rm -d --name ssh-honeypot -p 127.0.0.1:2222:2222 cowrie/cowrie
   ```

2. Otvori probnu SSH vezu i upiši izmišljenu lozinku ako je zatraži:

   ```powershell
   ssh -o PubkeyAuthentication=no -p 2222 root@127.0.0.1
   ```

3. U simuliranom shellu pokreni `pwd` i `exit`. Po povratku u PowerShell pregledaj zapis:

   ```powershell
   docker logs --tail 40 ssh-honeypot
   ```

4. Za sažetak priloženog zapisa, iz korijena repozitorija pokreni:

   ```powershell
   .\Analyze-Session.ps1
   ```

   Ako Windows PowerShell koristi politiku `Restricted`, nakon pregleda skripte možeš je pokrenuti u zasebnoj sesiji:

   ```powershell
   powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\Analyze-Session.ps1
   ```

5. Zaustavi kontejner kad završiš:

   ```powershell
   docker stop ssh-honeypot
   ```

</details>
