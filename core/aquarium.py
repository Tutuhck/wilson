#!/usr/bin/env python3
# Acuario virtual con curses y persistencia SQLite
import curses
import sqlite3
import os
import random
import sys
import json

DB = os.path.expanduser("~/.wilson/data/wilson.db")

# ------------------------------------------------------------
# Funciones de base de datos
# ------------------------------------------------------------
def init_db():
    """Carga criaturas por defecto si la tabla está vacía"""
    conn = sqlite3.connect(DB)
    c = conn.cursor()
    c.execute("SELECT COUNT(*) FROM criaturas")
    if c.fetchone()[0] == 0:
        # Criaturas de ejemplo
        criaturas = [
            ('pez', 'Neo', 'payaso', '🐟', 10, 6, 1, 2, 'CYA'),
            ('pez', 'Burbuja', 'globo', '🐡', 40, 9, -1, 1, 'AMA'),
            ('pez', 'Dory', 'cirujano', '🐠', 65, 4, 1, 3, 'AZU'),
            ('tiburon', 'Bruce', 'tiburon', '🦈', 5, 7, 1, 1, 'GRI'),
            ('pato', 'Donald', 'pato', '🦆', 30, 1, 1, 2, 'AMA'),
            ('caracol', 'Gary', 'comun', '🐌', 15, 14, 1, 1, 'VER'),
        ]
        for c_data in criaturas:
            c.execute('''INSERT INTO criaturas
                (tipo, nombre, especie, emoji, x, y, dir, vel, color)
                VALUES (?,?,?,?,?,?,?,?,?)''', c_data)
        conn.commit()
    conn.close()

def load_stats(conn):
    c = conn.cursor()
    c.execute("SELECT dia, hambre, suciedad, puntos FROM estado LIMIT 1")
    return c.fetchone()

def update_stats(conn, dia=None, hambre=None, suciedad=None, puntos=None):
    c = conn.cursor()
    updates = []
    params = []
    if dia is not None:
        updates.append("dia=?")
        params.append(dia)
    if hambre is not None:
        updates.append("hambre=?")
        params.append(hambre)
    if suciedad is not None:
        updates.append("suciedad=?")
        params.append(suciedad)
    if puntos is not None:
        updates.append("puntos=?")
        params.append(puntos)
    if updates:
        c.execute(f"UPDATE estado SET {','.join(updates)}", params)
        conn.commit()

def load_creatures(conn):
    c = conn.cursor()
    c.execute("SELECT id, tipo, nombre, especie, emoji, x, y, dir, vel, color FROM criaturas")
    rows = c.fetchall()
    creatures = []
    for row in rows:
        creatures.append({
            'id': row[0],
            'tipo': row[1],
            'nombre': row[2],
            'especie': row[3],
            'emoji': row[4],
            'x': row[5],
            'y': row[6],
            'dir': row[7],
            'vel': row[8],
            'color': row[9]
        })
    return creatures

def save_creatures(conn, creatures):
    c = conn.cursor()
    for cr in creatures:
        c.execute('''UPDATE criaturas SET x=?, y=?, dir=?
                     WHERE id=?''', (cr['x'], cr['y'], cr['dir'], cr['id']))
    conn.commit()

def add_creature(conn, tipo, nombre, especie, emoji, x, y, dir_, vel, color):
    c = conn.cursor()
    c.execute('''INSERT INTO criaturas
        (tipo, nombre, especie, emoji, x, y, dir, vel, color)
        VALUES (?,?,?,?,?,?,?,?,?)''',
        (tipo, nombre, especie, emoji, x, y, dir_, vel, color))
    conn.commit()

# ------------------------------------------------------------
# Lógica del acuario
# ------------------------------------------------------------
def move_creatures(creatures, max_y, max_x):
    for cr in creatures:
        # Solo mover dentro de los límites
        new_x = cr['x'] + cr['dir'] * cr['vel']
        # Rebote en bordes
        if cr['tipo'] in ('pato', 'barco'):
            # Los patos nadan en la superficie (y=1 fijo)
            cr['y'] = 1
            if new_x <= 1 or new_x >= max_x - 5:
                cr['dir'] *= -1
            else:
                cr['x'] = new_x
        else:
            # Criaturas acuáticas
            if new_x <= 2 or new_x >= max_x - 8:
                cr['dir'] *= -1
            else:
                cr['x'] = new_x
            # Movimiento vertical aleatorio (a veces)
            if random.random() < 0.05:
                new_y = cr['y'] + random.choice([-1, 1])
                if 2 <= new_y <= max_y - 6:
                    cr['y'] = new_y

