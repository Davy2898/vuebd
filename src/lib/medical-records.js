import { supabase } from './supabase'

const todayRange = () => {
  const start = new Date()
  start.setHours(0, 0, 0, 0)
  const end = new Date(start)
  end.setDate(end.getDate() + 1)
  return { start: start.toISOString(), end: end.toISOString() }
}

const getCurrentUserId = async () => {
  const { data: { user }, error } = await supabase.auth.getUser()
  if (error) throw error
  if (!user) throw new Error('Your session has expired. Please sign in again.')
  return user.id
}

export async function getTodayAppointments() {
  const { start, end } = todayRange()
  const { data, error } = await supabase
    .from('appointments')
    .select('id, scheduled_at, test_type, status, patient:patients(id, patient_number, full_name, gender, age)')
    .gte('scheduled_at', start)
    .lt('scheduled_at', end)
    .order('scheduled_at')
  if (error) throw error

  return data.map((appointment) => ({
    id: appointment.id,
    patientId: appointment.patient?.id,
    patientNumber: appointment.patient?.patient_number || '—',
    name: appointment.patient?.full_name || 'Unknown patient',
    gender: appointment.patient?.gender || '—',
    age: appointment.patient?.age ?? '—',
    time: new Intl.DateTimeFormat(undefined, { hour: '2-digit', minute: '2-digit' }).format(new Date(appointment.scheduled_at)),
    test: appointment.test_type || '—',
    status: appointment.status,
  }))
}

export async function getPatient(patientId) {
  const { data, error } = await supabase.from('patients').select('id, patient_number, full_name, gender, age, nationality').eq('id', patientId).single()
  if (error) throw error
  return data
}

export async function createPatientAppointment({ fullName, patientNumber, gender, age, nationality, time, testType, status }) {
  const userId = await getCurrentUserId()
  const { data: patient, error: patientError } = await supabase
    .from('patients')
    .insert({
      full_name: fullName,
      patient_number: patientNumber,
      gender: gender || null,
      age: age === '' || age === null ? null : Number(age),
      nationality: nationality || null,
      created_by: userId,
    })
    .select()
    .single()
  if (patientError) throw patientError

  const scheduledAt = new Date()
  const [hours, minutes] = (time || '08:00').split(':').map(Number)
  scheduledAt.setHours(hours, minutes, 0, 0)
  const { error: appointmentError } = await supabase.from('appointments').insert({
    patient_id: patient.id,
    scheduled_at: scheduledAt.toISOString(),
    test_type: testType || null,
    status: status || 'កំពុងរង់ចាំ',
    created_by: userId,
  })
  if (appointmentError) throw appointmentError
  return patient
}

export async function saveOpdVisit(form) {
  const userId = await getCurrentUserId()
  const info = form.patientInfo
  let patientId = info.id

  if (!patientId) {
    const { data: existing, error: lookupError } = await supabase
      .from('patients')
      .select('id')
      .eq('patient_number', info.patientId)
      .maybeSingle()
    if (lookupError) throw lookupError

    if (existing) {
      patientId = existing.id
      const { error } = await supabase.from('patients').update({
        full_name: info.name, gender: info.gender, age: info.age || null, nationality: info.nationality || null,
      }).eq('id', patientId)
      if (error) throw error
    } else {
      const { data, error } = await supabase.from('patients').insert({
        patient_number: info.patientId,
        full_name: info.name,
        gender: info.gender || null,
        age: info.age || null,
        nationality: info.nationality || null,
        created_by: userId,
      }).select('id').single()
      if (error) throw error
      patientId = data.id
    }
  }

  const clinical = form.clinicalExamination
  const followUpAt = form.followUp.date
    ? new Date(`${form.followUp.date}T${form.followUp.time || '00:00'}`).toISOString()
    : null
  const { error } = await supabase.from('opd_visits').insert({
    patient_id: patientId,
    history_notes: form.historyOfPresentIllness.notes || null,
    blood_pressure: clinical.bp || null,
    pulse: clinical.pulse || null,
    respiratory_rate: clinical.respiratoryRate || null,
    temperature: clinical.temperature || null,
    oxygen_saturation: clinical.sato2 || null,
    height_cm: clinical.height || null,
    weight_kg: clinical.weight || null,
    swollen: clinical.swollen,
    physical_notes: clinical.physicalNotes,
    investigation: form.investigation || null,
    main_diagnosis: form.diagnosis.mainCondition || null,
    main_icd_code: form.diagnosis.icdCodeMain || null,
    other_diagnosis: form.diagnosis.otherConditions || null,
    other_icd_code: form.diagnosis.icdCodeOther || null,
    treatment: form.treatment || null,
    follow_up_at: followUpAt,
    physician_name: form.physician.name || null,
    created_by: userId,
  })
  if (error) throw error
}
