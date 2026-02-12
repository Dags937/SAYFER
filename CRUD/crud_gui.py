import tkinter as tk
from tkinter import ttk, messagebox
from conexion import conectar
import mysql.connector
from datetime import datetime

ventana = tk.Tk()
ventana.title("Sistema CRUD - Usuarios")
ventana.geometry("900x600")
ventana.configure(bg='#f0f0f0')

# ============================================
# PASO 2: FORMULARIO DE INGRESO
# ============================================

# Frame (contenedor) para el formulario - como una caja dentro de la ventana
frame_formulario = tk.Frame(ventana, bg='white', relief=tk.RIDGE, bd=2)
frame_formulario.pack(pady=20, padx=20, fill='x')  # fill='x' ocupa todo el ancho

# --- Campo 1: Nombre ---
tk.Label(frame_formulario, text="Nombre:", bg='white', font=('Arial', 11)).grid(row=0, column=0, padx=10, pady=10, sticky='e')
entry_nombre = tk.Entry(frame_formulario, width=30, font=('Arial', 11))
entry_nombre.grid(row=0, column=1, padx=10, pady=10)

# --- Campo 2: Apellido ---
tk.Label(frame_formulario, text="Apellido:", bg='white', font=('Arial', 11)).grid(row=1, column=0, padx=10, pady=10, sticky='e')
entry_apellido = tk.Entry(frame_formulario, width=30, font=('Arial', 11))
entry_apellido.grid(row=1, column=1, padx=10, pady=10)

# --- Campo 3: Fecha ---
tk.Label(frame_formulario, text="Fecha (YYYY-MM-DD):", bg='white', font=('Arial', 11)).grid(row=2, column=0, padx=10, pady=10, sticky='e')
entry_fecha = tk.Entry(frame_formulario, width=30, font=('Arial', 11))
entry_fecha.grid(row=2, column=1, padx=10, pady=10)
entry_fecha.insert(0, datetime.now().strftime('%Y-%m-%d'))  # Fecha actual por defecto

# --- Campo 4: Rol (Combobox) ---
tk.Label(frame_formulario, text="Rol:", bg='white', font=('Arial', 11)).grid(row=3, column=0, padx=10, pady=10, sticky='e')
combo_rol = ttk.Combobox(frame_formulario, values=['Trabajador', 'Administrador', 'Supervisor'], 
                         state='readonly', font=('Arial', 11), width=27)
combo_rol.grid(row=3, column=1, padx=10, pady=10)
combo_rol.set('Trabajador')  # Valor por defecto

# --- Campo 5: Estado (Combobox) ---
tk.Label(frame_formulario, text="Estado:", bg='white', font=('Arial', 11)).grid(row=4, column=0, padx=10, pady=10, sticky='e')
combo_estado = ttk.Combobox(frame_formulario, values=['activo', 'inactivo'], 
                           state='readonly', font=('Arial', 11), width=27)
combo_estado.grid(row=4, column=1, padx=10, pady=10)
combo_estado.set('activo')

ventana.mainloop()
