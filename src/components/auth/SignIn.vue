<template>
  <div class="modern-login-page">
    <div class="login-card-container animate-fade-in">
      <div class="login-card">
        
        <!-- Header Branding -->
        <div class="card-header-custom text-center">
          <RouterLink to="/" class="brand-title">
            <b>Admin</b> LTE
          </RouterLink>
          <p class="brand-subtitle">Sign in to manage your inventory & orders</p>
        </div>

        <div class="card-body-custom">
          <form @submit="handleSubmit">
            
            <!-- Email Field -->
            <div class="input-group-modern mb-3">
              <span class="input-icon"><i class="fas fa-envelope"></i></span>
              <input 
                v-model="email" 
                type="email" 
                class="form-control-modern" 
                placeholder="Email Address" 
                required 
              />
            </div>

            <!-- Password Field -->
            <div class="input-group-modern mb-4">
              <span class="input-icon"><i class="fas fa-lock"></i></span>
              <input 
                v-model="password" 
                type="password" 
                class="form-control-modern" 
                placeholder="Password" 
                autocomplete="current-password"
                required 
              />
            </div>

            <!-- Submit Button -->
            <button type="submit" class="btn-modern-submit" :disabled="isLoading">
              <span v-if="isLoading" class="spinner"></span>
              <span v-else>Sign In</span>
            </button>
            

          </form>

          <!-- Register Navigation Link -->
          <div class="register-redirect text-center">
            <RouterLink :to="{ name: 'SignUp' }">
              Don't have an account? <span>Register membership</span>
            </RouterLink>
          </div>
        </div>

      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import swal from 'sweetalert2';


const router = useRouter();
const email = ref('');
const password = ref('');
const isLoading = ref(false);

const handleSubmit = (event) => {
    event.preventDefault();
    isLoading.value = true;

    // Simulate smooth loading feedback
    setTimeout(() => {
        const users = JSON.parse(localStorage.getItem('registeredUsers') || '[]');
        const user = users.find((item) => item.email === email.value && item.password === password.value);
  
        if (!user) {
            swal.fire({
                icon: "error",
                title: "Incorrect email or password",
                text: "Please check yours password or email and try again.",
                width: "400px",
                padding: "1.5em",
                background: "#f8fafc",
                confirmButtonColor: "#0ea5e9",
                boxsahadow: "0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05)",
                customClass: {
                    title: "text-lg font-semibold text-gray-800",
                    content: "text-gray-600",
                    confirmButton: "px-4 py-2 rounded-md text-white bg-blue-500 hover:bg-blue-600 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:ring-opacity-75"
                }
            }); 
            isLoading.value = false;
            return;
        }

        router.push({ name: 'Dashboard' });
    }, 500);
};
</script>

<style scoped>
/* Page Layout & Soft Gradient Background */
.modern-login-page {
  background: linear-gradient(135deg, #f1f5f9 0%, #cbd5e1 100%);
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

/* Entrance Animation */
@keyframes slideUpFade {
  from {
    opacity: 0;
    transform: translateY(25px) scale(0.98);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}

.animate-fade-in {
  animation: slideUpFade 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards;
}

/* Card Container Styling */
.login-card-container {
  width: 100%;
  max-width: 420px;
}

.login-card {
  background: #ffffff;
  border-radius: 16px;
  box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.08), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.8);
}

/* Header */
.card-header-custom {
  padding: 35px 30px 15px 30px;
}

.brand-title {
  font-size: 1.5rem;
  color: #1e293b;
  text-decoration: none;
}

.brand-title b {
  color: #0ea5e9;
}

.brand-subtitle {
  font-size: 0.85rem;
  color: #64748b;
  margin-top: 8px;
  margin-bottom: 0;
}

/* Body */
.card-body-custom {
  padding: 20px 30px 35px 30px;
}

/* Modern Input Groups with Hover & Focus Effects */
.input-group-modern {
  position: relative;
  display: flex;
  align-items: center;
}

.input-icon {
  position: absolute;
  left: 15px;
  color: #94a3b8;
  transition: color 0.3s ease;
}

.form-control-modern {
  width: 100%;
  padding: 12px 15px 12px 45px;
  background-color: #f8fafc;
  border: 1.5px solid #e2e8f0;
  border-radius: 10px;
  font-size: 0.95rem;
  color: #1e293b;
  outline: none;
  transition: all 0.3s ease;
}

.form-control-modern:hover {
  border-color: #cbd5e1;
  background-color: #ffffff;
}

.form-control-modern:focus {
  border-color: #0ea5e9;
  background-color: #ffffff;
  box-shadow: 0 0 0 4px rgba(14, 165, 233, 0.12);
}

.input-group-modern:focus-within .input-icon {
  color: #0ea5e9;
}

/* Modern Submit Button with Hover Lift & Active State */
.btn-modern-submit {
  width: 100%;
  padding: 12px;
  background: linear-gradient(135deg, #0ea5e9 0%, #0284c7 100%);
  color: #ffffff;
  border: none;
  border-radius: 10px;
  font-weight: 600;
  font-size: 1rem;
  cursor: pointer;
  box-shadow: 0 4px 6px -1px rgba(14, 165, 233, 0.25);
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
}

.btn-modern-submit:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 12px -2px rgba(14, 165, 233, 0.35);
}

.btn-modern-submit:active {
  transform: translateY(0);
}

/* Register Link Link */
.register-redirect {
  margin-top: 25px;
}

.register-redirect a {
  color: #64748b;
  font-size: 0.9rem;
  text-decoration: none;
  transition: color 0.2s ease;
}

.register-redirect a span {
  color: #0ea5e9;
  font-weight: 600;
}

.register-redirect a:hover {
  color: #1e293b;
}

.register-redirect a:hover span {
  text-decoration: underline;
}

/* Loading Spinner */
.spinner {
  width: 20px;
  height: 20px;
  border: 3px solid rgba(255, 255, 255, 0.3);
  border-top-color: #ffffff;
  border-radius: 50%;
  animation: spin 0.8s linear infinite;
}


@keyframes spin {
  to { transform: rotate(360deg); }
}
</style>