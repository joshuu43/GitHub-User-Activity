using System.Net.Http;
using System.Net.Http.Headers;
using System.Net.Http.Json;
using System.Text.Json.Serialization;
using System.Runtime.CompilerServices;

namespace System.Runtime.CompilerServices
{
    internal static class IsExternalInit { }
}

namespace GitHub_User_Activity
{
    internal class Program
    {
        static async Task Main(string[] args)
        {
            if (args.Length == 0)
            {
                Console.WriteLine("Uso: dotnet run <username>");
                return;
            }

            using var client = new HttpClient();
            client.DefaultRequestHeaders.UserAgent.Add(new ProductInfoHeaderValue("MeuAppCSharp", "1.0"));
            client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/vnd.github+json"));

            string username = args[0].Trim();
            var url = $"https://api.github.com/users/{username}/events";

            try
            {
                var eventos = await client.GetFromJsonAsync<List<GitHubEvent>>(url);

                if (eventos is null || eventos.Count == 0)
                {
                    Console.WriteLine("Nenhuma atividade pública recente encontrada.");
                    return;
                }

                foreach (var evento in eventos)
                {
                    Console.WriteLine($"[{evento.CreatedAt.ToLocalTime():dd/MM/yyyy HH:mm}] {evento.Type} em {evento.Repo.Name}");
                }
            }
            catch (HttpRequestException ex)
            {
                Console.WriteLine($"Erro ao consultar o GitHub: {ex.Message}");
            }
        }
    }

    public record GitHubEvent(
        [property: JsonPropertyName("id")] string Id,
        [property: JsonPropertyName("type")] string Type,
        [property: JsonPropertyName("repo")] GitHubRepoInfo Repo,
        [property: JsonPropertyName("created_at")] DateTime CreatedAt
    );

    public record GitHubRepoInfo(
        [property: JsonPropertyName("name")] string Name,
        [property: JsonPropertyName("url")] string Url
    );
}

