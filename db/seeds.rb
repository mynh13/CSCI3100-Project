
UGym = Facility.create!(
  name: "University Gym"
)
YIA = Facility.create!(
  name: "YIA"
)
Lady_shaw = Facility.create!(
  name: "lady_shaw"
)
MMW = Facility.create!(
  name: "mmw"
)
Science_centre = Facility.create!(
  name: "science_centre"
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
  email: "MMW@example.com",
  username: "staff4",
  password: "MMWpassword123",
  role: :staff,
  facility: MMW
)
User.create!(
  email: "lsb@example.com",
  username: "staff5",
  password: "lsbpassword123",
  role: :staff,
  facility: Lady_shaw
)
User.create!(
  email: "scienceCentre@example.com",
  username: "staff6",
  password: "scienceCentrepassword123",
  role: :staff,
  facility: Science_centre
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
electronics = Category.create!(
  name: "electronics"
)
clothing = Category.create!(
  name: "clothing"
)
water_bottle = Category.create!(
  name: "water_bottle"
)
umbrella = Category.create!(
  name: "umbrella"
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

item2 = LostItem.new(
        name: "Blue wallet",
        description: "Have credit card and lot of money inside, found at the entrance",
        status: :available,
        found_date: Date.new(2026, 12, 2),
        facility: Lady_shaw,
        category: wallet
      )
item2.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "blue_wallet.jpg")),
  filename: "blue_wallet.jpg",
  content_type: "image/jpeg"
)
item2.save!

item3 = LostItem.new(
        name: "Iphone 18",
        description: "found in LT1",
        status: :available,
        found_date: Date.new(2026, 11, 30),
        facility: Lady_shaw,
        category: electronics
      )
item3.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item3.save!

item4 = LostItem.new(
        name: "Blue Towel",
        description: "found at the girl's changing room",
        status: :available,
        found_date: Date.new(2026, 12, 1),
        facility: UGym,
        category: clothing
      )
item4.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item4.save!

item5 = LostItem.new(
        name: "glass water bottle",
        description: "found at the tennis court",
        status: :available,
        found_date: Date.new(2026, 12, 3),
        facility: UGym,
        category: water_bottle
      )
item5.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item5.save!

item6 = LostItem.new(
        name: "black short umbrella",
        description: "found at LT1",
        status: :available,
        found_date: Date.new(2026, 12, 2),
        facility: MMW,
        category: umbrella
      )
item6.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item6.save!

item7 = LostItem.new(
        name: "black long umbrella",
        description: "found at LT1",
        status: :available,
        found_date: Date.new(2026, 12, 2),
        facility: MMW,
        category: umbrella
      )
item7.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item7.save!

item8 = LostItem.new(
        name: "black short umbrella",
        description: "found at LT1",
        status: :available,
        found_date: Date.new(2026, 12, 2),
        facility: Science_centre,
        category: umbrella
      )
item8.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item8.save!

item9 = LostItem.new(
        name: "black short umbrella",
        description: "found at LT5",
        status: :available,
        found_date: Date.new(2026, 12, 2),
        facility: Lady_shaw,
        category: umbrella
      )
item9.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item9.save!

item10 = LostItem.new(
        name: "laptop",
        description: "lenovo",
        status: :available,
        found_date: Date.new(2026, 12, 1),
        facility: MMW,
        category: electronics
      )
item10.photo.attach(
  io: File.open(Rails.root.join("db", "seed_images", "example.jpg")),
  filename: "example.jpg",
  content_type: "image/jpeg"
)
item10.save!