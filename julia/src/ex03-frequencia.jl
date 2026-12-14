#=
    EXEMPLO 3: Analisador de frequência de palavras, onde:
    - Desconsidera-se diferenças entre maiúsculas e minúsculas;
    - Desconsidera-se sinais de pontuação;
    - Contabiliza-se quantas vezes a palavra aparece no texto;
    - Mostram-se as 5 palavras mais frequentes.
=# 

function main()
    println("====================")
    println("CONTADOR DE PALAVRAS")
    println("====================")

    # Solicita o texto a ser analisado ao usuário e o converte para minúsculo.
    print("Digite um texto: ")
    texto = lowercase(readline())

    # Cria o dicionário de palavras (para ser utilizado no formato 'palavra' -> ocorrencias).
    ocorrencias = Dict()
    palavra = ""

    # Percorre a string, salvando a quantidade de ocorrências no dicionário.
    for c in texto
        if isspace(c) || ispunct(c) # Verifica se o caractere é espaço em branco ou sinal de pontuação.
            if !isempty(palavra)
                # Registra a palavra (se não estiver vazia) onde get() recupera o valor associado à chave no dicionário.
                # Caso ela não exista, retorna 0. O resultado é incrementado e atribuido novamente à chave correspondente.
                ocorrencias[palavra] = get(ocorrencias, palavra, 0) + 1

                # Reinicia a string para iniciara construção da próxima palavra.
                palavra = ""
            end
        else
            # O operador *= realiza a concatenaçã do caractere atual à string.
            palavra *= c
        end
    end

    # Se a string termina com uma letra, também a registra no final.
    if !isempty(palavra)
        ocorrencias[palavra] = get(ocorrencias, palavra, 0) + 1
    end

    # Ordena o dicionário para dizer a quantidade de ocorrências.
    # collect() converte o dicionário em um vetor de pares chave-valor.
    # sort() ordena os pares com base no segundo elemento, utilizando uma função anônima definida por x -> x.second.
    # rev=true determina a ordem decrescente de classificação.
    ocorrencias = sort(collect(ocorrencias), by = x -> x.second, rev=true)

    # Percorre os elementos do vetor ordenado, limitando a iteração aos 5 primeiros ou à quantidade disponível (o que for menor).
    print("\n====== RESULTADO ======\n")
    for item in ocorrencias[1:min(5, length(ocorrencias))]
        # first = chave; second = valor.
        println("$(item.first): $(item.second)")
    end
    println("=======================")
end

main()