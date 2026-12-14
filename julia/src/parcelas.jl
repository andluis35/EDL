#=
    EXEMPLO 2: Simulador de financiamento que calcula o valor das parcelas baseado nas seguintes condições:
    - À vista (1 parcela): sem juros;
    - De 2 a 3 parcelas: juros de 2% sobre o valor total;
    - De 4 a 6 parcelas: juros de 5% sobre o valor total;
    - De 7 a 12 parcelas: juros de 10% sobre o valor total.
=# 

function main()
    println("============================")
    println("CALCULADORA DE FINANCIAMENTO")
    println("============================")

    # readLine() captura a entrada como String, enquanto parse() converte os valores para Float64 (valor monetário) e Int (quantidade de parcelas).
    print("Digite o valor a financiar: ")
    valor_financiamento = parse(Float64, readline())
    print("Digite a quantidade de parcelas desejada: ")
    total_parcelas = parse(Int, readline())

    # Estabelece o percentual de juros baseado na quantidade de parcelas.
    if total_parcelas == 1
        juros = 0.00
    elseif total_parcelas > 1 && total_parcelas <= 3
        juros = 0.02
    elseif total_parcelas > 3 && total_parcelas <= 6
        juros = 0.05
    elseif total_parcelas > 6 && total_parcelas <= 12
        juros = 0.10
    else
        println("Quantidade de parcelas inválida.")
        return
    end

    # Calcula o montante a ser pago.
    montante_final = valor_financiamento + (valor_financiamento * juros)

    # Calcula o valor das parcelas.
    valor_parcela = montante_final / total_parcelas

    # Exibe os resultados utilizando interpolação de Strings ($).
    print("\n====== RESULTADOS ======\n")
    println("Valor original: $valor_financiamento")
    println("Percentual de juros: $(juros*100)%")
    println("Valor total com juros: R\$$montante_final")
    println("Valor de cada parcela: R\$$valor_parcela")
    println("========================")
end

main()