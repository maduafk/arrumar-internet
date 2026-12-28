# Arrumar Internet

Um `.bat` para Windows que reinicia a placa de rede quando a conexão do cabo cai de 1 Gb/s para 100 Mb/s.

## O problema

Às vezes, a placa de rede e o roteador negociam 100 Mb/s mesmo quando os dois suportam 1 Gb/s. O sinal típico são downloads que nunca passam de uns 94 Mb/s (cerca de 12 MB/s), mesmo com um plano mais rápido.

## Como usar

1. Baixe o arquivo `Arrumar Internet.bat`.
2. Dê dois cliques nele.
3. Clique em **Sim** quando o Windows pedir permissão de administrador.
4. Espere uns 15 segundos. A internet cai nesse tempo, então pause downloads e chamadas antes.

No fim, ele mostra a nova velocidade da conexão com o roteador. Se ela já estiver em 1 Gb/s ou mais, ele só avisa e não mexe em nada.

## Requisitos

- Windows 10 ou 11
- Conexão por cabo, com placa de rede e roteador de 1 Gb/s ou mais
- Placa de rede com o nome `Ethernet`

Para ver o nome da sua placa, rode `Get-NetAdapter` no PowerShell. Se for outro, troque `Ethernet` pelo nome certo dentro do `.bat`.

## Se não resolver

O script só reinicia a placa e não conserta defeito físico. Se a velocidade continuar em 100 Mb/s ou cair com frequência:

1. Reencaixe o cabo nas duas pontas.
2. Teste outra porta do roteador.
3. Teste outro cabo, Cat5e ou superior.