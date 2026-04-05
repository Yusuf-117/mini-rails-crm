user = User.find_or_create_by!(email: "demo@crm.com") do |u|
  u.password = "password123"
  u.password_confirmation = "password123"
end

puts "Seeding companies..."
companies = [
  ["Acme Logistics", "Logistics", "acme-logistics.com"],
  ["Northstar Health", "Healthcare", "northstarhealth.io"],
  ["BluePeak Media", "Marketing", "bluepeakmedia.co.uk"],
  ["Nimbus Finance", "Fintech", "nimbusfinance.com"],
  ["BrightForge SaaS", "Software", "brightforge.app"],
  ["Atlas Retail", "Retail", "atlasretail.co"],
  ["Summit Legal", "Legal", "summitlegal.uk"],
  ["Vertex Energy", "Energy", "vertexenergy.io"],
].map do |name, industry, website|
  user.companies.find_or_create_by!(name: name) do |company|
    company.industry = industry
    company.website = website
    company.phone = "07#{rand(100000000..999999999)}"
  end
end

puts "Seeding contacts..."
contacts = companies.flat_map do |company|
  2.times.map do
    first = %w[James Sarah Michael Emma Daniel Chloe].sample
    last = %w[Smith Carter Johnson Taylor Brown Hall].sample

    user.contacts.find_or_create_by!(
      email: "#{first.downcase}.#{last.downcase}@#{company.website}",
    ) do |contact|
      contact.company = company
      contact.first_name = first
      contact.last_name = last
      contact.phone = "07#{rand(100000000..999999999)}"
      contact.job_title = ["CEO", "Head of Growth", "Marketing Lead", "Sales Director"].sample
    end
  end
end

stages = Deal.stages.keys
titles = [
  "Annual CRM rollout",
  "Q3 automation package",
  "Lead enrichment migration",
  "Sales enablement suite",
  "Customer success dashboard",
  "Retention analytics upgrade",
  "RevOps rebuild",
  "Data sync integration",
]

puts "Seeding deals..."
25.times do
  company = companies.sample

  deal = user.deals.create!(
    company: company,
    contact: contacts.select { |c| c.company_id == company.id }.sample,
    title: titles.sample,
    value: rand(2000..25000),
    stage: stages.sample,
    expected_close_on: rand(-5..14).days.from_now.to_date,
    follow_up_on: rand(-7..10).days.from_now.to_date,
  )

  rand(1..3).times do
    deal.deal_notes.create!(
      body: [
        "Client wants revised pricing by Friday.",
        "Strong buying intent after demo.",
        "Waiting on legal review.",
        "Asked for stakeholder rollout plan.",
        "Budget approved verbally.",
      ].sample,
    )
  end
end

puts "Done."
puts "Demo login: demo@crm.com / password123"
