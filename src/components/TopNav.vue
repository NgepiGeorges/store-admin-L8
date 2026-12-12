<!--
  AI DISCLOSURE: Adapted from the course starter code with help from Claude (Anthropic, 2026).
  Reviewed by Georges Ndongmo Ngepi (CST8915 Final Project). Change: Best Buy prototype branding
  (original logo drawing and text; this is a student prototype, not the real Best Buy website).
-->
<template>
  <nav>
    <div class="logo">
      <a href="/">
        <img src="/images/store-logo.svg" alt="Store logo">
        <span class="brand">Best Buy<small>Employee portal (prototype)</small></span>
      </a>
    </div>
    <ul class="nav-links" :class="{ 'nav-links--open': isNavOpen }">
      <li><router-link to="/orders" @click="closeNav">Orders</router-link></li>
      <li><router-link to="/products" @click="closeNav">Products</router-link></li>
    </ul>
    <button class="hamburger" @click="toggleNav">
      <span class="hamburger-icon"></span>
    </button>
  </nav>
</template>

<script>
export default {
  name: 'TopNav',
  data() {
    return {
      isNavOpen: false
    }
  },
  methods: {
    toggleNav() {
      this.isNavOpen = !this.isNavOpen
    },
    closeNav() {
      this.isNavOpen = false
    }
  }
}
</script>

<style scoped>
nav {
  display: flex;
  justify-content: space-between;
  align-items: center;
  background-color: #0a2a66;
  color: #fff;
  padding-top: 0.5rem;
  padding-left: 1rem;
  padding-right: 1rem;
  padding-bottom: 1px;
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  font-size: 1.5rem;
  font-weight: bold;
}

.logo a {
  display: flex;
  align-items: center;
  gap: 0.6rem;
  color: #fff;
  text-decoration: none;
}

.brand {
  display: flex;
  flex-direction: column;
  font-size: 1.4rem;
  font-weight: 700;
  line-height: 1.1;
  text-align: left;
}

.brand small {
  font-size: 0.75rem;
  font-weight: 400;
  color: #ffe08a;
}

nav img {
  padding-right: 0;
  width: 48px;
  height: auto;
  align-self: center;
}

.nav-links {
  display: flex;
  list-style: none;
}

.logo {
  display: flex;
  align-items: center;
}

.hamburger {
  display: none;
  background: none;
  border: none;
  cursor: pointer;
  padding: 0;
  margin: 0;
  margin-top: -40px;
}

.hamburger-icon {
  display: block;
  width: 20px;
  height: 2px;
  background-color: #fff;
  position: relative;
  top: 50%;
  transform: translateY(-50%);
}

.hamburger-icon::before,
.hamburger-icon::after {
  content: '';
  display: block;
  width: 20px;
  height: 2px;
  background-color: #fff;
  position: absolute;
  left: 0;
}

.hamburger-icon::before {
  top: -6px;
}

.hamburger-icon::after {
  bottom: -6px;
}

@media (max-width: 768px) {
  .nav-links {
    display: none;
    position: absolute;
    top: 100%;
    left: 0;
    right: 0;
    background-color: #0a2a66;
    padding: 1rem;
  }

  .nav-links--open {
    display: block;
  }

  .nav-links--open li {
    padding: 0.5rem 0;
  }

  .hamburger {
    display: block;
  }
}
</style>