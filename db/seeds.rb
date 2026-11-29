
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
  role: :normal_user
)

