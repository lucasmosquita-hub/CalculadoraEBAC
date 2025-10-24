#!/usr/bin/env python3

def tradutor(conta):
    # Criando o dicionario de numeros para caso o cliente escreva em string
    num = {
        "zero": "0",
        "um": "1",
        "dois": "2",
        "trÃªs": "3",
        "quatro": "4",
        "cinco": "5",
        "seis": "6",
        "sete": "7",
        "oito": "8",
        "nove": "9",
        "dez": "10"
    }
    operadores = {
        "mais": "+",
        "menos": "-",
        "vezes": "*",
        "dividido": "/"
    }
    # separa as palavras
    palavras = conta.lower().split()
    # traduz as palavras
    traducao = []
    for palavra in palavras:
        if palavra in num:
            traducao.append(num[palavra])
        elif palavra in operadores:
            traducao.append(operadores[palavra])
        else:
            traducao.append(palavra)  # mantÃ©m a palavra original se nÃ£o conhecer
    # junta tudo numa conta
    return " ".join(traducao)
while True:
    Exp = input('''
    + | 123
    - | 456
    * | 789
    / |  0  Ou Sair
    Digite sua expressÃ£o:
    ''')
    #A saida do cliente
    if Exp.lower() == "sair":
        print("Encerrado!")
        break
        #usa o tradutor e avalia se tiveram erros
    Exp_Num = tradutor(Exp)
    try:
        resultado = eval(Exp_Num)
        print(f"Resultado: {resultado}\n")
    except Exception as e:
        print(f"Eita!!! {e}\n")

