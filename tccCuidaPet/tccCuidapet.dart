import 'dart:io';

abstract class ItemLoja {
  String nome;
  double preco;

  ItemLoja(this.nome, this.preco);

  void mostrarItem();
}

abstract class Desconto {
  double aplicarDesconto(double valor, String pagamento);
}

class Produto extends ItemLoja {

  Produto(String nome, double preco) : super(nome, preco);

  @override
  void mostrarItem() {
    print("$nome - R\$ $preco");
  }
}

class Servico extends ItemLoja {

  Servico(String nome, double preco) : super(nome, preco);

  @override
  void mostrarItem() {
    print("$nome - R\$ $preco");
  }
}

class Carrinho {

  List<String> _carrinho = [];
  List<double> _precos = [];

  List<String> get carrinho => _carrinho;
  List<double> get precos => _precos;

  void adicionarItem(ItemLoja item) {
    _carrinho.add(item.nome);
    _precos.add(item.preco);
  }
}

class SistemaLoja implements Desconto {

  @override
  double aplicarDesconto(double valor, String pagamento) {

    if (pagamento == "D" || pagamento == "dinheiro") {
      valor = valor * 0.9;
    }

    return valor;
  }
}

void main() {

  int menu = 1;

  int totalVendas = 0;
  double valorTotalVendas = 0;

  SistemaLoja sistema = SistemaLoja();

  while (menu != 0) {

    print("\n1 - Atender o cliente");
    print("0 - Sair do sistema");

    menu = int.parse(stdin.readLineSync()!);

    switch (menu) {

      case 1:

        print("Sejam bem-vindos a loja Cuidapet! Em breve teremos um sistema de autoatendimento.");

        String endereco = "Rua Floriano Peixoto";
        int numloja = 432;

        print("\nO endereço da nossa loja é $endereco número $numloja");

        print("\nBem vindo ao autoatendimento do Cuidapet");
        print("\nQual é o seu nome? ");

        String nome = stdin.readLineSync()!;

        if (nome == "cuidapetrestrito") {

          print("\nÁrea restrita dos funcionários");

          print("Nome do cliente: ");
          String cliente = stdin.readLineSync()!;

          print("Cliente atendido: $cliente");

          print("Valor gasto na loja: ");
          double valor = double.parse(stdin.readLineSync()!);

          print("Forma de pagamento (D(Dinheiro)/C(Cartão)): ");
          String pag = stdin.readLineSync()!;

          valor = sistema.aplicarDesconto(valor, pag);

          print("Valor final: R\$ $valor");

          totalVendas++;
          valorTotalVendas += valor;

          break;
        }

        print("\nPrezado(a), $nome. Seja muito bem-vindo(a) á nossa loja.");

        int opcao = -1;

        Carrinho carrinhoObj = Carrinho();

        while (opcao != 0) {

          print("\n1 – Ver promoções");
          print("2 – Solicitar serviço");
          print("3 – Listar carrinho de compra");
          print("4 – Finalizar carrinho de compra");
          print("0 – Sair");
          print("Digite sua opção desejada:");

          opcao = int.parse(stdin.readLineSync()!);

          switch (opcao) {

            case 1:

              print("\nCódigo 101 - Ração Royal Canin R\$ 290,00");
              print("Código 102 - Ração Gato R\$ 492,00");
              print("Código 103 - Bifinho R\$ 23,92");
              print("Código 104 - Fraldas R\$ 38,61");
              print("8 – Adicionar ao carrinho");
              print("0 – Voltar");

              int op = int.parse(stdin.readLineSync()!);

              if (op == 8) {

                if (carrinhoObj.carrinho.length >= 3) {
                  print("Carrinho cheio!");
                  break;
                }

                print("Digite o código do produto:");
                int cod = int.parse(stdin.readLineSync()!);

                adicionarProduto(cod, carrinhoObj);
              }

              break;

            case 2:

              print("\nCódigo 201 - Banho e tosa - R\$ 55,99");
              print("Código 202 - Tosa higienica - R\$ 12,99");
              print("Código 203 - Hidratação - R\$ 20,99");
              print("8 – Adicionar ao carrinho");
              print("0 – Voltar");

              int op2 = int.parse(stdin.readLineSync()!);

              if (op2 == 8) {

                if (carrinhoObj.carrinho.length >= 3) {
                  print("Carrinho cheio!");
                  break;
                }

                print("Digite o código do serviço:");
                int cod2 = int.parse(stdin.readLineSync()!);

                adicionarServico(cod2, carrinhoObj);
              }

              break;

            case 3:

              listarCarrinho(
                carrinhoObj.carrinho,
                carrinhoObj.precos,
              );

              break;

            case 4:

              double total = calcularTotal(carrinhoObj.precos);

              print("Forma de pagamento (dinheiro/cartão): ");
              String pagamento = stdin.readLineSync()!;

              total = sistema.aplicarDesconto(total, pagamento);

              print("Total a pagar: R\$ $total");

              totalVendas++;
              valorTotalVendas += total;

              carrinhoObj.carrinho.clear();
              carrinhoObj.precos.clear();

              print("Carrinho finalizado com sucesso!");

              break;
          }
        }

        print("Voltando ao menu principal...");

        break;

      case 0:

        print("Saindo do sistema...");
        print("Quantidade de vendas: $totalVendas");
        print("Valor total das vendas: R\$ $valorTotalVendas");

        break;

      default:

        print("Opção inválida!");
    }
  }
}

void adicionarProduto(int cod, Carrinho carrinhoObj) {

  if (cod == 101) {

    Produto produto = Produto("Ração Royal Canin", 290);
    carrinhoObj.adicionarItem(produto);

  } else if (cod == 102) {

    Produto produto = Produto("Ração Gato", 492);
    carrinhoObj.adicionarItem(produto);

  } else if (cod == 103) {

    Produto produto = Produto("Bifinho", 23.92);
    carrinhoObj.adicionarItem(produto);

  } else if (cod == 104) {

    Produto produto = Produto("Fraldas", 38.61);
    carrinhoObj.adicionarItem(produto);
  }
}

void adicionarServico(int cod, Carrinho carrinhoObj) {

  if (cod == 201) {

    Servico servico = Servico("Banho e tosa", 55.99);
    carrinhoObj.adicionarItem(servico);

  } else if (cod == 202) {

    Servico servico = Servico("Tosa higienica", 12.99);
    carrinhoObj.adicionarItem(servico);

  } else if (cod == 203) {

    Servico servico = Servico("Hidratação", 20.99);
    carrinhoObj.adicionarItem(servico);
  }
}

void listarCarrinho(List<String> carrinho, List<double> precos) {

  print("\nCarrinho de compras:");

  if (carrinho.isEmpty) {
    print("Carrinho vazio!");
  }

  for (int i = 0; i < carrinho.length; i++) {
    print("${carrinho[i]} - R\$ ${precos[i]}");
  }
}

double calcularTotal(List<double> precos) {

  double total = 0;

  for (int i = 0; i < precos.length; i++) {
    total += precos[i];
  }

  return total;
}