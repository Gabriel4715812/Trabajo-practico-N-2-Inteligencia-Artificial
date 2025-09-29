entrada: B, ΔH_coarse, ΔH_fino, rango_max, tolerancia_h
# Paso 1: muestreo grueso
muestras = [B + i*ΔH_coarse for i in range(-N_coarse, N_coarse+1)]
evaluar cada muestra: palpar (o usar visión si disponible) -> calcular h(muestra)
seleccionar region_prometedora = alrededor del índice con menor h

# Paso 2: refinamiento local
centro = mejor_muestra
for j in 1..max_refinamientos:
    vecinos = [centro + k*ΔH_fino for k in -M..M]
    evaluar vecinos (palpar) -> si alguno cumple criterio -> return A
    centro = vecino con menor h
    si no hay mejoría: aplicar retroceso o ampliar search window
fin
devolver "no encontrado"
