<template>
    <section class="products-section">
        <div class="container">
            <h2 class="section-title">Наши товары</h2>
            <div v-if="loading" class="loading">Загрузка...</div>
            <div v-else class="products-grid">
                <div
                    v-for="product in products"
                    :key="product.id"
                    class="product-card"
                >
                    <div class="product-image">
                        <img :src="product.image" :alt="product.name" />
                    </div>
                    <div class="product-info">
                        <h3>{{ product.name }}</h3>
                        <p class="product-category">{{ product.category }}</p>
                        <p class="product-price">{{ formatPrice(product.price) }} ₽</p>
                        <button class="btn-add-cart">В корзину</button>
                    </div>
                </div>
            </div>
        </div>
    </section>
</template>

<script>
import { ref, onMounted } from 'vue';
import axios from 'axios';

export default {
    name: 'Products',
    setup() {
        const products = ref([]);
        const loading = ref(true);

        const fetchProducts = async () => {
            try {
                const response = await axios.get('/api/products');
                products.value = response.data;
            } catch (error) {
                console.error('Error fetching products:', error);
            } finally {
                loading.value = false;
            }
        };

        const formatPrice = (price) => {
            return new Intl.NumberFormat('ru-RU').format(price);
        };

        onMounted(() => {
            fetchProducts();
        });

        return {
            products,
            loading,
            formatPrice
        };
    }
}
</script>

<style scoped>
.products-section {
    padding: 80px 20px;
    background: #f9f9f9;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
}

.section-title {
    font-family: 'Montserrat', sans-serif;
    font-weight: 700;
    font-size: 36px;
    text-align: center;
    margin-bottom: 50px;
    color: #333;
}

.loading {
    text-align: center;
    padding: 40px;
    font-size: 18px;
    color: #666;
}

.products-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 30px;
}

.product-card {
    background: white;
    border-radius: 16px;
    overflow: hidden;
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s, box-shadow 0.3s;
}

.product-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.15);
}

.product-image {
    width: 100%;
    height: 250px;
    overflow: hidden;
    background: #f0f0f0;
}

.product-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.product-info {
    padding: 20px;
}

.product-info h3 {
    font-family: 'Montserrat', sans-serif;
    font-weight: 600;
    font-size: 20px;
    margin-bottom: 8px;
    color: #333;
}

.product-category {
    color: #666;
    font-size: 14px;
    margin-bottom: 12px;
}

.product-price {
    font-family: 'Montserrat', sans-serif;
    font-weight: 700;
    font-size: 24px;
    color: #667eea;
    margin-bottom: 15px;
}

.btn-add-cart {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: transform 0.2s;
    font-family: 'Montserrat', sans-serif;
}

.btn-add-cart:hover {
    transform: translateY(-2px);
}
</style>


