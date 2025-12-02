import numpy as np
import matplotlib.pyplot as plt

# Definimos las funciones objetivo
functions = [
    lambda x, y: (x - 2) ** 2 + (y - 2) ** 2,
    lambda x, y: -20 * np.exp(-0.2 * np.sqrt(0.5 * (x ** 2 + y ** 2))) -
                 np.exp(0.5 * (np.cos(2 * np.pi * x) + np.cos(2 * np.pi * y))) + 20 + np.exp(1),
    lambda x, y: -((1 + np.cos(12 * np.sqrt(x ** 2 + y ** 2))) / (0.5 * (x ** 2 + y ** 2) + 2)),
    lambda x, y: 10 * 2 + x ** 2 + y ** 2 - 10 * np.cos(2 * np.pi * x) - 10 * np.cos(2 * np.pi * y),
    lambda x, y: ((x ** 2 / 4000) + (y ** 2 / 4000)) - (np.cos(x) * np.cos(y / np.sqrt(2))) + 1
]

# Configuración del algoritmo de evolución diferencial
def differential_evolution(func, bounds, pop_size, mut, crossp, max_iter):
    dimensions = len(bounds)
    population = np.random.rand(pop_size, dimensions)
    for i in range(dimensions):
        population[:, i] = bounds[i][0] + population[:, i] * (bounds[i][1] - bounds[i][0])
    fitness = np.array([func(ind[0], ind[1]) for ind in population])
    best_idx = np.argmin(fitness)
    best = population[best_idx]
    history = [population.copy()]

    for _ in range(max_iter):
        for j in range(pop_size):
            idxs = [idx for idx in range(pop_size) if idx != j]
            a, b, c = population[np.random.choice(idxs, 3, replace=False)]
            mutant = np.clip(a + mut * (b - c), bounds[0][0], bounds[0][1])
            cross_points = np.random.rand(dimensions) < crossp
            if not np.any(cross_points):
                cross_points[np.random.randint(0, dimensions)] = True
            trial = np.where(cross_points, mutant, population[j])
            f = func(trial[0], trial[1])
            if f < fitness[j]:
                fitness[j] = f
                population[j] = trial
                if f < fitness[best_idx]:
                    best_idx = j
                    best = trial
        history.append(population.copy())
    return best, fitness[best_idx], history

# Configuración para graficar y límites
bounds = [(-5, 5), (-5, 5)]
pop_size = 20
mut = 0.8
crossp = 0.7
max_iter = 50

results = []
histories = []

# Ejecutamos DE para cada función
for func in functions:
    best, best_val, history = differential_evolution(func, bounds, pop_size, mut, crossp, max_iter)
    results.append((best, best_val))
    histories.append(history)

# Graficar las funciones y las trayectorias de las partículas
fig, axes = plt.subplots(3, 2, figsize=(15, 20))
x = np.linspace(bounds[0][0], bounds[0][1], 400)
y = np.linspace(bounds[1][0], bounds[1][1], 400)
X, Y = np.meshgrid(x, y)

for i, func in enumerate(functions):
    Z = func(X, Y)
    ax = axes.flatten()[i]
    ax.contourf(X, Y, Z, levels=50, cmap='viridis')
    ax.set_title(f"Function {i + 1} Optimization")
    ax.set_xlabel("X")
    ax.set_ylabel("Y")
    history = histories[i]
    for generation in history:
        ax.scatter(generation[:, 0], generation[:, 1], color='red', s=10, alpha=0.5)
plt.tight_layout()
plt.show()
