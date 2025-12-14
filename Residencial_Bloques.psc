Algoritmo Residencial_Bloques
    Definir bloque, nivel, vivienda, seleccion Como Entero
    Definir sumaBloque Como Entero
    Dimension personas[16,5]
    Definir personas Como Entero
	
    Para bloque <- 1 Hasta 3
        Para nivel <- 1 Hasta 5
            Para vivienda <- 1 Hasta 4
                personas[(bloque-1)*5 + nivel, vivienda] <- 0
            FinPara
        FinPara
    FinPara
	
    Repetir
        Escribir ""
        Escribir "**** MENÚ CONJUNTO RESIDENCIAL ****"
        Escribir "1. Registrar personas por vivienda"
        Escribir "2. Mostrar información completa"
        Escribir "3. Consultar personas de una vivienda"
        Escribir "4. Total de personas por bloque"
        Escribir "5. Salir"
        Escribir "Seleccione una opción (1-5):"
        Leer seleccion
		
        Segun seleccion Hacer
            1:
                Para bloque <- 1 Hasta 3
                    Para nivel <- 1 Hasta 5
                        Para vivienda <- 1 Hasta 4
                            Escribir "Ingrese personas - Bloque ", bloque, ", Nivel ", nivel, ", Vivienda ", vivienda, ":"
                            Leer personas[(bloque-1)*5 + nivel, vivienda]
                        FinPara
                    FinPara
                FinPara
				
            2:
                Para bloque <- 1 Hasta 3
                    Escribir "Bloque ", bloque, ":"
                    Para nivel <- 1 Hasta 5
                        Para vivienda <- 1 Hasta 4
                            Escribir "Nivel ", nivel, " - Vivienda ", vivienda, ": ", personas[(bloque-1)*5 + nivel, vivienda], " personas"
                        FinPara
                    FinPara
                FinPara
				
            3:
                Escribir "Ingrese bloque (1-3):"
                Leer bloque
                Escribir "Ingrese nivel (1-5):"
                Leer nivel
                Escribir "Ingrese vivienda (1-4):"
                Leer vivienda
                Escribir "Bloque ", bloque, ", Nivel ", nivel, ", Vivienda ", vivienda, " tiene ", personas[(bloque-1)*5 + nivel, vivienda], " personas."
				
            4:
                Para bloque <- 1 Hasta 3
                    sumaBloque <- 0
                    Para nivel <- 1 Hasta 5
                        Para vivienda <- 1 Hasta 4
                            sumaBloque <- sumaBloque + personas[(bloque-1)*5 + nivel, vivienda]
                        FinPara
                    FinPara
                    Escribir "Total de personas en Bloque ", bloque, ": ", sumaBloque
                FinPara
				
            5:
                Escribir "Saliendo del sistema..."
				
            De Otro Modo:
                Escribir "Opción no válida"
        FinSegun
		
    Hasta Que seleccion = 5
	
FinAlgoritmo

