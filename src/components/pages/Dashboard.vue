<template>
  <div class="content-wrapper">
    <!-- Content Header -->
    <div class="content-header">
      <div class="container-fluid">
        <div class="row mb-3 align-items-center">
          <div class="col-sm-6">
            <h1 class="m-0 dashboard-title">🛍️ Davy fashion store</h1>
            <p class="text-muted">Welcome back! Here's your store's live performance.</p>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item"><router-link to="/">Home</router-link></li>
              <li class="breadcrumb-item active">Fashion Overview</li>
            </ol>
          </div>
        </div>
      </div>
    </div>

    <!-- Main Content -->
    <section class="content">
      <div class="container-fluid">
        
        <!-- STATS CARDS -->
        <div class="row">
          <div class="col-lg-3 col-6 mb-4">
            <div class="stat-card animate-card">
              <div class="stat-icon bg-purple">👗</div>
              <div class="stat-details">
                <h3>$24,580</h3>
                <p>Total Revenue</p>
                <span class="trend positive">↑ 12% this week</span>
              </div>
            </div>
          </div>
          
          <div class="col-lg-3 col-6 mb-4">
            <div class="stat-card animate-card delay-1">
              <div class="stat-icon bg-blue">📦</div>
              <div class="stat-details">
                <h3>1,420</h3>
                <p>Items Sold</p>
                <span class="trend positive">↑ 8% this week</span>
              </div>
            </div>
          </div>

          <div class="col-lg-3 col-6 mb-4">
            <div class="stat-card animate-card delay-2">
              <div class="stat-icon bg-pink">👥</div>
              <div class="stat-details">
                <h3>320</h3>
                <p>New Customers</p>
                <span class="trend positive">↑ 5% this week</span>
              </div>
            </div>
          </div>

          <div class="col-lg-3 col-6 mb-4">
            <div class="stat-card animate-card delay-3">
              <div class="stat-icon bg-orange">⭐</div>
              <div class="stat-details">
                <h3>4.8</h3>
                <p>Store Rating</p>
                <span class="trend neutral">Based on 940 reviews</span>
              </div>
            </div>
          </div>
        </div>

        <!-- CHARTS & TABLES ROW -->
        <div class="row">
          <!-- Recent Orders Table -->
          <div class="col-lg-8 mb-4">
            <div class="modern-card animate-fade">
              <div class="card-header-flex">
                <h4>Recent Apparel Orders</h4>
                <button class="btn-view-all">View All</button>
              </div>
              <div class="table-responsive">
                <table class="table modern-table">
                  <thead>
                    <tr>
                      <th>Order ID</th>
                      <th>Customer</th>
                      <th>Item</th>
                      <th>Amount</th>
                      <th>Status</th>
                    </tr>
                  </thead>
                  <tbody>
                    <tr>
                      <td>#ORD-9821</td>
                      <td>Jessica Taylor</td>
                      <td>Silk Summer Dress (L)</td>
                      <td>$120.00</td>
                      <td><span class="badge status-shipped">Shipped</span></td>
                    </tr>
                    <tr>
                      <td>#ORD-9822</td>
                      <td>Marcus Brody</td>
                      <td>Slim Fit Denim Jeans (32)</td>
                      <td>$85.00</td>
                      <td><span class="badge status-processing">Processing</span></td>
                    </tr>
                    <tr>
                      <td>#ORD-9823</td>
                      <td>Elena Gilbert</td>
                      <td>Oversized Knit Hoodie (M)</td>
                      <td>$65.00</td>
                      <td><span class="badge status-delivered">Delivered</span></td>
                    </tr>
                    <tr>
                      <td>#ORD-9824</td>
                      <td>David Beckham</td>
                      <td>Classic Leather Jacket (XL)</td>
                      <td>$250.00</td>
                      <td><span class="badge status-pending">Pending</span></td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>

          <!-- Top Selling Products -->
          <div class="col-lg-4 mb-4">
            <div class="modern-card animate-fade delay-1">
              <div class="card-header-flex">
                <h4>Trending Styles 🔥</h4>
              </div>
              <div class="trending-list">
                <div class="trending-item">
                  <div class="item-info">
                    <span class="item-name">Floral Wrap Dress</span>
                    <span class="item-category">Women's Collection</span>
                  </div>
                  <span class="item-sales">340 sold</span>
                </div>
                <div class="trending-item">
                  <div class="item-info">
                    <span class="item-name">Vintage Bomber Jacket</span>
                    <span class="item-category">Men's Outerwear</span>
                  </div>
                  <span class="item-sales">280 sold</span>
                </div>
                <div class="trending-item">
                  <div class="item-info">
                    <span class="item-name">High-Waist Skinny Jeans</span>
                    <span class="item-category">Denim</span>
                  </div>
                  <span class="item-sales">210 sold</span>
                </div>
              </div>
            </div>
          </div>
        </div>

      </div>
    </section>
  </div>
