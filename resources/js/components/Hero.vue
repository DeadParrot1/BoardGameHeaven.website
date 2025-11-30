<template>
    <section class="hero">
        <div class="hero-content">
            <div class="hero-text">
                <h2>Добро пожаловать в мир настольных игр</h2>
                <p>Откройте для себя увлекательный мир настольных игр и миниатюр</p>
                <button class="btn-cta">Смотреть каталог</button>
            </div>
            <div class="hero-image">
                <img src="/Images/slider.png" alt="Board Games" />
            </div>
        </div>
        <div class="features">
            <div class="feature">
                <img src="/Icons/truck.svg" alt="Shipping" />
                <span>Бесплатная доставка</span>
            </div>
            <div class="feature">
                <img src="/Icons/Free Shipping & Returns.svg" alt="Returns" />
                <span>Возврат товара</span>
            </div>
            <div class="feature">
                <img src="/Icons/card2.svg" alt="Payment" />
                <span>Безопасная оплата</span>
            </div>
        </div>
    </section>
</template>

<script>
export default {
    name: 'Hero'
}
</script>

<style scoped>
.hero {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: 80px 20px 40px;
}

.hero-content {
    max-width: 1200px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 40px;
    align-items: center;
    margin-bottom: 60px;
}

.hero-text h2 {
    font-family: 'Montserrat', sans-serif;
    font-weight: 700;
    font-size: 48px;
    margin-bottom: 20px;
    line-height: 1.2;
}

.hero-text p {
    font-size: 20px;
    margin-bottom: 30px;
    opacity: 0.9;
}

.btn-cta {
    padding: 16px 40px;
    background: white;
    color: #667eea;
    border: none;
    border-radius: 8px;
    font-size: 18px;
    font-weight: 600;
    cursor: pointer;
    transition: transform 0.2s, box-shadow 0.2s;
    font-family: 'Montserrat', sans-serif;
}

.btn-cta:hover {
    transform: translateY(-2px);
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
}

.hero-image img {
    width: 100%;
    height: auto;
    border-radius: 16px;
}

.features {
    max-width: 1200px;
    margin: 0 auto;
    display: flex;
    justify-content: space-around;
    gap: 40px;
    flex-wrap: wrap;
}

.feature {
    display: flex;
    align-items: center;
    gap: 15px;
    font-size: 18px;
    font-weight: 500;
}

.feature img {
    width: 40px;
    height: 40px;
}

@media (max-width: 768px) {
    .hero-content {
        grid-template-columns: 1fr;
        text-align: center;
    }

    .hero-text h2 {
        font-size: 32px;
    }
}
</style>


