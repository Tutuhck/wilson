#!/usr/bin/env python3
import sqlite3
import os
import sys
import json

DB = os.path.expanduser("~/.wilson/data/wilson.db")

def add_book(conn, titulo, autor, categoria):
    c = conn.cursor()
    c.execute("INSERT INTO libros (titulo, autor, categoria, estado) VALUES (?,?,?,?)",
              (titulo, autor, categoria, 'pending'))
    conn.commit()
    print(f"✓ Añadido '{titulo}'")

def list_books(conn):
    c = conn.cursor()
    c.execute("SELECT titulo, autor, estado, progreso FROM libros")
    rows = c.fetchall()
    if not rows:
        print("No hay libros registrados.")
        return
    print("\n📚 TU BIBLIOTECA")
    print("="*80)
    for t, a, e, p in rows:
        icon = "✓" if e == 'finished' else ("📖" if e == 'reading' else "📚")
        prog = f"{p}%" if p > 0 else "--"
        print(f"  {icon} {t[:40]:<40} {a[:20]:<20} {prog:>5}")
    print("="*80 + "\n")

def update_progress(conn, titulo, progreso, estado):
    c = conn.cursor()
    c.execute("UPDATE libros SET progreso=?, estado=? WHERE titulo=?", (progreso, estado, titulo))
    conn.commit()
    print("✓ Actualizado")

def main():
    if len(sys.argv) < 2:
        print("Uso: wilson library {add|list|update}")
        return
    conn = sqlite3.connect(DB)
    cmd = sys.argv[1]
    if cmd == 'add':
        titulo = input("Título: ")
        autor = input("Autor: ")
        categoria = input("Categoría: ")
        add_book(conn, titulo, autor, categoria)
    elif cmd == 'list':
        list_books(conn)
    elif cmd == 'update':
        titulo = input("Título: ")
        prog = int(input("Progreso (%): "))
        est = input("Estado (pending/reading/finished): ")
        update_progress(conn, titulo, prog, est)
    else:
        print("Comando desconocido")
    conn.close()

if __name__ == "__main__":
    main()