</template>

<script setup>
// Interactive logic can go here (e.g., fetching real store data)
</script>

<style scoped>
/* GENERAL LAYOUT */
.content-wrapper {
  background-color: #f8fafc;
  padding: 20px;
  min-height: 100vh;
}

.dashboard-title {
  font-weight: 700;
  color: #1e293b;
}

/* ANIMATIONS */
@keyframes fadeInUp {
  from {
    opacity: 0;
    transform: translateY(20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.animate-card {
  animation: fadeInUp 0.6s ease forwards;
}

.animate-fade {
  animation: fadeInUp 0.8s ease forwards;
}

.delay-1 { animation-delay: 0.1s; }
.delay-2 { animation-delay: 0.2s; }
.delay-3 { animation-delay: 0.3s; }

/* STAT CARDS */
.stat-card {
  background: #ffffff;
  padding: 20px;
  border-radius: 12px;
  display: flex;
  align-items: center;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 2px 4px -1px rgba(0, 0, 0, 0.03);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.08);
}

.stat-icon {
  width: 50px;
  height: 50px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  margin-right: 15px;
}

.bg-purple { background-color: #f3e8ff; }
.bg-blue { background-color: #e0f2fe; }
.bg-pink { background-color: #fce7f3; }
.bg-orange { background-color: #ffedd5; }

.stat-details h3 {
  margin: 0;
  font-size: 1.4rem;
  font-weight: 700;
  color: #0f172a;
}

.stat-details p {
  margin: 2px 0;
  color: #64748b;
  font-size: 0.85rem;
}

.trend {
  font-size: 0.75rem;
  font-weight: 600;
}

.trend.positive { color: #10b981; }
.trend.neutral { color: #64748b; }

/* MODERN CARDS */
.modern-card {
  background: #ffffff;
  padding: 20px;
  border-radius: 12px;
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
}

.card-header-flex {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.card-header-flex h4 {
  margin: 0;
  font-size: 1.1rem;
  font-weight: 600;
  color: #1e293b;
}

.btn-view-all {
  background: none;
  border: none;
  color: #38bdf8;
  font-weight: 600;
  cursor: pointer;
}

.btn-view-all:hover {
  text-decoration: underline;
}

/* TABLES */
.modern-table {
  width: 100%;
  border-collapse: collapse;
}

.modern-table th {
  color: #64748b;
  font-weight: 600;
  font-size: 0.85rem;
  border-bottom: 1px solid #f1f5f9;
  padding: 10px;
}

.modern-table td {
  padding: 12px 10px;
  color: #334155;
  font-size: 0.9rem;
  border-bottom: 1px solid #f1f5f9;
}

/* BADGES */
.badge {
  padding: 5px 10px;
  border-radius: 20px;
  font-size: 0.75rem;
  font-weight: 600;
}

.status-shipped { background-color: #e0f2fe; color: #0284c7; }
.status-processing { background-color: #fef3c7; color: #d97706; }
.status-delivered { background-color: #d1fae5; color: #059669; }
.status-pending { background-color: #fee2e2; color: #dc2626; }

/* TRENDING LIST */
.trending-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.trending-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-bottom: 10px;
  border-bottom: 1px solid #f1f5f9;
}

.trending-item:last-child {
  border-bottom: none;
  padding-bottom: 0;
}

.item-info {
  display: flex;
  flex-direction: column;
}

.item-name {
  font-weight: 600;
  color: #1e293b;
  font-size: 0.9rem;
}

.item-category {
  font-size: 0.75rem;
  color: #64748b;
}

.item-sales {
  font-weight: 700;
  color: #0ea5e9;
  font-size: 0.85rem;
}
</style>