def get_emoji_and_color(especie, color_code):
    # Mapeo de colores curses
    color_map = {
        'CYA': curses.COLOR_CYAN,
        'MAG': curses.COLOR_MAGENTA,
        'VER': curses.COLOR_GREEN,
        'AMA': curses.COLOR_YELLOW,
        'AZU': curses.COLOR_BLUE,
        'ROJ': curses.COLOR_RED,
        'GRI': curses.COLOR_WHITE,
    }
    # Usamos un par de color simple (podría ampliarse)
    return color_map.get(color_code, curses.COLOR_CYAN)

def draw_aquarium(stdscr, creatures, stats, max_y, max_x):
    stdscr.clear()
    # Fondo de agua (azul claro)
    try:
        curses.init_pair(1, curses.COLOR_CYAN, curses.COLOR_BLUE)
        stdscr.bkgd(' ', curses.color_pair(1))
    except:
        pass
    # Línea de superficie
    stdscr.attron(curses.A_BOLD)
    stdscr.addstr(0, 0, "═" * max_x, curses.color_pair(1))
    stdscr.attroff(curses.A_BOLD)

    # Dibujar cada criatura
    for cr in creatures:
        y = cr['y']
        x = cr['x']
        if 0 <= y < max_y and 0 <= x < max_x:
            try:
                # Asignar color según 'color'
                color_code = cr['color']
                color_id = 1
                if color_code == 'AMA':
                    curses.init_pair(2, curses.COLOR_YELLOW, curses.COLOR_BLUE)
                    color_id = 2
                elif color_code == 'ROJ':
                    curses.init_pair(3, curses.COLOR_RED, curses.COLOR_BLUE)
                    color_id = 3
                elif color_code == 'MAG':
                    curses.init_pair(4, curses.COLOR_MAGENTA, curses.COLOR_BLUE)
                    color_id = 4
                else:
                    color_id = 1
                stdscr.addstr(y, x, cr['emoji'], curses.color_pair(color_id))
            except:
                stdscr.addstr(y, x, cr['emoji'])

    # Burbujas (aleatorias)
    for _ in range(5):
        bx = random.randint(1, max_x-2)
        by = random.randint(2, max_y-4)
        try:
            stdscr.addstr(by, bx, '.', curses.color_pair(1))
        except:
            pass

    # Barra de estado inferior
    status_y = max_y - 2
    estado_str = f" Día {stats[0]} | 🍽️ {stats[1]}% | 💩 {stats[2]}% | ⭐ {stats[3]} pts "
    stdscr.addstr(status_y, 2, estado_str)
    stdscr.addstr(status_y + 1, 2, "[F] Alimentar  [C] Limpiar  [A] Añadir criatura  [L] Logros  [T] Tienda  [Q] Salir")
    stdscr.refresh()

