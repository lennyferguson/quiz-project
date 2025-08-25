<template>
  <div id="app">
    <header>
      <h1>Spring Boot + Vue.js + TypeScript</h1>
    </header>
    
    <main>
      <div class="hello-section">
        <h2>Hello World!</h2>
        <p>Welcome to your Spring Boot + Vue.js + TypeScript application</p>
      </div>
      
      <div class="api-section">
        <h3>API Response:</h3>
        <div v-if="loading" class="loading">Loading...</div>
        <div v-else-if="error" class="error">{{ error }}</div>
        <div v-else class="response">{{ apiResponse }}</div>
        <button @click="fetchData" :disabled="loading">Refresh Data</button>
      </div>
    </main>
  </div>
</template>

<script lang="ts">
import { defineComponent, ref, onMounted } from 'vue'
import axios from 'axios'

export default defineComponent({
  name: 'App',
  setup() {
    const apiResponse = ref<string>('')
    const loading = ref<boolean>(false)
    const error = ref<string>('')

    const fetchData = async () => {
      loading.value = true
      error.value = ''
      
      try {
        const response = await axios.get('/api/hello')
        apiResponse.value = response.data
      } catch (err) {
        error.value = 'Failed to fetch data from API'
        console.error('API Error:', err)
      } finally {
        loading.value = false
      }
    }

    onMounted(() => {
      fetchData()
    })

    return {
      apiResponse,
      loading,
      error,
      fetchData
    }
  }
})
</script>

<style>
#app {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  max-width: 800px;
  margin: 0 auto;
  padding: 20px;
  text-align: center;
}

header {
  margin-bottom: 40px;
}

header h1 {
  color: #2c3e50;
  font-size: 2.5em;
  margin-bottom: 10px;
}

.hello-section {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 40px;
  border-radius: 10px;
  margin-bottom: 30px;
}

.hello-section h2 {
  font-size: 2em;
  margin-bottom: 10px;
}

.api-section {
  background: #f8f9fa;
  padding: 30px;
  border-radius: 10px;
  border: 1px solid #e9ecef;
}

.api-section h3 {
  color: #495057;
  margin-bottom: 20px;
}

.response {
  background: white;
  padding: 15px;
  border-radius: 5px;
  border: 1px solid #dee2e6;
  margin-bottom: 20px;
  font-family: monospace;
  color: #495057;
}

.loading {
  color: #6c757d;
  font-style: italic;
  margin-bottom: 20px;
}

.error {
  color: #dc3545;
  margin-bottom: 20px;
}

button {
  background: #007bff;
  color: white;
  border: none;
  padding: 10px 20px;
  border-radius: 5px;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s;
}

button:hover:not(:disabled) {
  background: #0056b3;
}

button:disabled {
  background: #6c757d;
  cursor: not-allowed;
}
</style>
