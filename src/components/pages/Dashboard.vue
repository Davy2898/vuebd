<script setup>
import { onMounted, ref } from 'vue';
import { supabase } from '@/lib/supabase';

const users = ref([]);

const fetchUsers = async () => {
  const { data, error } = await supabase
    .from('profiles')
    .select('*')
    .order('created_at', { ascending: false });

  if (error) {
    console.error('Failed to load users', error);
    return;
  }

  users.value = data || [];
};

onMounted(() => {
  fetchUsers();
});
</script>

<template>
  <div class="dashboard-container">
    <!-- Sidebar Navigation -->
    <aside class="sidebar">
      <div class="doctor-profile">
        <img src="https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150" alt="Dr. Marttin Deo" class="profile-img" />
        <h3 class="doctor-name">Dr. Dev</h3>
        <p class="doctor-title">MBBS, FCPS - MD (Medicine), MCPS.</p>
      </div>

      <nav class="nav-menu">
        <a href="#" class="nav-item active">
          <span class="icon">📊</span> Dashboard
        </a>
        <a href="#" class="nav-item">
          <span class="icon">📅</span> Appointment
        </a>
        <a href="#" class="nav-item">
          <span class="icon">📄</span> Appointment Page
        </a>
        <a href="#" class="nav-item">
          <span class="icon">💳</span> Payment
        </a>
        <a href="#" class="nav-item">
          <span class="icon">👤</span> Profile
        </a>
        <a href="#" class="nav-item">
          <span class="icon">⚙️</span> Settings
        </a>
        <router-link to="/sign-in" class="nav-item">
          <span class="icon">🔑</span> Sign In
        </router-link>
        <router-link to="/sign-out" class="nav-item logout">
          <span class="icon">🚪</span> Logout
        </router-link>
      </nav>
    </aside>

    <!-- Main Content Area -->
    <main class="main-content">
      <!-- Top Header -->
      <header class="header">
        <h1 class="page-title">Dashboard</h1>
        <div class="header-actions">
          <button class="icon-btn">✉️</button>
          <button class="icon-btn notification">🔔</button>
          <div class="search-bar">
            <span class="search-icon">🔍</span>
            <input type="text" placeholder="Search" />
          </div>
          <button class="icon-btn menu-toggle">☰</button>
        </div>
      </header>

      <!-- Registered Users -->
      <section class="stats-row">
        <div class="stat-card" style="width: 100%; max-width: 100%;">
          <div class="stat-icon blue-bg">👥</div>
          <div class="stat-info" style="width: 100%;">
            <span class="stat-label">Registered Users</span>
            <h2 class="stat-value">{{ users.length }}</h2>
            <div class="stat-sub" style="display: block; margin-top: 10px; font-size: 0.85rem;">
              <ul style="margin: 0; padding-left: 1rem; list-style: disc;">
                <li v-for="user in users" :key="user.id">
                  {{ user.full_name || 'Unnamed user' }} — {{ user.email }}
                </li>
              </ul>
            </div>
          </div>
        </div>
      </section>

      <!-- Stats Cards Row -->
      <section class="stats-row">
        <div class="stat-card">
          <div class="stat-icon blue-bg">👤</div>
          <div class="stat-info">
            <span class="stat-label">Total Patient</span>
            <h2 class="stat-value">2000+</h2>
            <span class="stat-sub">Till Today</span>
          </div>
        </div>

        <div class="stat-card">
          <div class="stat-icon blue-bg">💉</div>
          <div class="stat-info">
            <span class="stat-label">Today Patient</span>
            <h2 class="stat-value">068</h2>
            <span class="stat-sub">21 Dec-2021</span>
          </div>
        </div>

        <div class="stat-card">
          <div class="stat-icon blue-bg">⏰</div>
          <div class="stat-info">
            <span class="stat-label">Today Appointments</span>
            <h2 class="stat-value">085</h2>
            <span class="stat-sub">21 Dec-2021</span>
          </div>
        </div>
      </section>

      <!-- Middle Grid Section -->
      <section class="grid-middle">
        <!-- Patients Summary Chart -->
        <div class="card summary-card">
          <h3>Patients Summary December 2021</h3>
          <div class="chart-container">
            <div class="donut-chart"></div>
          </div>
          <div class="chart-legend">
            <span class="legend-item"><i class="dot blue"></i> New Patients</span>
            <span class="legend-item"><i class="dot yellow"></i> Old Patients</span>
            <span class="legend-item"><i class="dot dark-blue"></i> Total Patients</span>
          </div>
        </div>

        <!-- Today Appointment List -->
        <div class="card appointment-card">
          <div class="card-header-flex">
            <h3>Today Appointment</h3>
            <a href="#" class="see-all">See All</a>
          </div>
          <ul class="appointment-list">
            <li>
              <img src="https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=50" alt="Patient" />
              <div class="patient-details">
                <strong>M.J. Mical</strong>
                <span>Health Cheakup</span>
              </div>
              <span class="time-badge on-going">On Going</span>
            </li>
            <li>
              <img src="https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=50" alt="Patient" />
              <div class="patient-details">
                <strong>Sanath Deo</strong>
                <span>Health Cheakup</span>
              </div>
              <span class="time-badge">12:30 PM</span>
            </li>
            <li>
              <img src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=50" alt="Patient" />
              <div class="patient-details">
                <strong>Loeara Phanj</strong>
                <span>Report</span>
              </div>
              <span class="time-badge">01:00 PM</span>
            </li>
            <li>
              <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=50" alt="Patient" />
              <div class="patient-details">
                <strong>Komola Haris</strong>
                <span>Common Cold</span>
              </div>
              <span class="time-badge">01:30 PM</span>
            </li>
          </ul>
        </div>

        <!-- Next Patient Details -->
        <div class="card patient-detail-card">
          <h3>Next Patient Details</h3>
          <div class="patient-profile-header">
            <img src="https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=100" alt="Sanath Deo" />
            <div>
              <strong>Sanath Deo</strong>
              <p>Health Cheakup</p>
            </div>
            <div class="patient-id-box">
              <span class="label">Patient ID</span>
              <strong>02200920005</strong>
            </div>
          </div>

          <div class="patient-meta-grid">
            <div><span>D. O. B</span><strong>15 January 1989</strong></div>
            <div><span>Sex</span><strong>Male</strong></div>
            <div><span>Weight</span><strong>59 Kg</strong></div>
            <div><span>Last Appainment</span><strong>15 Dec - 2021</strong></div>
            <div><span>Hight</span><strong>172 cm</strong></div>
            <div><span>Reg. Date</span><strong>10 Dec 2021</strong></div>
          </div>

          <div class="history-section">
            <h4>Patient History</h4>
            <div class="tags">
              <span class="tag orange">Asthma</span>
              <span class="tag blue">Hypertention</span>
              <span class="tag red">Fever</span>
            </div>
          </div>

          <div class="action-buttons">
            <button class="btn-blue">📞 (308) 555-0102</button>
            <button class="btn-outline">📄 Document</button>
            <button class="btn-outline">💬 Chat</button>
          </div>
        </div>
      </section>

      <!-- Bottom Grid Section -->
      <section class="grid-bottom">
        <!-- Patients Review -->
        <div class="card review-card">
          <h3>Patients Review</h3>
          <div class="review-bars">
            <div class="review-row"><span>Excellent</span><div class="bar"><div class="fill" style="width: 85%;"></div></div></div>
            <div class="review-row"><span>Great</span><div class="bar"><div class="fill green" style="width: 60%;"></div></div></div>
            <div class="review-row"><span>Good</span><div class="bar"><div class="fill orange" style="width: 40%;"></div></div></div>
            <div class="review-row"><span>Avarage</span><div class="bar"><div class="fill cyan" style="width: 25%;"></div></div></div>
          </div>
        </div>

        <!-- Appointment Request -->
        <div class="card request-card">
          <div class="card-header-flex">
            <h3>Appointment Requast</h3>
            <a href="#" class="see-all">See All</a>
          </div>
          <ul class="request-list">
            <li>
              <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=50" alt="Maria" />
              <div>
                <strong>Maria Sarafat</strong>
                <span>Cold</span>
              </div>
              <div class="request-actions">
                <button class="accept">✔️</button>
                <button class="reject">❌</button>
                <button class="msg">💬</button>
              </div>
            </li>
            <li>
              <img src="https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=50" alt="Jhon" />
              <div>
                <strong>Jhon Deo</strong>
                <span>Over swtting</span>
              </div>
              <div class="request-actions">
                <button class="accept">✔️</button>
                <button class="reject">❌</button>
                <button class="msg">💬</button>
              </div>
            </li>
          </ul>
        </div>

        <!-- Calendar Widget -->
        <div class="card calendar-card">
          <div class="card-header-flex">
            <h3>Calander</h3>
            <span class="calendar-month">December - 2021</span>
          </div>
          <div class="calendar-grid">
            <span class="day-name">Sa</span><span class="day-name">Su</span><span class="day-name">Mo</span><span class="day-name">Tu</span><span class="day-name">We</span><span class="day-name">Th</span><span class="day-name">Fr</span>
            <span>18</span><span>19</span><span>20</span><span class="active-day">21</span><span>22</span><span>23</span><span>24</span>
            <span>25</span><span>26</span><span>27</span><span>28</span><span>29</span><span>30</span><span>31</span>
            <span class="muted">01</span><span class="muted">02</span><span class="muted">03</span><span class="muted">04</span><span class="muted">05</span><span class="muted">06</span><span class="muted">07</span>
          </div>
        </div>
      </section>
    </main>
  </div>