def show_logros(stdscr):
    conn = sqlite3.connect(DB)
    c = conn.cursor()
    c.execute("SELECT nombre, descripcion, conseguido, progreso, meta FROM logros")
    logros = c.fetchall()
    conn.close()
    h, w = stdscr.getmaxyx()
    # Ventana emergente
    win = curses.newwin(10, 60, h//2-5, w//2-30)
    win.box()
    win.addstr(1, 2, "🏆 LOGROS")
    row = 3
    for l in logros:
        estado = "✅" if l[2] else "🔒"
        texto = f"{estado} {l[0]}: {l[1]}"
        if l[4] > 0:
            texto += f" ({l[3]}/{l[4]})"
        win.addstr(row, 2, texto[:56])
        row += 1
    win.refresh()
    win.getch()
    win.clear()

def add_creature_interactive(stdscr):
    h, w = stdscr.getmaxyx()
    win = curses.newwin(8, 50, h//2-4, w//2-25)
    win.box()
    win.addstr(1, 2, "Añadir criatura")
    win.addstr(2, 2, "Tipo (pez,medusa,caracol,camaron,pato,tiburon): ")
    curses.echo()
    tipo = win.getstr(3, 2, 20).decode().strip()
    win.addstr(4, 2, "Nombre: ")
    nombre = win.getstr(5, 2, 20).decode().strip()
    curses.noecho()
    if tipo and nombre:
        # Asignar emoji y especie por defecto
        emoji_map = {
            'pez': '🐟', 'medusa': '🎐', 'caracol': '🐌',
            'camaron': '🦐', 'pato': '🦆', 'tiburon': '🦈'
        }
        emoji = emoji_map.get(tipo, '🐟')
        especie = tipo
        x = random.randint(5, w-15)
        y = random.randint(3, h-8)
        dir_ = random.choice([-1,1])
        vel = random.randint(1,3)
        color = random.choice(['CYA','MAG','AMA','AZU','VER'])
        conn = sqlite3.connect(DB)
        add_creature(conn, tipo, nombre, especie, emoji, x, y, dir_, vel, color)
        conn.close()
        win.addstr(7, 2, "✓ Añadida. Pulsa cualquier tecla.")
        win.refresh()
        win.getch()
    win.clear()

def tienda(stdscr, stats):
    h, w = stdscr.getmaxyx()
    win = curses.newwin(10, 60, h//2-5, w//2-30)
    win.box()
    win.addstr(1, 2, f"🏪 TIENDA  (Tienes {stats[3]} pts)")
    win.addstr(2, 2, "1. Roca decorativa (50 pts)")
    win.addstr(3, 2, "2. Alga (30 pts)")
    win.addstr(4, 2, "3. Castillo (100 pts)")
    win.addstr(5, 2, "4. Burbujas extra (75 pts)")
    win.addstr(6, 2, "Elige (0 cancelar): ")
    curses.echo()
    op = win.getstr(7, 2, 1).decode().strip()
    curses.noecho()
    conn = sqlite3.connect(DB)
    if op == '1' and stats[3] >= 50:
        update_stats(conn, puntos=stats[3]-50)
        win.addstr(8, 2, "¡Has comprado una roca!")
    elif op == '2' and stats[3] >= 30:
        update_stats(conn, puntos=stats[3]-30)
        win.addstr(8, 2, "¡Alga plantada!")
    elif op == '3' and stats[3] >= 100:
        update_stats(conn, puntos=stats[3]-100)
        win.addstr(8, 2, "¡Castillo colocado!")
    elif op == '4' and stats[3] >= 75:
        update_stats(conn, puntos=stats[3]-75)
        win.addstr(8, 2, "¡Burbujas mejoradas!")
    else:
        win.addstr(8, 2, "No tienes suficientes puntos o opción inválida.")
    win.refresh()
    win.getch()
    win.clear()
    conn.close()

# ------------------------------------------------------------
# Bucle principal
# ------------------------------------------------------------
def main(stdscr):
    curses.curs_set(0)
    stdscr.nodelay(1)   # getch no bloqueante
    curses.start_color()
    curses.use_default_colors()
    # Inicializar DB si no existe
    if not os.path.exists(DB):
        # La base ya debería estar creada por el script principal
        pass
    conn = sqlite3.connect(DB)

    stats = load_stats(conn)
    creatures = load_creatures(conn)

    last_move = 0
    while True:
        max_y, max_x = stdscr.getmaxyx()
        if max_y < 20 or max_x < 40:
            stdscr.addstr(0,0,"Terminal demasiado pequeña. Amplía la ventana.")
            stdscr.refresh()
            curses.napms(1000)
            continue

        now = curses.NAPMS // 1000  # segundos aproximados
        # Movimiento cada 0.2 segundos
        if (curses.NAPMS // 200) % 5 == 0:   # truco simple
            move_creatures(creatures, max_y, max_x)
            save_creatures(conn, creatures)
            # Reducir hambre y aumentar suciedad cada cierto tiempo
            if random.random() < 0.01:
                new_hambre = max(0, stats[1] - random.randint(1,3))
                new_suciedad = min(100, stats[2] + random.randint(1,2))
                update_stats(conn, hambre=new_hambre, suciedad=new_suciedad)
                stats = load_stats(conn)

        draw_aquarium(stdscr, creatures, stats, max_y, max_x)

        key = stdscr.getch()
        if key == ord('q') or key == ord('Q'):
            break
        elif key == ord('f') or key == ord('F'):
            # Alimentar
            new_hambre = min(100, stats[1] + 25)
            new_puntos = stats[3] + 10
            update_stats(conn, hambre=new_hambre, puntos=new_puntos)
            stats = load_stats(conn)
            # Mostrar mensaje temporal
            h, w = stdscr.getmaxyx()
            msg = "🍽️ ALIMENTANDO..."
            stdscr.addstr(h-4, w//2-10, msg)
            stdscr.refresh()
            curses.napms(500)
        elif key == ord('c') or key == ord('C'):
            # Limpiar
            update_stats(conn, suciedad=0)
            stats = load_stats(conn)
            h, w = stdscr.getmaxyx()
            stdscr.addstr(h-4, w//2-10, "🧹 LIMPIANDO...")
            stdscr.refresh()
            curses.napms(500)
        elif key == ord('a') or key == ord('A'):
            stdscr.nodelay(0)
            add_creature_interactive(stdscr)
            creatures = load_creatures(conn)
            stdscr.nodelay(1)
        elif key == ord('l') or key == ord('L'):
            stdscr.nodelay(0)
            show_logros(stdscr)
            stdscr.nodelay(1)
        elif key == ord('t') or key == ord('T'):
            stdscr.nodelay(0)
            tienda(stdscr, stats)
            stats = load_stats(conn)
            stdscr.nodelay(1)

        curses.napms(50)  # pequeño descanso para no saturar CPU

    conn.close()

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "--init-db":
        init_db()
    else:
        curses.wrapper(main)
