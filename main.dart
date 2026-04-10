import 'dart:math';

typedef FuncaoCalculadora = dynamic Function(List<double> parametros);

Map<String, FuncaoCalculadora> calculadora = {
  'soma': (args) => args.reduce((a, b) => a + b),
  'subtracao': (args) => args.reduce((a, b) => a - b),
  'multiplicacao': (args) => args.reduce((a, b) => a * b),
  'divisao': (args) => args.reduce((a, b) => a / b),
};

dynamic executarOperacao(String nomeOperacao, List<double> parametros) {
  if (calculadora.containsKey(nomeOperacao)) {
    try {
      return calculadora[nomeOperacao]!(parametros);
    } catch (e) {
      return 'Erro ao executar a operação: $e';
    }
  } else {
    return 'Erro: Função "$nomeOperacao" não encontrada no dicionário.';
  }
}

dynamic calcularRaizes(List<double> params) {
  if (params.length == 2) {
    double b = params[0];
    double c = params[1];

    if (b == 0) return 'Erro: O coeficiente "b" não pode ser zero.';
    
    double raiz = -c / b;
    return '1º Grau detectado. Raiz única: $raiz';

  } else if (params.length == 3) {
    double a = params[0];
    double b = params[1];
    double c = params[2];

    if (a == 0) {
      return calcularRaizes([b, c]);
    }

    double delta = pow(b, 2) - (4 * a * c);

    if (delta < 0) {
      return '2º Grau detectado. Delta negativo ($delta). A equação não possui raízes reais.';
    } else if (delta == 0) {
      double raiz = -b / (2 * a);
      return '2º Grau detectado. Delta igual a zero. Raiz real única: $raiz';
    } else {
      double raiz1 = (-b + sqrt(delta)) / (2 * a);
      double raiz2 = (-b - sqrt(delta)) / (2 * a);
      return '2º Grau detectado. Duas raízes reais: x1 = $raiz1, x2 = $raiz2';
    }
  } else {
    return 'Erro: Forneça exatamente 2 ou 3 parâmetros para calcular as raízes.';
  }
}

void main() {
  calculadora['raizes'] = calcularRaizes;

  print('--- Testando Funções Básicas ---');
  print('Soma (10 + 5): ${executarOperacao('soma', [10, 5])}');
  print('Multiplicação (3 * 4 * 2): ${executarOperacao('multiplicacao', [3, 4, 2])}');
  print('Função Inexistente: ${executarOperacao('potencia', [2, 3])}');
  
  print('\n--- Testando a Calculadora de Raízes ---');
  print(executarOperacao('raizes', [2, -8])); 
  print(executarOperacao('raizes', [1, -5, 6])); 
  print(executarOperacao('raizes', [1, -4, 4])); 
  print(executarOperacao('raizes', [1, 1, 1])); 
}