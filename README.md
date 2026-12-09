# GitHub User Activity CLI

Uma ferramenta de linha de comando em C# que mostra a atividade pública recente de qualquer usuário do GitHub, usando a [API do GitHub](https://docs.github.com/en/rest/activity/events).

> Projeto feito a partir do desafio do roadmap.sh: https://roadmap.sh/projects/github-user-activity

## Funcionalidades

- Busca os eventos públicos recentes de um usuário (`/users/<username>/events`)
- Mostra data/hora local, tipo do evento e repositório
- Trata erros de rede e usuários sem atividade
- Instalador para Windows que adiciona o comando `github-activity` ao PATH

## Exemplo de saída

```
$ github-activity joshuu43
[08/12/2026 14:32] PushEvent em joshuu43/GitHub-User-Activity
[07/12/2026 21:10] CreateEvent em joshuu43/SnapVid
[07/12/2026 20:55] WatchEvent em dotnet/runtime
```

## Instalação

### Opção 1: instalador (Windows)

1. Baixe o [`github-activity-setup-v1.0.0.exe`](installer/github-activity-setup-v1.0.0.exe)
2. Execute o instalador (ele pede permissão de administrador para adicionar o programa ao PATH)
3. Abra um **novo** terminal e rode:

```powershell
github-activity <username>
```

### Opção 2: rodar pelo código-fonte

Pré-requisito: [.NET 10 SDK](https://dotnet.microsoft.com/download)

```bash
git clone https://github.com/joshuu43/GitHub-User-Activity.git
cd GitHub-User-Activity
dotnet run -- <username>
```

## Gerar o executável e o instalador

```bash
dotnet publish -c Release
```

Depois, abra o `setup.iss` no [Inno Setup](https://jrsoftware.org/isinfo.php) e compile. O instalador é gerado na pasta `installer/`.

## Tecnologias

- C# / .NET 10
- `HttpClient` + `System.Net.Http.Json`
- Inno Setup (instalador)

## Licença

Distribuído sob a licença MIT. Veja [LICENSE](LICENSE).
