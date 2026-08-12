<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import Swal from 'sweetalert2'
import { createPatientAppointment, getTodayAppointments } from '@/lib/medical-records'

const router = useRouter()
const search = ref('')
const patientsToday = ref([])
const isLoading = ref(true)
const loadError = ref('')
const showAddPatient = ref(false)
const isSaving = ref(false)
const newPatient = reactive({ fullName: '', patientNumber: '', gender: '', age: '', nationality: 'ខ្មែរ', time: '08:00', testType: 'Liver Function Test', status: 'កំពុងរង់ចាំ' })

const menuItems = [
  { name: 'អ្នកជំងឺ', icon: '👥', active: true, to: '/patients-today' },
  { name: 'ពិនិត្យថ្លើម', icon: '🩺', to: '/opd-form' },
  { name: 'លទ្ធផល', icon: '🧪' },
  { name: 'របាយការណ៍', icon: '📊' },
]

const loadPatients = async () => {
  isLoading.value = true
  loadError.value = ''
  try { patientsToday.value = await getTodayAppointments() }
  catch (error) { loadError.value = error.message || 'Unable to load patients.' }
  finally { isLoading.value = false }
}

onMounted(loadPatients)

const filteredPatients = computed(() => {
  const keyword = search.value.toLowerCase().trim()
  if (!keyword) return patientsToday.value
  return patientsToday.value.filter((patient) => [patient.patientNumber, patient.name, patient.gender, patient.test, patient.status].join(' ').toLowerCase().includes(keyword))
})
const waitingCount = computed(() => patientsToday.value.filter((patient) => patient.status === 'កំពុងរង់ចាំ').length)
const checkingCount = computed(() => patientsToday.value.filter((patient) => patient.status === 'កំពុងពិនិត្យ').length)
const completedCount = computed(() => patientsToday.value.filter((patient) => patient.status === 'រួចរាល់').length)

function openMenu(item) { if (item.to) router.push(item.to); else router.push('/dashboard') }
function openOpd(patient) { router.push({ name: 'OPDForm', query: { patientId: patient.patientId, number: patient.patientNumber, name: patient.name } }) }
async function addPatient() {
  if (!newPatient.fullName || !newPatient.patientNumber) return
  isSaving.value = true
  try {
    await createPatientAppointment(newPatient)
    showAddPatient.value = false
    Object.assign(newPatient, { fullName: '', patientNumber: '', gender: '', age: '', nationality: 'ខ្មែរ', time: '08:00', testType: 'Liver Function Test', status: 'កំពុងរង់ចាំ' })
    await loadPatients()
    await Swal.fire({ icon: 'success', title: 'Patient added', text: 'Today’s appointment was saved.' })
  } catch (error) { await Swal.fire({ icon: 'error', title: 'Could not add patient', text: error.message || 'Please try again.' }) }
  finally { isSaving.value = false }
}
</script>

