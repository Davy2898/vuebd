<script setup>
import { computed, reactive } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()

const form = reactive({
  patientInfo: {
    name: 'រ៉េន សុខ',
    gender: 'ប្រុស',
    age: 53,
    nationality: 'ខ្មែរ',
    patientId: '030-819-308-5'
  },
  historyOfPresentIllness: {
    notes: 'Follow up'
  },
  clinicalExamination: {
    bp: '120/80',
    pulse: 88,
    respiratoryRate: 18,
    temperature: 36.5,
    sato2: 98,
    height: 145,
    weight: 68,
    swollen: false,
    physicalNotes: [
      'EG s stable',
      'MV: VUS',
      'Ventre souple',
      'Selles (+)',
      'Urines (+)'
    ]
  },
  investigation: '',
  diagnosis: {
    mainCondition: 'HBV',
    icdCodeMain: 'B18.1',
    otherConditions: '',
    icdCodeOther: ''
  },
  treatment: 'Tenofovir 300 mg, 1 cp (Po) 60 cp',
  followUp: {
    time: '08:10',
    date: '19-02-2026'
  },
  physician: {
    name: 'សុខ រ៉េន'
  }
})

const physicalNotesText = computed({
  get: () => form.clinicalExamination.physicalNotes.join('\n'),
  set: (value) => {
    form.clinicalExamination.physicalNotes = value
      .split('\n')
      .map((item) => item.trim())
      .filter(Boolean)
  }
})

const submitForm = () => {
  console.log('Submitted Data:', JSON.parse(JSON.stringify(form)))
  alert('Form data saved!')
}
</script>

<template>
  <div class="page-shell">
    <aside class="sidebar">
      <button class="logo" @click="router.push('/dashboard')">
        <div class="logo-icon">✚</div>
        <div>
          <h2>LiverCare</h2>
          <span>Medical Center</span>
        </div>
      </button>

      <div class="menu-title">OPD</div>

      <nav>
        <button class="menu-item active" type="button">
          <span class="menu-icon">🩺</span>
          <span>ពិនិត្យថ្លើម</span>
        </button>
      </nav>
    </aside>

    <main class="main">
      <header class="header">
        <div>
          <p class="eyebrow">Outpatient Department</p>
          <h1>ពិនិត្យថ្លើម</h1>
        </div>

        <div class="header-right">
          <button class="back-btn" @click="router.push('/dashboard')">ត្រឡប់</button>
        </div>
      </header>

      <section class="content">
        <form class="opd-form" @submit.prevent="submitForm">
          <fieldset class="field-group">
            <legend>Patient Information (ព័ត៌មានអ្នកជំងឺ)</legend>
            <div class="grid two-col">
              <label>
                <span>ឈ្មោះ</span>
                <input v-model="form.patientInfo.name" type="text" />
              </label>
              <label>
                <span>លេខសំគាល់</span>
                <input v-model="form.patientInfo.patientId" type="text" />
              </label>
              <label>
                <span>ភេទ</span>
                <input v-model="form.patientInfo.gender" type="text" />
              </label>
              <label>
                <span>អាយុ</span>
                <input v-model.number="form.patientInfo.age" type="number" />
              </label>
              <label>
                <span>សញ្ជាតិ</span>
                <input v-model="form.patientInfo.nationality" type="text" />
              </label>
            </div>
          </fieldset>

          <fieldset class="field-group">
            <legend>History of Present Illness (ប្រវត្តិជំងឺ)</legend>
            <textarea v-model="form.historyOfPresentIllness.notes" rows="4" />
          </fieldset>

          <fieldset class="field-group">
            <legend>Clinical Examination (ការពិនិត្យរោគសញ្ញា)</legend>
            <div class="grid three-col">
              <label><span>BP</span><input v-model="form.clinicalExamination.bp" type="text" /></label>
              <label><span>Pulse</span><input v-model.number="form.clinicalExamination.pulse" type="number" /></label>
              <label><span>RR</span><input v-model.number="form.clinicalExamination.respiratoryRate" type="number" /></label>
              <label><span>Temperature</span><input v-model.number="form.clinicalExamination.temperature" type="number" step="0.1" /></label>
              <label><span>SPO₂</span><input v-model.number="form.clinicalExamination.sato2" type="number" /></label>
              <label><span>Height (cm)</span><input v-model.number="form.clinicalExamination.height" type="number" /></label>
              <label><span>Weight (kg)</span><input v-model.number="form.clinicalExamination.weight" type="number" /></label>
              <label class="checkbox-row">
                <input v-model="form.clinicalExamination.swollen" type="checkbox" />
                <span>Swollen</span>
              </label>
            </div>
            <textarea v-model="physicalNotesText" rows="4" />
          </fieldset>

          <fieldset class="field-group">
            <legend>Investigation (ការសាកល្បង)</legend>
            <textarea v-model="form.investigation" rows="3" />
          </fieldset>

          <fieldset class="field-group">
            <legend>Diagnosis (រោគវិនិច្ឆ័យ)</legend>
            <div class="grid two-col">
              <label>
                <span>Main Condition</span>
                <input v-model="form.diagnosis.mainCondition" type="text" />
              </label>
              <label>
                <span>ICD Code</span>
                <input v-model="form.diagnosis.icdCodeMain" type="text" />
              </label>
              <label>
                <span>Other Condition</span>
                <input v-model="form.diagnosis.otherConditions" type="text" />
              </label>
              <label>
                <span>ICD Other</span>
                <input v-model="form.diagnosis.icdCodeOther" type="text" />
              </label>
            </div>
          </fieldset>

          <fieldset class="field-group">
            <legend>Treatment (ការព្យាបាល)</legend>
            <input v-model="form.treatment" type="text" />
          </fieldset>

          <fieldset class="field-group">
            <legend>Follow-up (ត្រឡប់មកពិនិត្យ)</legend>
            <div class="grid two-col">
              <label>
                <span>Time</span>
                <input v-model="form.followUp.time" type="text" />
              </label>
              <label>
                <span>Date</span>
                <input v-model="form.followUp.date" type="text" />
              </label>
            </div>
          </fieldset>

          <fieldset class="field-group">
            <legend>Physician (វេជ្ជបណ្ឌិត)</legend>
            <input v-model="form.physician.name" type="text" />
          </fieldset>

          <button class="primary-btn" type="submit">Save Form</button>
        </form>
      </section>
    </main>
  </div>
