# SSH Honeypot Lab

Lokalna demonstracija kako Cowrie bilježi SSH veze, pokušaje prijave i komande u simuliranom Linux shellu.

**Alati:** Cowrie · Docker Desktop · WSL 2 · OpenSSH

## Pokretanje

```powershell
docker run --rm -d --name ssh-honeypot -p 127.0.0.1:2222:2222 cowrie/cowrie
```

Honeypot je dostupan samo na lokalnoj adresi `127.0.0.1:2222`.

## Demonstracija

1. Otvorila sam lokalnu SSH vezu i prijavila se probnom lozinkom.
2. U simuliranom shellu pokrenula sam `pwd`, koji je vratio `/root`, pa završila sesiju komandom `exit`.
3. U Docker logu provjerila sam da je Cowrie zabilježio prijavu, obje komande i kraj sesije.

[Pogledaj izdvojeni zapis sesije](demo/session-example.txt)

## Analiza zapisa

Skripta [Analyze-Session.ps1](Analyze-Session.ps1) čita spremljeni primjer i broji SSH veze, uspješne prijave i unesene komande. Za analizu je dovoljan spremljeni zapis. Cowrie može biti ugašen.

Iz korijena repozitorija pokreni:

```powershell
.\Analyze-Session.ps1
```

Ako Windows PowerShell koristi politiku `Restricted`, nakon pregleda skripte možeš je pokrenuti u zasebnoj sesiji:

```powershell
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\Analyze-Session.ps1
```

Rezultat za priloženi primjer:

```text
SSH veze: 1
Uspjesne prijave: 1
Zabiljezene komande: pwd, exit
```

## Zaustavljanje

```powershell
docker stop ssh-honeypot
```