<template>
  <div class="app">
    <aside class="sidebar">
      <button class="logo" @click="router.push('/dashboard')">
        <img class="brand-logo" src="@/components/logo/p.png" alt="LiverCare logo" />
        <div>
          <h2>LiverCare</h2>
          <span>Medical Center</span>
        </div>
      </button>

      <div class="menu-title">MAIN MENU</div>

      <nav>
        <button
          v-for="item in menuItems"
          :key="item.name"
          class="menu-item"
          :class="{ active: item.active }"
          @click="openMenu(item)"
        >
          <span class="menu-icon">{{ item.icon }}</span>
          <span>{{ item.name }}</span>
        </button>
      </nav>

      <div class="sidebar-bottom">
        <button class="menu-item">
          <span class="menu-icon">⚙️</span>
          <span>Settings</span>
        </button>

        <div class="doctor-card">
          <div class="doctor-avatar">DR</div>
          <div class="doctor-info">
            <strong>Dr. Sopheak</strong>
            <span>Liver Specialist</span>
          </div>
          <span class="more">•••</span>
        </div>
      </div>
    </aside>

    <main class="main">
      <header class="header">
        <div>
          <h1>អ្នកជំងឺថ្ងៃនេះ</h1>
          <p>បញ្ជីអ្នកជំងឺដែលមកពិនិត្យនៅថ្ងៃនេះ</p>
        </div>

        <div class="header-right">
          <div class="search-box">
            <span>⌕</span>
            <input v-model="search" placeholder="ស្វែងរកអ្នកជំងឺ..." />
          </div>

          <button class="back-btn" @click="router.push('/dashboard')">
            ត្រឡប់
          </button>
        </div>
      </header>

      <section class="content">
        <div class="page-title">
          <div>
            <span class="eyebrow">Today</span>
            <h2>អ្នកជំងឺសម្រាប់ថ្ងៃនេះ</h2>
            <p>តាមដានម៉ោងពិនិត្យ ប្រភេទតេស្ត និងស្ថានភាពរបស់អ្នកជំងឺ។</p>
          </div>
          <button class="primary-btn" @click="showAddPatient = true">+ បន្ថែមអ្នកជំងឺ</button>
        </div>

        <div class="stats">
          <div class="stat-card">
            <span>សរុប</span>
            <strong>{{ patientsToday.length }}</strong>
          </div>
          <div class="stat-card">
            <span>កំពុងរង់ចាំ</span>
            <strong>{{ waitingCount }}</strong>
          </div>
          <div class="stat-card">
            <span>កំពុងពិនិត្យ</span>
            <strong>{{ checkingCount }}</strong>
          </div>
          <div class="stat-card">
            <span>រួចរាល់</span>
            <strong>{{ completedCount }}</strong>
          </div>
        </div>

        <div class="card patient-card">
          <div class="card-header">
            <div>
              <h3>បញ្ជីអ្នកជំងឺថ្ងៃនេះ</h3>
              <p>{{ filteredPatients.length }} នាក់ត្រូវបានបង្ហាញ</p>
            </div>
          </div>

          <div class="table-wrapper">
            <table>
              <thead>
                <tr>
                  <th>Patient ID</th>
                  <th>ឈ្មោះ</th>
                  <th>ភេទ</th>
                  <th>អាយុ</th>
                  <th>ម៉ោង</th>
                  <th>ការពិនិត្យ</th>
                  <th>ស្ថានភាព</th>
                  <th>Action</th>
                </tr>
              </thead>

              <tbody>
                <tr v-if="isLoading"><td colspan="8" class="empty-state">Loading today’s patients…</td></tr>
                <tr v-else-if="loadError"><td colspan="8" class="empty-state">{{ loadError }} <button class="retry-btn" @click="loadPatients">Retry</button></td></tr>
                <tr v-else-if="!filteredPatients.length"><td colspan="8" class="empty-state">No patients are scheduled today.</td></tr>
                <tr v-for="patient in filteredPatients" :key="patient.id">
                  <td>
                    <strong>{{ patient.patientNumber }}</strong>
                  </td>
                  <td>
                    <div class="patient-name">
                      <div class="patient-avatar">{{ patient.name.charAt(0) }}</div>
                      {{ patient.name }}
                    </div>
                  </td>
                  <td>{{ patient.gender }}</td>
                  <td>{{ patient.age }}</td>
                  <td>{{ patient.time }}</td>
                  <td>{{ patient.test }}</td>
                  <td>
                    <span class="status" :class="patient.status">
                      <span></span>
                      {{ patient.status }}
                    </span>
                  </td>
                  <td>
                    <button class="action-btn" title="Open OPD form" @click="openOpd(patient)">🩺</button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </section>
    </main>

    <div v-if="showAddPatient" class="modal-backdrop" @click.self="showAddPatient = false">
      <form class="patient-modal" @submit.prevent="addPatient">
        <div class="modal-header"><h3>បន្ថែមអ្នកជំងឺ</h3><button type="button" @click="showAddPatient = false">×</button></div>
        <label>ឈ្មោះ<input v-model.trim="newPatient.fullName" required /></label>
        <label>Patient ID<input v-model.trim="newPatient.patientNumber" required placeholder="P-022" /></label>
        <div class="modal-grid"><label>ភេទ<input v-model="newPatient.gender" /></label><label>អាយុ<input v-model.number="newPatient.age" type="number" min="0" max="150" /></label></div>
        <div class="modal-grid"><label>ម៉ោង<input v-model="newPatient.time" type="time" required /></label><label>ការពិនិត្យ<input v-model="newPatient.testType" /></label></div>
        <label>ស្ថានភាព<select v-model="newPatient.status"><option>កំពុងរង់ចាំ</option><option>កំពុងពិនិត្យ</option><option>បន្ទាន់</option><option>រួចរាល់</option></select></label>
        <div class="modal-actions"><button type="button" class="cancel-btn" @click="showAddPatient = false">បោះបង់</button><button class="primary-btn" :disabled="isSaving">{{ isSaving ? 'Saving…' : 'រក្សាទុក' }}</button></div>
      </form>
    </div>
  </div>
</template>

<style scoped>
* {
  box-sizing: border-box;
}