</template>

<style scoped>
* { box-sizing: border-box; }

.page-shell {
  min-height: 100vh;
  display: flex;
  background: #f5f7fb;
  color: #172033;
  font-family: Inter, 'Kantumruy Pro', sans-serif;
}

.sidebar {
  width: 255px;
  min-height: 100vh;
  background: #fff;
  border-right: 1px solid #e8ebf2;
  padding: 25px 16px;
  display: flex;
  flex-direction: column;
  position: fixed;
  left: 0;
  top: 0;
  bottom: 0;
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

.logo-icon {
  width: 42px;
  height: 42px;
  border-radius: 13px;
  background: linear-gradient(135deg, #2563eb, #06b6d4);
  color: #fff;
  display: grid;
  place-items: center;
  font-size: 22px;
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

.menu-item {
  border: none;
  background: transparent;
  width: 100%;
  padding: 12px 13px;
  border-radius: 11px;
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 16px;
  font-weight: 600;
  color: #1d2a39;
}

.menu-item.active {
  background: linear-gradient(135deg, #e0ecff, #ddf7ff);
  color: #0f172a;
}

.main {
  margin-left: 255px;
  width: calc(100% - 255px);
  min-height: 100vh;
  padding: 24px;
}

.header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 24px;
}

.eyebrow {
  margin: 0 0 6px;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 700;
  font-size: 12px;
  color: #4f46e5;
}

.header h1 {
  margin: 0;
  font-size: 34px;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.back-btn,
.primary-btn {
  border: none;
  border-radius: 12px;
  cursor: pointer;
  font-weight: 700;
}

.back-btn {
  background: #eef2ff;
  color: #1f2937;
  padding: 10px 18px;
}

.primary-btn {
  width: 100%;
  background: linear-gradient(135deg, #2563eb, #06b6d4);
  color: white;
  padding: 14px 20px;
  margin-top: 12px;
  font-size: 16px;
}

.content {
  width: 100%;
}

.opd-form {
  background: #fff;
  border: 1px solid #e8ebf2;
  border-radius: 18px;
  padding: 24px;
  box-shadow: 0 10px 25px rgba(15, 23, 42, 0.04);
}

.field-group {
  border: 1px solid #e4e7ee;
  border-radius: 14px;
  padding: 18px;
  margin-bottom: 22px;
}

.field-group legend {
  padding: 0 8px;
  font-weight: 700;
  color: #1f2937;
}

.grid {
  display: grid;
  gap: 16px;
}

.two-col {
  grid-template-columns: repeat(2, minmax(0, 1fr));
}

.three-col {
  grid-template-columns: repeat(3, minmax(0, 1fr));
}

label {
  display: flex;
  flex-direction: column;
  gap: 8px;
  font-size: 14px;
  color: #475467;
}

input,
textarea {
  width: 100%;
  border: 1px solid #d8deea;
  border-radius: 10px;
  padding: 10px 12px;
  font: inherit;
  background: #fff;
}

textarea {
  resize: vertical;
  min-height: 110px;
}

.checkbox-row {
  display: flex;
  align-items: center;
  flex-direction: row;
  gap: 10px;
  margin-top: 28px;
}

.checkbox-row input {
  width: auto;
}

@media (max-width: 900px) {
  .sidebar {
    position: static;
    width: 100%;
    min-height: auto;
  }

  .page-shell {
    flex-direction: column;
  }

  .main {
    margin-left: 0;
    width: 100%;
    padding: 16px;
  }

  .two-col,
  .three-col {
    grid-template-columns: 1fr;
  }
}
</style>