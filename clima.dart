import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> buscarClima(String cidade) async {
  final String apiKey = '84b825ffafb34eb08dd233223261103';
  
  final String url = 'http://api.weatherapi.com/v1/current.json?key=$apiKey&q=$cidade&aqi=no';

  print(' Buscando dados de clima para: $cidade...');

  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final dados = jsonDecode(response.body);
      
      final local = dados['location']['name'];
      final regiao = dados['location']['region'];
      final tempC = dados['current']['temp_c'];
      final condicao = dados['current']['condition']['text'];

      print(' Sucesso!');
      print(' Local: $local, $regiao');
      print(' Temperatura: $tempC°C');
      print(' Condição: $condicao\n');
      
    } else if (response.statusCode == 400) {
      print(' Erro: A cidade "$cidade" não foi encontrada no servidor.\n');
    } else if (response.statusCode == 401) {
      print(' Erro: Chave de API inválida ou desativada.\n');
    } else {
      print(' Erro desconhecido: Código ${response.statusCode}\n');
    }
    
  } catch (e) {
    print(' Erro de conexão: Falha ao tentar acessar a API. Verifique sua internet.');
    print('Detalhes técnicos: $e\n');
  }
}

void main() async {
  print('=== SISTEMA DE PREVISÃO DO TEMPO ===\n');

  await buscarClima('Joinville');

  await buscarClima('Toquio');

  await buscarClima('CidadeInvalida12345');
  
  print('=== FIM DA CONSULTA ===');
}