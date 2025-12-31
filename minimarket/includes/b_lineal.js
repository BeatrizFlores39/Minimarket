// 📁 lineal.js - BÚSQUEDA LINEAL EXPLICADA

function busquedaLineal(array, valorBuscado) {
    // Línea 1: Mostrar información de la búsqueda
    console.log(` BÚSQUEDA LINEAL iniciada:`);
    console.log(`   Array: [${array.join(', ')}]`);
    console.log(`   Buscando: "${valorBuscado}"`);
    console.log(`   Tamaño del array: ${array.length} elementos\n`);

    // Línea 2: Iniciar contador de pasos
    let pasos = 0;

    // Línea 3: BUCLE PRINCIPAL - Recorrer cada elemento del array
    for (let i = 0; i < array.length; i++) {
        
        // Línea 4: Contar este paso
        pasos++;
        
        // Línea 5: Mostrar qué estamos revisando en este momento
        console.log(`Paso ${pasos}: Revisando posición [${i}] → "${array[i]}"`);
        
        // Línea 6: COMPARACIÓN - ¿Es este el elemento que buscamos?
        if (array[i] === valorBuscado) {
            
            // Línea 7: ¡ÉXITO! Encontramos el elemento
            console.log(`\n¡ENCONTRADO! en la posición ${i}`);
            console.log(`   Total de pasos: ${pasos}`);
            console.log(`   Eficiencia: O(n) - Revisó ${pasos} de ${array.length} elementos`);
            
            // Línea 8: Retornar la posición donde se encontró
            return i;
        }
        
        // Línea 9: Si no es el elemento, continuamos automáticamente al siguiente
    }
    
    // Línea 10: Si llegamos aquí, el bucle terminó sin encontrar el elemento
    console.log(`\n NO ENCONTRADO después de ${pasos} pasos`);
    console.log(`   Se revisaron todos los ${array.length} elementos`);
    console.log(`   Peor caso: O(n) - Tuvo que revisar todo el array`);
    
    // Línea 11: Retornar -1 (convención para "no encontrado")
    return -1;
}

// === EJEMPLOS DE USO ===
console.log("=== EJEMPLO 1: Libros ===");
const biblioteca = ["1984", "Don Quijote", "Cien Años de Soledad", "El Principito"];
busquedaLineal(biblioteca, "Cien Años de Soledad");

console.log("\n" + "=".repeat(50));

console.log("=== EJEMPLO 2: Números ===");
const numeros = [15, 8, 42, 4, 23, 16];
busquedaLineal(numeros, 42);

console.log("\n" + "=".repeat(50));

console.log("=== EJEMPLO 3: No encontrado ===");
busquedaLineal(biblioteca, "Harry Potter");