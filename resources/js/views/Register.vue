<template>
    <div class="register-page">
        <div class="register-container">
            <div class="register-card">
                <h2>Регистрация</h2>
                <form @submit.prevent="handleRegister">
                    <div class="form-group">
                        <label>Имя</label>
                        <input
                            type="text"
                            v-model="form.name"
                            required
                            placeholder="Введите имя"
                        />
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input
                            type="email"
                            v-model="form.email"
                            required
                            placeholder="Введите email"
                        />
                    </div>
                    <div class="form-group">
                        <label>Пароль</label>
                        <input
                            type="password"
                            v-model="form.password"
                            required
                            placeholder="Введите пароль"
                            minlength="8"
                        />
                    </div>
                    <div class="form-group">
                        <label>Подтвердите пароль</label>
                        <input
                            type="password"
                            v-model="form.password_confirmation"
                            required
                            placeholder="Подтвердите пароль"
                            minlength="8"
                        />
                    </div>
                    <div v-if="error" class="error-message">{{ error }}</div>
                    <button type="submit" :disabled="loading" class="btn-primary">
                        {{ loading ? 'Регистрация...' : 'Зарегистрироваться' }}
                    </button>
                    <p class="login-link">
                        Уже есть аккаунт? 
                        <router-link to="/login">Войти</router-link>
                    </p>
                </form>
            </div>
        </div>
    </div>
</template>

<script>
import { useAuthStore } from '../stores/auth';
import { useRouter } from 'vue-router';
import { ref } from 'vue';

export default {
    name: 'Register',
    setup() {
        const authStore = useAuthStore();
        const router = useRouter();
        const loading = ref(false);
        const error = ref('');
        
        const form = ref({
            name: '',
            email: '',
            password: '',
            password_confirmation: ''
        });

        const handleRegister = async () => {
            if (form.value.password !== form.value.password_confirmation) {
                error.value = 'Пароли не совпадают';
                return;
            }

            loading.value = true;
            error.value = '';
            
            const result = await authStore.register(form.value);
            
            if (result.success) {
                router.push('/');
            } else {
                error.value = result.message;
            }
            
            loading.value = false;
        };

        return {
            form,
            loading,
            error,
            handleRegister
        };
    }
}
</script>

<style scoped>
.register-page {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 20px;
}

.register-container {
    width: 100%;
    max-width: 450px;
}

.register-card {
    background: white;
    border-radius: 16px;
    padding: 40px;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
}

.register-card h2 {
    font-family: 'Montserrat', sans-serif;
    font-weight: 700;
    font-size: 32px;
    margin-bottom: 30px;
    text-align: center;
    color: #333;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
    color: #555;
    font-size: 14px;
}

.form-group input {
    width: 100%;
    padding: 12px 16px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 16px;
    transition: border-color 0.3s;
    font-family: 'Montserrat', sans-serif;
}

.form-group input:focus {
    outline: none;
    border-color: #667eea;
}

.btn-primary {
    width: 100%;
    padding: 14px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
    font-family: 'Montserrat', sans-serif;
}

.btn-primary:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: 0 10px 20px rgba(102, 126, 234, 0.4);
}

.btn-primary:disabled {
    opacity: 0.6;
    cursor: not-allowed;
}

.error-message {
    color: #e74c3c;
    margin-bottom: 15px;
    padding: 10px;
    background: #fee;
    border-radius: 6px;
    font-size: 14px;
}

.login-link {
    text-align: center;
    margin-top: 20px;
    color: #666;
    font-size: 14px;
}

.login-link a {
    color: #667eea;
    text-decoration: none;
    font-weight: 600;
}

.login-link a:hover {
    text-decoration: underline;
}
</style>


