<script setup>
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'

const activeMenu = ref('អ្នកជំងឺ')
const search = ref('')
const router = useRouter()

const menuItems = [
  { name: 'អ្នកជំងឺ', icon: '👥', to: '/patients-today' },
  { name: 'ពិនិត្យថ្លើម', icon: '🩺', to: '/opd-form' },
  { name: 'លទ្ធផល', icon: '🧪' },
  { name: 'របាយការណ៍', icon: '📊' },
]

const patients = ref([
  {
    id: 'P-001',
    name: 'សុខ ដារ៉ា',
    gender: 'ប្រុស',
    age: 35,
    test: 'Liver Function Test',
    status: 'Normal',
  },
  {
    id: 'P-002',
    name: 'ចាន់ ស្រីពៅ',
    gender: 'ស្រី',
    age: 42,
    test: 'ALT / AST',
    status: 'Warning',
  },
  {
    id: 'P-003',
    name: 'ហេង វិសាល',
    gender: 'ប្រុស',
    age: 51,
    test: 'Ultrasound',
    status: 'Critical',
  },
  {
    id: 'P-004',
    name: 'ស្រីមុំ',
    gender: 'ស្រី',
    age: 29,
    test: 'Liver Function Test',
    status: 'Normal',
  },
])

const filteredPatients = computed(() => {
  return patients.value.filter((patient) =>
    patient.name.toLowerCase().includes(search.value.toLowerCase()) ||
    patient.id.toLowerCase().includes(search.value.toLowerCase())
  )
})

function selectMenu(menu) {
  activeMenu.value = menu.name

  if (menu.to) {
    router.push(menu.to)
  }
}
</script>

<template>
  <div class="app">

    <!-- Sidebar -->
    <aside class="sidebar">

      <div class="logo">
        <div class="logo-icon">✚</div>
        
        <div>
          <h2>LiverCare</h2>
          <span>Medical Center</span>
        </div>
      </div>

      <div class="menu-title">
        MAIN MENU
      </div>

      <nav>
        <button
          v-for="item in menuItems"
          :key="item.name"
          class="menu-item"
          :class="{ active: activeMenu === item.name }"
          @click="selectMenu(item)"
          
        >
          <span class="menu-icon">{{ item.icon }}</span>
          <span>{{ item.name }}</span>
        </button>
      </nav>

      <div class="sidebar-bottom">

        <button class="menu-item">
          <span class="menu-icon">⚙️</span>
          Settings
        </button>

        <div class="doctor-card">
          <div class="doctor-avatar">
            DR
          </div>

          <div class="doctor-info">
            <strong>Dr. Sopheak</strong>
            <span>Liver Specialist</span>
          </div>

          <span class="more">•••</span>
        </div>

      </div>
    </aside>


    <!-- Main -->
    <main class="main">

      <!-- Header -->
      <header class="header">

        <div>
        </div>

        <div class="header-right">

          <div class="search-box">
            <span>⌕</span>
            <input
              v-model="search"
              placeholder="ស្វែងរកអ្នកជំងឺ..."
            />
          </div>

          <button class="notification">
            🔔
            <span></span>
          </button>

          <div class="profile">
            <div class="profile-avatar">
              DS
            </div>

            <div>
              <strong>Dr. Sopheak</strong>
              <small>Doctor</small>
            </div>

            <span>⌄</span>
          </div>

        </div>

      </header>


      <!-- Content -->
      <section class="content">

        <!-- Welcome -->
        <div class="welcome">

          <div>
            <h2>សួស្តី លោកវេជ្ជបណ្ឌិត 👋</h2>

            <p>
              សូមស្វាគមន៍មកកាន់មន្ទីរពេទ្យខេត្តកំពង់ឆ្នាំង
            </p>

            <button class="primary-btn">
              + បន្ថែមអ្នកជំងឺ
            </button>
          </div>

          <div class="liver-animation">
            <div class="pulse-circle"></div>
            🫀
          </div>

        </div>


        <!-- Statistics -->
        <div class="stats">

          <div class="stat-card blue">

            <div class="stat-top">
              <div class="stat-icon">
                👥
              </div>

              <span class="growth">+12.5%</span>
            </div>

            <h3>1,284</h3>

            <p>អ្នកជំងឺសរុប</p>

            <div class="progress">
              <div style="width: 78%"></div>
            </div>

          </div>


          <div class="stat-card green">

            <div class="stat-top">
              <div class="stat-icon">
                🩺
              </div>

              <span class="growth">+8.2%</span>
            </div>

            <h3>248</h3>

            <p>ពិនិត្យថ្ងៃនេះ</p>

            <div class="progress">
              <div style="width: 62%"></div>
            </div>

          </div>


          <div class="stat-card orange">

            <div class="stat-top">
              <div class="stat-icon">
                ⚠️
              </div>

              <span class="danger">+4.3%</span>
            </div>

            <h3>37</h3>

            <p>ត្រូវការតាមដាន</p>

            <div class="progress">
              <div style="width: 42%"></div>
            </div>

          </div>


          <div class="stat-card purple">

            <div class="stat-top">
              <div class="stat-icon">
                🧪
              </div>

              <span class="growth">+15.8%</span>
            </div>

            <h3>186</h3>

            <p>លទ្ធផលរួចរាល់</p>

            <div class="progress">
              <div style="width: 86%"></div>
            </div>

          </div>

        </div>


        <!-- Patients -->
        <div class="card patient-card">

          <div class="card-header">

            <div>
              <h3>អ្នកជំងឺថ្មីៗ</h3>
              <p>បញ្ជីអ្នកជំងឺដែលមកពិនិត្យថ្មីៗ</p>
            </div>

            <button class="view-btn">
              មើលទាំងអស់ →
            </button>

          </div>


          <div class="table-wrapper">

            <table>

              <thead>

                <tr>
                  <th>Patient ID</th>
                  <th>ឈ្មោះ</th>
                  <th>ភេទ</th>
                  <th>អាយុ</th>
                  <th>ការពិនិត្យ</th>
                  <th>ស្ថានភាព</th>
                  <th>Action</th>
                </tr>

              </thead>

              <tbody>

                <tr
                  v-for="patient in filteredPatients"
                  :key="patient.id"
                >

                  <td>
                    <strong>{{ patient.id }}</strong>
                  </td>

                  <td>
                    <div class="patient-name">
                      <div class="patient-avatar">
                        {{ patient.name.charAt(0) }}
                      </div>

                      {{ patient.name }}
                    </div>
                  </td>

                  <td>{{ patient.gender }}</td>

                  <td>{{ patient.age }}</td>

                  <td>{{ patient.test }}</td>

                  <td>
                    <span
                      class="status"
                      :class="patient.status.toLowerCase()"
                    >
                      <span></span>
                      {{ patient.status }}
                    </span>
                  </td>

                  <td>
                    <button class="action-btn">
                      ⋮
                    </button>
                  </td>

                </tr>

              </tbody>

            </table>

          </div>

        </div>

      </section>

    </main>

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
  font-family:
    Inter,
    'Kantumruy Pro', sans-serif;
  font-size: 18px;  
}


