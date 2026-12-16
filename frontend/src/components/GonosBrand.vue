<script setup>
defineProps({
  showText: {
    type: Boolean,
    default: true
  },
  size: {
    type: String,
    default: 'md' // 'sm', 'md', 'lg'
  }
})
</script>

<template>
  <router-link
    to="/"
    class="gonos-brand"
    :class="[`size-${size}`]"
    title="Ir al inicio - Gonos"
    aria-label="Gonos - Ir al inicio"
  >
    <div class="logo-icon-wrapper">
      <svg
        class="gonos-logo-svg"
        viewBox="0 0 32 39"
        fill="none"
        shape-rendering="geometricPrecision"
        xmlns="http://www.w3.org/2000/svg"
        aria-hidden="true"
      >
        <!-- Cara izquierda y techo interno (sombra) -->
        <path
          class="face face-dark"
          d="M1 24.80 V10.09 L16.75 1 V7.06 L5.50 13.56 V22.21 Z"
        />
        <!-- Frente interno del gancho de la G (tono medio) -->
        <path
          class="face face-mid"
          d="M16 24.80 V20.48 L23.48 24.81 V28.80 Z"
        />
        <!-- Plataforma superior en U (cara iluminada) -->
        <path
          class="face face-light"
          d="M1 24.80 L5.50 22.21 L16.75 28.70 L23.48 24.81 L16 20.48 L19.75 18.32 L31 24.80 L16 33.46 Z"
        />
        <!-- Cara superior derecha (tono medio) -->
        <path
          class="face face-mid"
          d="M16.75 1 L31 9.22 V15.28 L16.75 7.06 Z"
        />
        <!-- Cara inferior izquierda (tono medio) -->
        <path
          class="face face-mid"
          d="M1 24.80 L16 33.46 V37.79 L1 29.13 Z"
        />
        <!-- Cara inferior derecha (sombra) -->
        <path
          class="face face-dark"
          d="M16 33.46 L31 24.80 V29.13 L16 37.79 Z"
        />
      </svg>
    </div>
    <span v-if="showText" class="gonos-brand-text" aria-hidden="true">onos</span>
  </router-link>
</template>

<style scoped>
.gonos-brand {
  display: inline-flex;
  align-items: center;
  gap: 2px;
  text-decoration: none;
  cursor: pointer;
  outline: none;
  user-select: none;
  border-radius: var(--radius-md);
  padding: 4px 8px;
  margin: -4px -8px;
  flex-shrink: 0;
  transition: transform var(--transition-fast), filter var(--transition-fast), background-color var(--transition-fast);
}

.logo-icon-wrapper {
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  transition: transform var(--transition-fast), filter var(--transition-fast);
}

.gonos-logo-svg {
  display: block;
  transition: transform var(--transition-fast), filter var(--transition-fast);
}

.face {
  stroke-width: 0.25;
  stroke-linejoin: round;
}

.face-light {
  fill: var(--color-accent-light);
  stroke: var(--color-accent-light);
}

.face-mid {
  fill: var(--color-accent);
  stroke: var(--color-accent);
}

.face-dark {
  fill: var(--color-accent-dark);
  stroke: var(--color-accent-dark);
}

.gonos-brand-text {
  font-family: inherit;
  font-weight: 800;
  letter-spacing: -0.025em;
  color: var(--color-text);
  line-height: 1;
  transform: translateY(1px);
  transition: color var(--transition-fast);
}

/* Tamaños: el logo actúa como la "G" inicial seguida de "onos" */
.size-sm {
  gap: 2px;
}
.size-sm .gonos-logo-svg {
  width: 22px;
  height: 27px;
}
.size-sm .gonos-brand-text {
  font-size: 1.24rem;
}

.size-md {
  gap: 2.5px;
}
.size-md .gonos-logo-svg {
  width: 28px;
  height: 34px;
}
.size-md .gonos-brand-text {
  font-size: 1.56rem;
}

.size-lg {
  gap: 3px;
}
.size-lg .gonos-logo-svg {
  width: 36px;
  height: 44px;
}
.size-lg .gonos-brand-text {
  font-size: 1.92rem;
}

/* Microinteracciones y Efectos Hover / Active */
.gonos-brand:hover {
  background-color: var(--color-accent-soft);
}

.gonos-brand:hover .logo-icon-wrapper {
  transform: translateY(-1px) scale(1.06);
  filter: drop-shadow(0 2px 8px var(--color-accent-soft));
}

.gonos-brand:hover .gonos-brand-text {
  color: var(--color-accent);
}

.gonos-brand:active {
  transform: scale(0.95);
  background-color: transparent;
}

.gonos-brand:active .logo-icon-wrapper {
  transform: scale(0.94);
  filter: none;
}

.gonos-brand:focus-visible {
  box-shadow: 0 0 0 3px var(--color-accent-soft);
}
</style>
