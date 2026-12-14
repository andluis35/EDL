#=
    EXEMPLO 1: Análise de notas de uma turma, dizendo:
    - Média da turma;
    - Maior nota;
    - Menor nota;
    - Quantidade de aprovados;
    - Quantidade de reprovados.
=# 

function main()
    println("====================")
    println("CALCULADORA DE NOTAS")
    println("====================")

    # readLine() captura a entrada do usuário como String, enquanto parse(Int, ...) converte o conteúdo para um valor inteiro.
    print("Digite a quantidade de alunos da turma: ")
    qtd_alunos = parse(Int, readline())

    # Inicializa as variáveis de controle.
    total_notas = 0.0
    maior_nota = -Inf
    menor_nota = Inf
    aprovados = 0

    # Percorre o intervalo de 1 até a quantidade de alunos, utilizando 'i' para identificar cada aluno.
    print("\n===========================\n")
    for i in 1:qtd_alunos
        print("Digite a nota do aluno $i: ")
        nota = parse(Float64, readline())

        # Acumula a soma das notas.
        total_notas += nota

        # Atualiza a maior e a menor nota.
        maior_nota = max(maior_nota, nota)
        menor_nota = min(menor_nota, nota)

        # Verifica se o aluno foi aprovado.
        if nota >= 7.0
            aprovados += 1
        end
    end
    print("===========================\n")

    # Calcula a média e a quantidade de reprovados.
    media_turma = total_notas / qtd_alunos
    reprovados = qtd_alunos - aprovados

    # Exibe os resultados.
    print("\n====== RESULTADOS ======\n")
    println("Média da turma: ", media_turma)
    println("Maior nota: ", maior_nota)
    println("Menor nota: ", menor_nota)
    println("Aprovados: ", aprovados)
    println("Reprovados: ", reprovados)
    println("========================")
end

main()