/* SIDEBAR */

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
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 5px 10px 35px;
}

.logo-icon {
  width: 42px;
  height: 42px;
  border-radius: 13px;
  background: linear-gradient(135deg, #2563eb, #06b6d4);
  color: white;
  display: grid;
  place-items: center;
  font-size: 22px;
  box-shadow: 0 8px 20px #2563eb30;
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
  background: linear-gradient(
    135deg,
    #2563eb,
    #3b82f6
  );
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

.doctor-avatar,
.profile-avatar {
  width: 38px;
  height: 38px;
  border-radius: 50%;
  background: linear-gradient(
    135deg,
    #2563eb,
    #06b6d4
  );
  color: white;
  display: grid;
  place-items: center;
  font-size: 20px;
  font-weight: 700;
}

.doctor-info {
  display: flex;
  flex-direction: column;
  flex: 1;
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


/* MAIN */

.main {
  margin-left: 255px;
  width: calc(100% - 255px);
}

.header {
  height: 78px;
  background: rgba(255,255,255,.85);
  backdrop-filter: blur(15px);
  border-bottom: 1px solid #e8ebf2;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 35px;
  position: sticky;
  top: 0;
  z-index: 5;
}

.header h1 {
  margin: 0;
  font-size: 21px;
}

.header p {
  margin: 4px 0 0;
  color: #929aaa;
  font-size: 20px;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 15px;
}

.search-box {
  width: 220px;
  height: 38px;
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
  font-size: 20px;
}

.notification {
  width: 38px;
  height: 38px;
  border: 1px solid #edf0f5;
  background: white;
  border-radius: 10px;
  cursor: pointer;
  position: relative;
}

.notification span {
  position: absolute;
  top: 8px;
  right: 8px;
  width: 6px;
  height: 6px;
  border-radius: 50%;
  background: #ef4444;
}

.profile {
  display: flex;
  align-items: center;
  gap: 9px;
}

.profile strong,
.profile small {
  display: block;
}

.profile strong {
  font-size: 11px;
}

.profile small {
  color: #929aaa;
  font-size: 9px;
  margin-top: 2px;
}


/* CONTENT */

.content {
  padding: 28px 35px 50px;
}

.welcome {
  min-height: 170px;
  border-radius: 20px;
  padding: 28px 35px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  overflow: hidden;
  background:
    radial-gradient(
      circle at 85% 30%,
      #60a5fa40,
      transparent 30%
    ),
    linear-gradient(
      120deg,
      #172554,
      #1e40af
    );
  color: white;
  position: relative;
  animation: slideUp .6s ease;
}

.welcome h2 {
  margin: 0;
  font-size: 40px;
}

.welcome p {
  color: #dbeafe;
  font-size: 30px;
  margin: 8px 0 18px;
}

.primary-btn {
  border: none;
  background: white;
  color: #1d4ed8;
  padding: 10px 17px;
  border-radius: 9px;
  font-weight: 700;
  font-size: 14px;
  cursor: pointer;
  transition: .25s;
}

.primary-btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 10px 25px #0003;
}

.liver-animation {
  font-size: 100px;
  margin-right: 60px;
  animation: float 3s ease-in-out infinite;
  filter: drop-shadow(0 15px 20px #0003);
}

.pulse-circle {
  position: absolute;
  right: 110px;
  width: 150px;
  height: 150px;
  border: 2px solid #ffffff30;
  border-radius: 50%;
  animation: pulse 2s infinite;
}


/* STATS */

.stats {
  display: grid;
  grid-template-columns:
    repeat(4, 1fr);
  gap: 17px;
  margin-top: 20px;
}

.stat-card {
  background: white;
  border: 1px solid #edf0f5;
  border-radius: 17px;
  padding: 18px;
  transition: .3s;
  animation: slideUp .7s ease;
}

.stat-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 35px #17203312;
}

.stat-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.stat-icon {
  width: 38px;
  height: 38px;
  border-radius: 11px;
  display: grid;
  place-items: center;
  background: #eff6ff;
}

.growth,
.danger {
  font-size: 16px;
  font-weight: 700;
}

.growth {
  color: #16a34a;
}

.danger {
  color: #ef4444;
}

.stat-card h3 {
  margin: 13px 0 3px;
  font-size: 25px;
}

.stat-card p {
  margin: 0;
  font-size: 20px;
  color: #8b93a7;
}

.progress {
  height: 4px;
  background: #edf0f5;
  margin-top: 15px;
  border-radius: 10px;
  overflow: hidden;
}

.progress div {
  height: 100%;
  background: #3b82f6;
  border-radius: 10px;
  animation: progress 1.2s ease;
}

.green .progress div {
  background: #10b981;
}

.orange .progress div {
  background: #f59e0b;
}

.purple .progress div {
  background: #8b5cf6;
}


/* GRID */

.grid {
  display: grid;
  grid-template-columns: 1.7fr 1fr;
  gap: 18px;
  margin-top: 18px;
}

.card {
  background: white;
  border: 1px solid #edf0f5;
  border-radius: 17px;
  padding: 20px;
  animation: slideUp .8s ease;
}

.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;

}

.card-header h3 {
  margin: 0;
  font-size: 20px;
}

.card-header p {
  margin: 4px 0 0;
  color: #9aa2b2;
  font-size: 20px;
}

.card-header select {
  border: 1px solid #edf0f5;
  background: white;
  padding: 7px 10px;
  border-radius: 7px;
  font-size: 20px;
  color: #6b7280;
}


/* CHART */

.chart {
  height: 250px;
  display: flex;
  margin-top: 20px;
}

.chart-y {
  width: 30px;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  padding-bottom: 27px;
  color: #a2a9b8;
  font-size: 8px;
}

.chart-area {
  flex: 1;
  position: relative;
}

.chart-area svg {
  width: 100%;
  height: 220px;
  position: absolute;
  top: 0;
}

.chart-line {
  stroke-dasharray: 1000;
  stroke-dashoffset: 1000;
  animation: drawChart 2s ease forwards;
}

.grid-line {
  position: absolute;
  left: 0;
  right: 0;
  border-top: 1px dashed #edf0f5;
}

.line1 { top: 15px; }
.line2 { top: 65px; }
.line3 { top: 115px; }
.line4 { top: 165px; }

.chart-labels {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  display: flex;
  justify-content: space-between;
  font-size: 8px;
  color: #a2a9b8;
}


/* DONUT */

.health-card {
  display: flex;
  flex-direction: column;
}

.donut {
  width: 150px;
  height: 150px;
  margin: 22px auto;
  border-radius: 50%;
  background:
    conic-gradient(
      #22c55e 0 72%,
      #f59e0b 72% 92%,
      #ef4444 92% 100%
    );
  display: grid;
  place-items: center;
  animation: rotateIn 1s ease;
}

.donut::before {
  content: "";
  width: 105px;
  height: 105px;
  border-radius: 50%;
  background: white;
  position: absolute;
}

.donut-inner {
  position: relative;
  z-index: 1;
  text-align: center;
}

.donut-inner strong {
  display: block;
  font-size: 21px;
}

.donut-inner span {
  font-size: 9px;
  color: #9aa2b2;
}

.legend {
  display: flex;
  flex-direction: column;
  gap: 11px;
}

.legend div {
  display: flex;
  align-items: center;
  font-size: 10px;
  color: #6b7280;
}

.legend strong {
  margin-left: auto;
  color: #172033;
}

.dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  margin-right: 8px;
}