</template>

<script>
import router from '@/router';

export default {
  name: 'Dashboard',
  data() {
    return {
      // Add reactive state variables here if needed
    }
  }
}
</script>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
  font-family: 'Inter', sans-serif;
}

.dashboard-container {
  display: flex;
  background-color: #f4f7fc;
  min-height: 100vh;
  color: #333;
}

/* Sidebar Styling */
.sidebar {
  width: 260px;
  background: #ffffff;
  border-right: 1px solid #eaeaea;
  display: flex;
  flex-direction: column;
  padding: 24px;
}

.doctor-profile {
  text-align: center;
  margin-bottom: 30px;
}

.profile-img {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  object-fit: cover;
  margin-bottom: 12px;
  border: 3px solid #e0e8ff;
}

.doctor-name {
  font-size: 16px;
  font-weight: 700;
  color: #1a3353;
}

.doctor-title {
  font-size: 11px;
  color: #8898aa;
  margin-top: 4px;
}

.nav-menu {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.nav-item {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 12px 16px;
  color: #6b7c93;
  text-decoration: none;
  font-weight: 500;
  border-radius: 8px;
  transition: all 0.2s ease;
}

.nav-item:hover, .nav-item.active {
  background-color: #f0f4ff;
  color: #2b5def;
}

.nav-item.logout {
  margin-top: auto;
  color: #ff5b5b;
}

/* Main Content Styling */
.main-content {
  flex: 1;
  padding: 24px 32px;
  overflow-y: auto;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.page-title {
  font-size: 24px;
  font-weight: 700;
  color: #1a3353;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 16px;
}

.icon-btn {
  background: #fff;
  border: none;
  width: 40px;
  height: 40px;
  border-radius: 50%;
  box-shadow: 0 2px 5px rgba(0,0,0,0.05);
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
}

.search-bar {
  display: flex;
  align-items: center;
  background: #eef2f7;
  padding: 8px 16px;
  border-radius: 20px;
  gap: 8px;
}

.search-bar input {
  border: none;
  background: transparent;
  outline: none;
  font-size: 14px;
}

/* Cards Base */
.card {
  background: #ffffff;
  border-radius: 16px;
  padding: 20px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.03);
}

/* Stats Row */
.stats-row {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  margin-bottom: 24px;
}

.stat-card {
  background: #ffffff;
  padding: 20px;
  border-radius: 16px;
  display: flex;
  align-items: center;
  gap: 20px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.03);
}

