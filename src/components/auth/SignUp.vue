<template>
  <div class="modern-register-page">
    <div class="register-card-container animate-fade-in">
      <div class="register-card">
        <div class="brand-logo-container">
          <img src="@/components/logo/p.png" alt="LiverCare logo" class="brand-logo" />
        </div>

        <!-- Header Branding -->
        <div class="card-header-custom text-center">
          <RouterLink to="/" class="brand-title">
            <b>Admin</b> LTE
          </RouterLink>
          <p class="brand-subtitle">Create a new membership account</p>
        </div>

        <div class="card-body-custom">
          <form @submit="handleSubmit">
            
            <!-- Name Field -->
            <div class="input-group-modern mb-3">
              <span class="input-icon"><i class="fas fa-user"></i></span>
              <input 
                v-model="name" 
                type="text" 
                class="form-control-modern" 
                placeholder="Full Name" 
                required 
              />
            </div>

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
            <div class="input-group-modern mb-3">
              <span class="input-icon"><i class="fas fa-lock"></i></span>
              <input 
                v-model="password" 
                type="password" 
                class="form-control-modern" 
                placeholder="Password" 
                autocomplete="new-password"
                required 
              />
            </div>

            <!-- Confirm Password Field -->
            <div class="input-group-modern mb-4">
              <span class="input-icon"><i class="fas fa-lock"></i></span>
              <input 
                v-model="confirmPassword" 
                type="password" 
                class="form-control-modern" 
                placeholder="Confirm Password" 
                autocomplete="new-password"
                required 
              />
            </div>

            <!-- Submit Button -->
            <button type="submit" class="btn-modern-submit" :disabled="isLoading">
              <span v-if="isLoading" class="spinner"></span>
              <span v-else>Register Membership</span>
            </button>

          </form>

          <!-- Sign In Redirect Link -->
          <div class="login-redirect text-center">
            <RouterLink :to="{ name: 'SignIn' }">
              Already have an account? <span>Sign In</span>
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
import { supabase } from '@/lib/supabase';

const router = useRouter();
const name = ref('');
const email = ref('');
const password = ref('');
const confirmPassword = ref('');
const isLoading = ref(false);

const handleSubmit = async (event) => {
  event.preventDefault();

  if (password.value !== confirmPassword.value) {
    swal.fire({ icon: 'warning', title: 'Password mismatch', text: 'Passwords do not match. Please check again.' });
    return;
  }

  isLoading.value = true;

  try {
    const appUrl = import.meta.env.VITE_APP_URL || window.location.origin;

    const { data, error } = await supabase.auth.signUp({
      email: email.value,
      password: password.value,
      options: {
        emailRedirectTo: `${appUrl}/`,
        data: {
          full_name: name.value,
        },
      },
    });

    console.log('Supabase signUp response', { data, error });
    isLoading.value = false;

    if (error) {
      swal.fire({ icon: 'error', title: 'Registration failed', text: error.message || JSON.stringify(error) });
      return;
    }

    if (data?.user) {
      const { error: profileError } = await supabase.from('profiles').upsert({
        id: data.user.id,
        email: data.user.email,
        full_name: name.value,
      }, { onConflict: 'id' });

      if (profileError) {
        console.error('Profile insert failed', profileError);
      }
    }

    swal.fire({
      icon: 'success',
      title: 'Registration successful',
      text: 'Please check your email for a confirmation link before signing in.',
      confirmButtonColor: '#0ea5e9',
    });

    router.push({ name: 'SignIn' });
  } catch (err) {
    isLoading.value = false;
    console.error('Unexpected sign-up error', err);
    swal.fire({ icon: 'error', title: 'Unexpected error', text: err?.message || String(err) });
  }
};
</script>

<style scoped>
/* Page Layout & Soft Gradient Background */
.modern-register-page {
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
.register-card-container {
  width: 100%;
  max-width: 420px;
}

.register-card {
  background: #ffffff;
  border-radius: 16px;
  box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.08), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.8);
}

/* Header */
.card-header-custom {
  padding: 18px 30px 12px 30px;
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

/* Login Link Redirect */
.login-redirect {
  margin-top: 25px;
}

.login-redirect a {
  color: #64748b;
  font-size: 0.9rem;
  text-decoration: none;
  transition: color 0.2s ease;
}

.login-redirect a span {
  color: #0ea5e9;
  font-weight: 600;
}

.login-redirect a:hover {
  color: #1e293b;
}

.login-redirect a:hover span {
  text-decoration: underline;
}

.brand-logo-container {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 100%;
  margin-top: 20px;
  margin-bottom: 12px;
}

.brand-logo {
  width: 82px;
  height: 82px;
  object-fit: contain;
  border-radius: 20px;
  background: linear-gradient(135deg, rgba(14, 165, 233, 0.08), rgba(2, 132, 199, 0.12));
  padding: 10px;
  box-shadow: 0 10px 24px rgba(14, 165, 233, 0.12);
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