# Guía de Uso Efectivo de Gemini CLI

## Introducción: De Reactivo a Proactivo

Esta guía te enseña a usar herramientas de IA (como Gemini CLI, GitHub Copilot, ChatGPT) de forma **proactiva** en lugar de **reactiva**. El objetivo es que te conviertas en un desarrollador confiante que aprende y crece, no uno dependiente de copiar y pegar soluciones.

**Analogía**: Usar IA reactivamente es como usar GPS para llegar a un lugar pero nunca aprender la ruta. Usar IA proactivamente es preguntar al GPS **por qué** eligió esa ruta, para que la próxima vez puedas navegar independientemente.

---

## 1. Estrategias de Prompting Proactivo

### ❌ Prompting Reactivo (NO HAGAS ESTO)

```
"Dame código para una petición GET en Flutter con Dio"
```

**Problemas:**
- No proporciona contexto
- Pide una solución completa sin pensar
- No fomenta el aprendizaje
- Solución genérica que puede no aplicar a tu caso

### ✅ Prompting Proactivo (HAZ ESTO)

```
"Estoy implementando una petición GET para obtener detalles de una tarea por ID 
desde la API de JSONPlaceholder usando Dio. Ya configuré mi DioClient con base URL 
e interceptores. 

¿Puedes explicarme:
1. ¿Cómo manejar el caso donde el taskId no existe (404)?
2. ¿Qué códigos de estado HTTP debo esperar para éxito/fallo?
3. ¿En qué parte de mi arquitectura debo convertir la respuesta JSON a mi modelo Task?"
```

**Por qué funciona:**
- **Contexto**: Demuestras que has hecho trabajo previo
- **Necesidad específica**: No pides la solución completa
- **Intención de aprendizaje**: Preguntas "por qué" y "dónde", no solo "qué"

---

## 2. Patrones de Prompts Efectivos

### Patrón 1: Contexto + Problema + Pregunta Específica

```
Contexto: "Tengo una app Flutter con Clean Architecture (domain, data, presentation)"
Problema: "Necesito decidir dónde manejar errores de red"
Pregunta: "¿Debería lanzar excepciones desde el data source o convertirlas a 
Result<T> en el repositorio? ¿Cuáles son los trade-offs de cada enfoque?"
```

### Patrón 2: Código + Revisión

```
"Aquí está mi implementación del TasksRemoteDataSource:
[pega tu código]

¿Hay casos edge que no estoy manejando? 
¿Los mensajes de error son amigables para estudiantes universitarios?"
```

### Patrón 3: Error + Depuración

```
"Estoy obteniendo 'DioException: Connection timeout' al llamar POST /posts.
Aquí está mi configuración de DioClient:
[pega configuración]

Mi internet funciona bien en otras apps. ¿Qué podría causar esto?"
```

### Patrón 4: Comparación de Enfoques

```
"Estoy decidiendo entre usar BLoC y Riverpod para state management en esta app.
Características del proyecto:
- 3-4 pantallas simples
- Peticiones HTTP básicas
- Sin estado complejo compartido

¿Cuál recomiendas y por qué?"
```

---

## 3. Code Review con Gemini

Después de escribir código, pide revisión:

### Ejemplo de Prompt de Revisión

```
"Revisa esta implementación de manejo de errores:

[código de TasksRepositoryImpl]

Pregunta específica:
1. ¿Hay casos edge que no estoy considerando?
2. ¿Los mensajes de error son claros para usuarios finales?
3. ¿Debería agregar logging para debugging?
4. ¿Hay algún antipatrón o code smell?"
```

### Checklist de Revisión

Cuando pidas revisión, incluye:
- [ ] El código completo (no fragmentos)
- [ ] Contexto de dónde vive en la arquitectura
- [ ] Qué has probado ya
- [ ] Casos específicos que te preocupan

---

## 4. Debugging con Gemini como Rubber Duck

### Método de Rubber Duck Debugging

Cuando encuentres un error, escribe tu pregunta como si explicaras el problema a un compañero:

```
"Tengo un problema extraño:

Situación:
- Al presionar el botón 'Create Task', el formulario se valida correctamente
- La petición HTTP se envía (veo el log en consola)
- Pero el CircularProgressIndicator nunca aparece

Código relevante:
[pega código del botón y _submitTask]

Lo que he intentado:
- Verificar que setState se llama (agregué prints)
- Confirmar que _isLoading cambia a true
- El widget se reconstruye (probé con Text(_isLoading.toString()))

¿Qué podría estar pasando?"
```

### Plantilla de Debugging

```
Problema: [Describe qué esperabas vs qué obtuviste]

Contexto:
- Framework/versión: Flutter 3.35.0
- Dependencias relevantes: dio 5.9.0, riverpod 3.0.3

Código relevante:
[pega código mínimo reproducible]

Lo que he intentado:
1. [Intento 1]
2. [Intento 2]
3. [Intento 3]

Logs/Errores:
[pega stack trace o logs]

Pregunta específica:
¿Qué debo verificar/cambiar para resolver esto?
```

---

## 5. Aprendiendo de Respuestas de IA

### No solo copies el código

Cuando Gemini te dé una solución:

1. **Lee toda la explicación** antes de copiar código
2. **Pregunta "por qué"** si algo no tiene sentido
3. **Pide alternativas**: "¿Hay otra forma de hacer esto?"
4. **Comprende los trade-offs**: "¿Cuáles son las desventajas de este enfoque?"