.app {
  min-height: 100vh;
  display: flex;
  background: #f5f7fb;
  color: #172033;
  font-family: Inter, 'Kantumruy Pro', sans-serif;
  font-size: 18px;
}

.sidebar {
  width: 255px;
  min-height: 100vh;
  background: #ffffff;
  border-right: 1px solid #e8ebf2;
  padding: 25px 16px;
  display: flex;
  flex-direction: column;
  position: fixed;
  left: 0;
  top: 0;
  bottom: 0;
  z-index: 10;
}

.logo {
  border: 0;
  background: transparent;
  width: 100%;
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 5px 10px 35px;
  cursor: pointer;
  text-align: left;
}

.brand-logo {
  width: 42px;
  height: 42px;
  border-radius: 12px;
  object-fit: cover;
  box-shadow: 0 8px 20px rgba(37, 99, 235, 0.18);
}

.logo h2 {
  margin: 0;
  font-size: 18px;
}

.logo span {
  font-size: 11px;
  color: #8b93a7;
}

.menu-title {
  color: #a0a7b7;
  font-size: 20px;
  font-weight: 700;
  letter-spacing: 1.5px;
  padding: 0 12px 12px;
}

nav {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.menu-item {
  border: none;
  background: transparent;
  width: 100%;
  padding: 12px 13px;
  border-radius: 11px;
  display: flex;
  align-items: center;
  gap: 13px;
  color: #687083;
  font-size: 20px;
  cursor: pointer;
  transition: .25s ease;
  text-align: left;
}

.menu-item:hover {
  background: #f1f5ff;
  color: #2563eb;
  transform: translateX(3px);
}

.menu-item.active {
  background: linear-gradient(135deg, #2563eb, #3b82f6);
  color: white;
  box-shadow: 0 8px 20px #2563eb30;
}

.menu-icon {
  width: 24px;
  text-align: center;
  font-size: 17px;
}

.sidebar-bottom {
  margin-top: auto;
}

.doctor-card {
  margin-top: 15px;
  padding: 12px;
  background: #f7f9fc;
  border-radius: 14px;
  display: flex;
  align-items: center;
  gap: 9px;
}

.doctor-avatar {
  width: 38px;
  height: 38px;
  border-radius: 50%;
  background: linear-gradient(135deg, #2563eb, #06b6d4);
  color: white;
  display: grid;
  place-items: center;
  font-size: 20px;
  font-weight: 700;
}

.doctor-info {
  display: flex;
  flex: 1;
  flex-direction: column;
}

.doctor-info strong {
  font-size: 11px;
}

.doctor-info span {
  font-size: 9px;
  color: #8b93a7;
}

.more {
  color: #9ba3b4;
}

.main {
  margin-left: 255px;
  width: calc(100% - 255px);
}

.header {
  min-height: 78px;
  background: rgba(255, 255, 255, .85);
  backdrop-filter: blur(15px);
  border-bottom: 1px solid #e8ebf2;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  padding: 14px 35px;
  position: sticky;
  top: 0;
  z-index: 5;
}

.header h1 {
  margin: 0;
  font-size: 24px;
}

.header p {
  margin: 4px 0 0;
  color: #929aaa;
  font-size: 16px;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.search-box {
  width: 260px;
  min-height: 40px;
  background: #f6f8fb;
  border: 1px solid #edf0f5;
  border-radius: 10px;
  display: flex;
  align-items: center;
  padding: 0 12px;
  gap: 8px;
}

.search-box span {
  font-size: 22px;
  color: #9aa2b2;
}

.search-box input {
  border: none;
  outline: none;
  background: transparent;
  width: 100%;
  font-size: 16px;
}

.back-btn,
.primary-btn {
  border: none;
  border-radius: 9px;
  font-weight: 700;
  cursor: pointer;
}

.back-btn {
  background: #eff6ff;
  color: #2563eb;
  padding: 10px 14px;
}

.content {
  padding: 28px 35px 50px;
}

.page-title {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  gap: 18px;
}

.eyebrow {
  color: #2563eb;
  font-size: 13px;
  font-weight: 700;
  text-transform: uppercase;
}

.page-title h2 {
  margin: 6px 0 4px;
  font-size: 34px;
}

.page-title p {
  margin: 0;
  color: #7b8498;
  font-size: 17px;
}

.primary-btn {
  background: #2563eb;
  color: white;
  padding: 12px 18px;
  box-shadow: 0 8px 20px #2563eb30;
}

.stats {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 17px;
  margin-top: 24px;
}

.stat-card,
.card {
  background: white;
  border: 1px solid #edf0f5;
  border-radius: 17px;
  animation: slideUp .6s ease;
}

.stat-card {
  padding: 18px;
}

.stat-card span {
  color: #8b93a7;
  font-size: 16px;
}

.stat-card strong {
  display: block;
  margin-top: 8px;
  font-size: 30px;
}

.patient-card {
  margin-top: 18px;
  padding: 20px;
}

.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.card-header h3 {
  margin: 0;
  font-size: 22px;
}

.card-header p {
  margin: 4px 0 0;
  color: #9aa2b2;
  font-size: 16px;
}

.table-wrapper {
  overflow-x: auto;
  margin-top: 18px;
}

table {
  width: 100%;
  border-collapse: collapse;
}

th {
  color: #9aa2b2;
  font-size: 16px;
  font-weight: 600;
  text-align: left;
  padding: 12px;
  background: #fafbfc;
}

td {
  padding: 13px 12px;
  border-bottom: 1px solid #f0f2f6;
  font-size: 16px;
}

.patient-name {
  display: flex;
  align-items: center;
  gap: 9px;
  font-weight: 600;
}

.patient-avatar {
  width: 30px;
  height: 30px;
  border-radius: 9px;
  background: #e0ecff;
  color: #2563eb;
  display: grid;
  place-items: center;
  font-weight: 700;
}

.status {
  padding: 5px 8px;
  border-radius: 20px;
  font-size: 15px;
  display: inline-flex;
  align-items: center;
  gap: 5px;
  white-space: nowrap;
}

.status span {
  width: 6px;
  height: 6px;
  border-radius: 50%;
}

.status.កំពុងរង់ចាំ {
  background: #fffbeb;
  color: #d97706;
}

.status.កំពុងរង់ចាំ span {
  background: #f59e0b;
}

.status.កំពុងពិនិត្យ {
  background: #eff6ff;
  color: #2563eb;
}

.status.កំពុងពិនិត្យ span {
  background: #3b82f6;
}

.status.បន្ទាន់ {
  background: #fef2f2;
  color: #dc2626;
}

.status.បន្ទាន់ span {
  background: #ef4444;
}

.status.រួចរាល់ {
  background: #ecfdf5;
  color: #16a34a;
}

.status.រួចរាល់ span {
  background: #22c55e;
}

.action-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  color: #8b93a7;
  font-size: 18px;
}

@keyframes slideUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }

  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@media (max-width: 1100px) {
  .stats {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 800px) {
  .sidebar {
    width: 70px;
    padding: 20px 8px;
  }

  .logo > div:last-child,
  .menu-title,
  .menu-item span:last-child,
  .doctor-info,
  .more {
    display: none;
  }

  .logo {
    justify-content: center;
    padding-bottom: 30px;
  }

  .menu-item {
    justify-content: center;
  }

  .main {
    margin-left: 70px;
    width: calc(100% - 70px);
  }

  .header,
  .page-title {
    align-items: flex-start;
    flex-direction: column;
  }

  .content,
  .header {
    padding: 20px;
  }

  .header-right,
  .search-box {
    width: 100%;
  }
}

.empty-state { text-align: center; padding: 28px; color: #64748b; }
.retry-btn { border: 0; background: none; color: #2563eb; cursor: pointer; font-weight: 700; }
.modal-backdrop { position: fixed; inset: 0; z-index: 10; display: grid; place-items: center; padding: 20px; background: rgba(15, 23, 42, .45); }
.patient-modal { width: min(100%, 460px); display: grid; gap: 14px; padding: 24px; border-radius: 16px; background: white; box-shadow: 0 24px 70px rgba(15, 23, 42, .25); }
.modal-header { display: flex; align-items: center; justify-content: space-between; }.modal-header h3 { margin: 0; }.modal-header button { border: 0; background: none; font-size: 28px; cursor: pointer; color: #64748b; }
.patient-modal label { display: grid; gap: 6px; color: #475569; font-size: 14px; font-weight: 600; }.patient-modal input, .patient-modal select { width: 100%; border: 1px solid #cbd5e1; border-radius: 8px; padding: 10px; font: inherit; }
.modal-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }.modal-actions { display: flex; justify-content: flex-end; gap: 10px; margin-top: 4px; }.cancel-btn { border: 0; background: #e2e8f0; color: #334155; border-radius: 8px; padding: 10px 16px; cursor: pointer; }

@media (max-width: 600px) {
  .stats {
    grid-template-columns: 1fr;
  }

  .page-title h2 {
    font-size: 25px;
  }
}
</style>