.stat-icon {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
}

.blue-bg {
  background: #e8f0fe;
  color: #1a73e8;
}

.stat-label {
  font-size: 13px;
  color: #8898aa;
}

.stat-value {
  font-size: 20px;
  font-weight: 700;
  color: #1a3353;
  margin: 4px 0;
}

.stat-sub {
  font-size: 11px;
  color: #b0bac5;
}

/* Middle Grid */
.grid-middle {
  display: grid;
  grid-template-columns: 1.2fr 1.3fr 1.5fr;
  gap: 20px;
  margin-bottom: 24px;
}

.summary-card h3, .appointment-card h3, .patient-detail-card h3, .review-card h3, .request-card h3, .calendar-card h3 {
  font-size: 14px;
  font-weight: 600;
  color: #1a3353;
  margin-bottom: 16px;
}

.card-header-flex {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.see-all {
  font-size: 12px;
  color: #2b5def;
  text-decoration: none;
}

.chart-container {
  display: flex;
  justify-content: center;
  margin: 20px 0;
}

.donut-chart {
  width: 140px;
  height: 140px;
  border-radius: 50%;
  background: conic-gradient(#1a73e8 0deg 220deg, #ffc107 220deg 310deg, #d2e3fc 310deg 360deg);
}

.chart-legend {
  display: flex;
  flex-direction: column;
  gap: 8px;
  font-size: 12px;
  color: #6b7c93;
}

.legend-item {
  display: flex;
  align-items: center;
  gap: 8px;
}

.dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
}

.dot.blue { background: #d2e3fc; }
.dot.yellow { background: #ffc107; }
.dot.dark-blue { background: #1a73e8; }

/* Appointment List */
.appointment-list, .request-list {
  list-style: none;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.appointment-list li, .request-list li {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 13px;
}

.appointment-list img, .request-list img {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  object-fit: cover;
}

.patient-details {
  flex: 1;
  display: flex;
  flex-direction: column;
}

.patient-details strong {
  color: #1a3353;
  font-size: 13px;
}

.patient-details span {
  color: #8898aa;
  font-size: 11px;
}

.time-badge {
  font-size: 11px;
  padding: 4px 8px;
  background: #f0f4ff;
  color: #2b5def;
  border-radius: 6px;
}

.time-badge.on-going {
  background: #e6f4ea;
  color: #137333;
}

/* Patient Detail Card Styles */
.patient-profile-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 16px;
  position: relative;
}

.patient-profile-header img {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  object-fit: cover;
}

.patient-profile-header strong {
  font-size: 14px;
  color: #1a3353;
}

.patient-profile-header p {
  font-size: 12px;
  color: #8898aa;
}

.patient-id-box {
  margin-left: auto;
  text-align: right;
}

.patient-id-box .label {
  display: block;
  font-size: 10px;
  color: #8898aa;
}

.patient-id-box strong {
  font-size: 11px;
  color: #2b5def;
}

.patient-meta-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 10px;
  font-size: 11px;
  margin-bottom: 16px;
  background: #f8fafc;
  padding: 10px;
  border-radius: 8px;
}

.patient-meta-grid span {
  color: #8898aa;
  display: block;
}

.patient-meta-grid strong {
  color: #1a3353;
}

.history-section h4 {
  font-size: 12px;
  color: #1a3353;
  margin-bottom: 8px;
}

.tags {
  display: flex;
  gap: 6px;
  margin-bottom: 16px;
}

.tag {
  font-size: 10px;
  padding: 3px 8px;
  border-radius: 4px;
}

.tag.orange { background: #fef3c7; color: #d97706; }
.tag.blue { background: #e0f2fe; color: #0284c7; }
.tag.red { background: #fee2e2; color: #dc2626; }

.action-buttons {
  display: flex;
  gap: 8px;
}

.btn-blue {
  background: #1a73e8;
  color: #fff;
  border: none;
  padding: 6px 10px;
  border-radius: 6px;
  font-size: 11px;
  cursor: pointer;
}

.btn-outline {
  background: transparent;
  border: 1px solid #d2d6dc;
  color: #4b5563;
  padding: 6px 10px;
  border-radius: 6px;
  font-size: 11px;
  cursor: pointer;
}

/* Bottom Grid */
.grid-bottom {
  display: grid;
  grid-template-columns: 1.2fr 1.3fr 1.5fr;
  gap: 20px;
}

.review-bars {
  display: flex;
  flex-direction: column;
  gap: 12px;
  font-size: 12px;
  color: #6b7c93;
}

.review-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.review-row span {
  width: 60px;
}

.bar {
  flex: 1;
  height: 6px;
  background: #edf2f7;
  border-radius: 3px;
  margin-left: 12px;
  overflow: hidden;
}

.fill {
  height: 100%;
  background: #1a73e8;
  border-radius: 3px;
}

.fill.green { background: #34a853; }
.fill.orange { background: #facc15; }
.fill.cyan { background: #06b6d4; }

.request-actions {
  display: flex;
  gap: 4px;
}

.request-actions button {
  border: none;
  width: 24px;
  height: 24px;
  border-radius: 4px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 10px;
}

.request-actions .accept { background: #d1fae5; color: #065f46; }
.request-actions .reject { background: #fee2e2; color: #991b1b; }
.request-actions .msg { background: #dbeafe; color: #1e40af; }

/* Calendar */
.calendar-month {
  font-size: 12px;
  color: #8898aa;
}

.calendar-grid {
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  text-align: center;
  font-size: 12px;
  gap: 8px 0;
}

.day-name {
  color: #8898aa;
  font-weight: 500;
  font-size: 11px;
}

.active-day {
  background: #1a73e8;
  color: #fff;
  border-radius: 50%;
  width: 24px;
  height: 24px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto;
}

.muted {
  color: #cbd5e1;
}
</style>