### Ejemplo de Seguimiento

```
Prompt inicial: "¿Cómo implemento retry logic para peticiones HTTP fallidas?"

Respuesta de Gemini: [código con retry]

Tu seguimiento:
"Gracias, entiendo el código. Algunas preguntas:
1. ¿Por qué usas exponential backoff en lugar de delay fijo?
2. ¿Cómo decido cuántos retries son apropiados?
3. ¿Esto funciona para todos los errores o solo algunos?
4. ¿Debería mostrar al usuario que estoy reintentando?"
```

---

## 6. Casos de Uso Prácticos

### Caso 1: Diseño de Arquitectura

```
"Estoy diseñando la arquitectura para una feature de 'comentarios' en mi app.

Requisitos:
- Los usuarios pueden agregar comentarios a tareas
- Los comentarios se guardan en el servidor
- Necesito mostrar comentarios en tiempo real (sin refresh manual)

¿Cómo estructurarías esto en Clean Architecture?
¿Necesito un WebSocket o polling es suficiente?"
```

### Caso 2: Optimización de Performance

```
"Mi ListView con 100+ tareas se siente lento al scroll.

Detalles:
- Cada item tiene una imagen de 200x200 cargada de red
- Uso ListView.builder (no ListView con lista fija)
- Las imágenes vienen de una API sin cache

¿Qué estrategias de optimización recomiendas?
¿Debería usar cached_network_image o hay mejores opciones?"
```

### Caso 3: Testing

```
"Necesito escribir tests para mi TasksRepository.

Ya tengo:
- Mockito configurado
- Un TaskModel de ejemplo

¿Qué casos debo testear?
¿Cómo mockeo correctamente el DioClient?
¿Debo testear los errores de red o solo happy path?"
```

---

## 7. Errores Comunes al Usar IA

### ❌ Error 1: Copiar sin Entender

**Síntoma**: El código funciona pero no sabes por qué

**Solución**: Pide explicación línea por línea
```
"Explícame este código línea por línea, especialmente la parte de [concepto confuso]"
```

### ❌ Error 2: No Proporcionar Contexto

**Síntoma**: Gemini te da respuestas genéricas que no aplican

**Solución**: Siempre incluye:
- Stack tecnológico (Flutter, Dart versión)
- Arquitectura que usas
- Dependencias relevantes
- Restricciones del proyecto

### ❌ Error 3: Aceptar Primera Solución

**Síntoma**: No explores alternativas

**Solución**: Pregunta
```
"¿Hay otras formas de hacer esto? ¿Cuáles son los pros/cons de cada una?"
```

---

## 8. Gemini como Mentor, No como Vending Machine

### Mentalidad de Mentor

Piensa en Gemini como un mentor senior que:
- Te hace pensar antes de darte respuestas
- Te guía hacia soluciones, no te las da directamente
- Te enseña patrones reutilizables

### Preguntas de Mentor

En lugar de: "Dame código para X"

Pregunta: 
- "¿Qué patrones existen para resolver X?"
- "¿Cómo pensarías el problema antes de escribir código?"
- "¿Qué consideraciones debo tener para X?"

---

## 9. Ejercicio Práctico

### Desafío: Refactoring con Gemini

1. **Identifica un código que escribiste** (por ejemplo, tu TasksRemoteDataSource)

2. **Pide revisión proactivamente**:
```
"Este es mi TasksRemoteDataSource actual:
[código]

Objetivos:
- Hacer el código más testeable
- Mejorar manejo de errores
- Seguir principios SOLID

¿Qué refactorings sugerirías y por qué?"
```

3. **Implementa los cambios** entendiendo cada uno

4. **Compara antes/después** y documenta qué aprendiste

---

## 10. Recursos Adicionales

### Comandos Útiles de Gemini CLI

```bash
# Instalar Gemini CLI
npm install -g @google/gemini-cli

# Iniciar sesión
gemini

# Instalar extensión Flutter
gemini extensions install https://github.com/gemini-cli-extensions/flutter.git --auto-update

# Usar en el proyecto
cd smart_task_manager
gemini chat
```

### Prompts Favoritos

Guarda estos prompts para reutilizar:

1. **Code Review**:
   "Revisa [archivo] para: seguridad, performance, legibilidad, best practices"

2. **Debugging**:
   "Debug este error: [error]. Código relevante: [código]. Ya intenté: [intentos]"

3. **Aprendizaje**:
   "Explica [concepto] como si fuera para alguien que sabe [conocimiento previo]"

4. **Arquitectura**:
   "Compara [opción A] vs [opción B] para [caso de uso]. Considera: [restricciones]"

---

## Conclusión

El uso efectivo de IA no se trata de obtener código gratis, se trata de:
- **Acelerar tu aprendizaje** con feedback inmediato
- **Validar tus ideas** antes de implementarlas
- **Entender patrones** que puedes aplicar en el futuro
- **Desarrollar intuición** para resolver problemas

**Recuerda**: La IA es una herramienta poderosa, pero **TÚ** eres el desarrollador. Tu juicio, creatividad y comprensión profunda son irremplazables.

---

## Próximos Pasos

Ahora que sabes usar Gemini efectivamente:

1. ✅ Revisa tu código actual con los prompts de esta guía
2. ✅ Implementa tests unitarios (Phase 7)
3. ✅ Pide feedback sobre tu arquitectura
4. ✅ Pregunta sobre optimizaciones posibles

**Happy coding! 🚀**
