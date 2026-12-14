#=
    EXEMPLO 3: Analisador de frequência de palavras, onde:
    - Desconsidera-se diferenças entre maiúsculas e minúsculas
    - Desconsidera-se sinais de pontuação
    - Contabiliza-se quantas vezes a palavra aparece no texto
    - Mostram-se as 5 palavras mais frequentes
=# 

function main()
    println("====================")
    println("CONTADOR DE PALAVRAS")
    println("====================")

    # Solicita o texto a ser analisado ao usuário e o converte para minúsculo
    print("Digite um texto: ")
    texto = lowercase(readline())

    # Cria o dicionário de palavras
    ocorrencias = Dict()
    palavra = ""

    # Percorre a string, salvando a quantidade de ocorrências no dicionário
    for c in texto
        if isspace(c) || ispunct(c)
            if !isempty(palavra)
                # Registra a palavra, se não estiver vazia
                ocorrencias[palavra] = get(ocorrencias, palavra, 0) + 1
                palavra = ""
            end
        else
            palavra *= c
        end
    end

    if !isempty(palavra)
        # Se a string termina com uma letra, também a registra no final
        ocorrencias[palavra] = get(ocorrencias, palavra, 0) + 1
    end

    # Ordena o dicionário para dizer a quantidade de ocorrências
    ocorrencias = sort(collect(ocorrencias), by = x -> x.second, rev=true)

    # Percorre o dicionário para dizer as 5 palavras mais frequentes
    print("\n====== RESULTADO ======\n")
    for item in ocorrencias[1:min(5, length(ocorrencias))]
        println("$(item.first): $(item.second)")
    end
    println("=======================")
end

main()