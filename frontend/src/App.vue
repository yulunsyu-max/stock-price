<template>
  <div class="container">
    <h1>Stock Price Checker</h1>
    <div class="search-box">
      <input 
        v-model="symbol" 
        placeholder="Enter Stock Symbol (e.g. AAPL)" 
        @keyup.enter="fetchPrice"
      />
      <button @click="fetchPrice" :disabled="loading">
        {{ loading ? 'Searching...' : 'Search' }}
      </button>
    </div>

    <div v-if="stockData" class="result">
      <p><strong>Symbol:</strong> {{ stockData.symbol }}</p>
      <p><strong>Price:</strong> {{ stockData.price }} {{ stockData.currency }}</p>
      <p><small>Last updated: {{ new Date(stockData.timestamp).toLocaleString() }}</small></p>
    </div>

    <div v-if="error" class="error">
      {{ error }}
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue';
import axios from 'axios';

const symbol = ref('');
const stockData = ref<any>(null);
const loading = ref(false);
const error = ref('');

const fetchPrice = async () => {
  if (!symbol.value) return;
  
  loading.value = true;
  error.value = '';
  stockData.value = null;

  try {
    const response = await axios.get(`http://localhost:8080/api/stock/${symbol.value}`);
    stockData.value = response.data;
  } catch (err) {
    error.value = 'Failed to fetch stock price. Make sure backend is running.';
    console.error(err);
  } finally {
    loading.value = false;
  }
};
</script>

<style scoped>
.container {
  max-width: 600px;
  margin: 50px auto;
  text-align: center;
  font-family: Arial, sans-serif;
}
.search-box {
  margin-bottom: 20px;
}
input {
  padding: 10px;
  width: 250px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 10px 20px;
  margin-left: 10px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
button:disabled {
  background-color: #a8dadc;
}
.result {
  margin-top: 20px;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 8px;
  background-color: #f9f9f9;
}
.error {
  color: red;
  margin-top: 20px;
}
</style>
