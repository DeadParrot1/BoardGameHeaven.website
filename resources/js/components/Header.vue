<template>
    <header class="header">
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <h1>Board Games Store</h1>
                </div>
                <nav class="nav">
                    <router-link to="/" class="nav-link">Главная</router-link>
                    <router-link to="/products" class="nav-link">Товары</router-link>
                    <router-link to="/about" class="nav-link">О нас</router-link>
                </nav>
                <div class="header-actions">
                    <button class="icon-btn" @click="toggleSearch">
                        <img src="/Icons/search.svg" alt="Search" />
                    </button>
                    <button class="icon-btn" @click="toggleCart">
                        <img src="/Icons/card.svg" alt="Cart" />
                    </button>
                    <div v-if="isAuthenticated" class="user-menu">
                        <button class="icon-btn" @click="toggleUserMenu">
                            <img src="/Icons/man.svg" alt="User" />
                        </button>
                        <div v-if="showUserMenu" class="user-dropdown">
                            <router-link to="/orders" class="dropdown-item">
                                <img src="/Icons/my orders.svg" alt="Orders" />
                                Мои заказы
                            </router-link>
                            <button @click="handleLogout" class="dropdown-item">
                                Выйти
                            </button>
                        </div>
                    </div>
                    <router-link v-else to="/login" class="btn-login">Войти</router-link>
                </div>
            </div>
        </div>
    </header>
</template>

<script>
import { useAuthStore } from '../stores/auth';
import { ref, computed } from 'vue';
import { useRouter } from 'vue-router';

export default {
    name: 'Header',
    setup() {
        const authStore = useAuthStore();
        const router = useRouter();
        const showUserMenu = ref(false);

        const isAuthenticated = computed(() => authStore.isAuthenticated);

        const toggleSearch = () => {
            // Search functionality
        };

        const toggleCart = () => {
            // Cart functionality
        };

        const toggleUserMenu = () => {
            showUserMenu.value = !showUserMenu.value;
        };

        const handleLogout = async () => {
            await authStore.logout();
            showUserMenu.value = false;
            router.push('/');
        };

        return {
            isAuthenticated,
            showUserMenu,
            toggleSearch,
            toggleCart,
            toggleUserMenu,
            handleLogout
        };
    }
}
</script>

<style scoped>
.header {
    background: #fff;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    position: sticky;
    top: 0;
    z-index: 1000;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 20px;
}

.header-content {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 0;
}

.logo h1 {
    font-family: 'Montserrat', sans-serif;
    font-weight: 700;
    font-size: 24px;
    color: #333;
    margin: 0;
}

.nav {
    display: flex;
    gap: 30px;
}

.nav-link {
    text-decoration: none;
    color: #333;
    font-weight: 500;
    font-size: 16px;
    transition: color 0.3s;
}

.nav-link:hover {
    color: #667eea;
}

.header-actions {
    display: flex;
    align-items: center;
    gap: 15px;
    position: relative;
}

.icon-btn {
    background: none;
    border: none;
    cursor: pointer;
    padding: 8px;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: background 0.3s;
    border-radius: 8px;
}

.icon-btn:hover {
    background: #f0f0f0;
}

.icon-btn img {
    width: 24px;
    height: 24px;
}

.btn-login {
    padding: 10px 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-weight: 600;
    transition: transform 0.2s;
}

.btn-login:hover {
    transform: translateY(-2px);
}

.user-menu {
    position: relative;
}

.user-dropdown {
    position: absolute;
    top: 100%;
    right: 0;
    background: white;
    border-radius: 8px;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
    margin-top: 10px;
    min-width: 200px;
    overflow: hidden;
}

.dropdown-item {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 12px 20px;
    text-decoration: none;
    color: #333;
    border: none;
    background: none;
    width: 100%;
    text-align: left;
    cursor: pointer;
    font-family: 'Montserrat', sans-serif;
    font-size: 14px;
    transition: background 0.2s;
}

.dropdown-item:hover {
    background: #f5f5f5;
}

.dropdown-item img {
    width: 20px;
    height: 20px;
}
</style>