.normal {
  background: #22c55e;
}

.warning {
  background: #f59e0b;
}

.critical {
  background: #ef4444;
}


/* TABLE */

.patient-card {
  margin-top: 18px;
}

.view-btn {
  border: none;
  background: #eff6ff;
  color: #2563eb;
  padding: 8px 12px;
  border-radius: 8px;
  font-size: 20px;
  cursor: pointer;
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
  font-size: 18px;
  font-weight: 600;
  text-align: left;
  padding: 12px;
  background: #fafbfc;
}

td {
  padding: 13px 12px;
  border-bottom: 1px solid #f0f2f6;
  font-size: 18px;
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
  font-size: 18px;
  display: inline-flex;
  align-items: center;
  gap: 5px;
}

.status span {
  width: 5px;
  height: 5px;
  border-radius: 50%;
}

.status.normal {
  background: #ecfdf5;
  color: #16a34a;
}

.status.normal span {
  background: #22c55e;
}

.status.warning {
  background: #fffbeb;
  color: #d97706;
}

.status.warning span {
  background: #f59e0b;
}

.status.critical {
  background: #fef2f2;
  color: #dc2626;
}

.status.critical span {
  background: #ef4444;
}

.action-btn {
  border: none;
  background: transparent;
  cursor: pointer;
  color: #8b93a7;
  font-size: 18px;
}


