// Carrito de compras
let carrito = JSON.parse(localStorage.getItem('carritoVentas')) || [];

// Agregar producto al carrito
function agregarProducto(id, nombre, precio, stock) {
    // Verificar si el producto ya está en el carrito
    const productoExistente = carrito.find(item => item.id === id);
    
    if (productoExistente) {
        // Verificar stock antes de incrementar
        if (productoExistente.cantidad >= stock) {
            alert(`❌ No hay suficiente stock de ${nombre}. Stock disponible: ${stock}`);
            return;
        }
        productoExistente.cantidad++;
    } else {
        // Verificar stock antes de agregar
        if (stock < 1) {
            alert(`❌ No hay stock disponible de ${nombre}`);
            return;
        }
        carrito.push({
            id: id,
            nombre: nombre,
            precio: parseFloat(precio),
            cantidad: 1,
            stock: stock
        });
    }
    
    guardarCarrito();
    actualizarCarrito();
}

// Eliminar producto del carrito
function eliminarProducto(index) {
    carrito.splice(index, 1);
    guardarCarrito();
    actualizarCarrito();
}

// Actualizar cantidad de producto
function actualizarCantidad(index, nuevaCantidad) {
    if (nuevaCantidad < 1) {
        eliminarProducto(index);
        return;
    }
    
    // Verificar stock máximo
    const producto = carrito[index];
    if (nuevaCantidad > producto.stock) {
        alert(`❌ Stock insuficiente. Máximo disponible: ${producto.stock}`);
        nuevaCantidad = producto.stock;
    }
    
    carrito[index].cantidad = parseInt(nuevaCantidad);
    guardarCarrito();
    actualizarCarrito();
}

// Guardar carrito en localStorage
function guardarCarrito() {
    localStorage.setItem('carritoVentas', JSON.stringify(carrito));
}

// Actualizar interfaz del carrito
function actualizarCarrito() {
    const carritoContenido = document.getElementById('carritoContenido');
    const resumenVenta = document.getElementById('resumenVenta');
    const productosJson = document.getElementById('productosJson');
    
    if (carrito.length === 0) {
        carritoContenido.innerHTML = '<p style="text-align: center; color: #7f8c8d; padding: 20px;">No hay productos en el carrito</p>';
        resumenVenta.style.display = 'none';
        productosJson.value = '[]';
        return;
    }
    
    // Mostrar productos en carrito
    let html = '';
    let subtotal = 0;
    
    carrito.forEach((item, index) => {
        const itemSubtotal = item.precio * item.cantidad;
        subtotal += itemSubtotal;
        
        html += `
            <div class="carrito-item">
                <div class="carrito-item-info">
                    <strong>${item.nombre}</strong><br>
                    <small>S/ ${item.precio.toFixed(2)} c/u</small>
                </div>
                <div class="carrito-item-cantidad">
                    <button class="cantidad-btn" onclick="actualizarCantidad(${index}, ${item.cantidad - 1})">-</button>
                    <span>${item.cantidad}</span>
                    <button class="cantidad-btn" onclick="actualizarCantidad(${index}, ${item.cantidad + 1})">+</button>
                    <button class="eliminar-btn" onclick="eliminarProducto(${index})">✕</button>
                </div>
            </div>
        `;
    });
    
    carritoContenido.innerHTML = html;
    resumenVenta.style.display = 'block';
    
    // Calcular y mostrar totales
    const igv = subtotal * 0.18;
    const total = subtotal + igv;
    
    document.getElementById('subtotal').textContent = `S/ ${subtotal.toFixed(2)}`;
    document.getElementById('igv').textContent = `S/ ${igv.toFixed(2)}`;
    document.getElementById('total').textContent = `S/ ${total.toFixed(2)}`;
    
    // Actualizar campo hidden para el formulario
    productosJson.value = JSON.stringify(carrito);
    
    // Recalcular vuelto si hay efectivo ingresado
    calcularVuelto();
}

// Calcular vuelto
function calcularVuelto() {
    const efectivoInput = document.getElementById('efectivoInput');
    const vueltoInfo = document.getElementById('vueltoInfo');
    const subtotal = carrito.reduce((sum, item) => sum + (item.precio * item.cantidad), 0);
    const total = subtotal * 1.18;
    const efectivo = parseFloat(efectivoInput.value) || 0;
    const vuelto = efectivo - total;
    
    if (efectivo > 0) {
        vueltoInfo.style.display = 'block';
        
        if (efectivo >= total) {
            vueltoInfo.className = 'vuelto-info vuelto-positivo';
            vueltoInfo.innerHTML = `💰 Vuelto: S/ ${vuelto.toFixed(2)}`;
        } else {
            vueltoInfo.className = 'vuelto-info vuelto-negativo';
            vueltoInfo.innerHTML = `❌ Faltan: S/ ${Math.abs(vuelto).toFixed(2)}`;
        }
    } else {
        vueltoInfo.style.display = 'none';
    }
}

// Vaciar carrito
function vaciarCarrito() {
    if (confirm('¿Estás seguro de que quieres vaciar el carrito?')) {
        carrito = [];
        guardarCarrito();
        actualizarCarrito();
    }
}

// Inicializar carrito al cargar la página
document.addEventListener('DOMContentLoaded', function() {
    actualizarCarrito();
    
    // Agregar botón para vaciar carrito
    const carritoContenido = document.getElementById('carritoContenido');
    if (carrito.length > 0) {
        const vaciarBtn = document.createElement('button');
        vaciarBtn.textContent = '🗑️ Vaciar Carrito';
        vaciarBtn.className = 'btn btn-danger';
        vaciarBtn.style.width = '100%';
        vaciarBtn.style.marginTop = '10px';
        vaciarBtn.onclick = vaciarCarrito;
        carritoContenido.appendChild(vaciarBtn);
    }
});