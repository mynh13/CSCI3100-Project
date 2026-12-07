
UGym = Facility.create!(
  name: "University Gym"
)

YIA = Facility.create!(
  name: "YIA"
)

User.create!(
  email: "admin@example.com",
  username: "admin",
  password: "adminpassword123",
  role: :admin
)

User.create!(
  email: "UGym1@example.com",
  username: "staff1",
  password: "UGym1password123",
  role: :staff,
  facility: UGym
)
User.create!(
  email: "UGym2@example.com",
  username: "staff2",
  password: "UGym2password123",
  role: :staff,
  facility: UGym
)
User.create!(
  email: "YIA@example.com",
  username: "staff3",
  password: "YIApassword123",
  role: :staff,
  facility: YIA
)

User.create!(
  email: "alice@example.com",
  username: "alice",
  password: "alicepassword123",
  role: :normal_user
)
User.create!(
  email: "bob@example.com",
  username: "bob",
  password: "bobpassword123",
  contact_number: "12345678",
  role: :normal_user
)

wallet = Category.create!(
  name: "wallet"
)

item1 = LostItem.new(
        name: "Brown wallet",
        description: "Have $100 inside, found at the boy's changing room",
        status: :available,
        found_date: Date.new(2026, 12, 1),
        facility: UGym,
        category: wallet
      )
item1.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "wallet.jpg")),
  filename: "wallet.jpg",
  content_type: "image/jpeg"
)
item1.save!

