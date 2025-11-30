<template>
    <div class="home">
        <Header />
        <Hero />
        <Products />
        <Footer />
    </div>
</template>

<script>
import Header from '../components/Header.vue';
import Hero from '../components/Hero.vue';
import Products from '../components/Products.vue';
import Footer from '../components/Footer.vue';

export default {
    name: 'Home',
    components: {
        Header,
        Hero,
        Products,
        Footer
    }
}
</script>