/* ANIMATIONS */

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

@keyframes float {
  0%, 100% {
    transform: translateY(0);
  }

  50% {
    transform: translateY(-12px);
  }
}

@keyframes pulse {
  0% {
    transform: scale(.8);
    opacity: .8;
  }

  100% {
    transform: scale(1.5);
    opacity: 0;
  }
}

@keyframes progress {
  from {
    width: 0;
  }
}

@keyframes drawChart {
  to {
    stroke-dashoffset: 0;
  }
}

@keyframes rotateIn {
  from {
    transform: rotate(-90deg);
    opacity: 0;
  }

  to {
    transform: rotate(0);
    opacity: 1;
  }
}


/* RESPONSIVE */

@media (max-width: 1100px) {

  .stats {
    grid-template-columns:
      repeat(2, 1fr);
  }

  .grid {
    grid-template-columns: 1fr;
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

  .header {
    padding: 0 18px;
  }

  .header-right {
    gap: 7px;
  }

  .search-box {
    width: 150px;
  }

  .profile div:nth-child(2),
  .profile > span {
    display: none;
  }

  .content {
    padding: 20px;
  }

  .welcome {
    padding: 25px;
  }

  .liver-animation {
    margin-right: 10px;
    font-size: 70px;
  }

}

@media (max-width: 600px) {

  .header h1 {
    font-size: 17px;
  }

  .header p {
    display: none;
  }

  .search-box {
    width: 120px;
  }

  .stats {
    grid-template-columns: 1fr;
  }

  .welcome {
    min-height: 190px;
  }

  .welcome h2 {
    font-size: 18px;
  }

  .liver-animation {
    display: none;
  }

}

</style>
