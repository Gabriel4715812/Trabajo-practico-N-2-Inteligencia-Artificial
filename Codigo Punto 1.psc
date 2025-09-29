entrada: B, ΔH, rango_max (cada lado), max_palpaciones
posiciones_probadas = {B}
palpar(B) -> si OK: retornar A
k = 1
while distancia(k*ΔH) <= rango_max and palpaciones < max_palpaciones:
    # probar a la derecha
    mover_a(B + k*ΔH); palpar -> si OK: retornar A
    # probar a la izquierda
    mover_a(B - k*ΔH); palpar -> si OK: retornar A
    k = k + 1
fin while
devolver "no encontrado" (o solicitar asistencia humana)
