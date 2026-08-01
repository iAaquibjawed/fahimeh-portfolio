# frozen_string_literal: true

# Optional: set your staff headshot URL (open the UEL profile, right‑click the photo → Copy Image Address):
#   PROFILE_PHOTO_URL="https://..." bin/rails db:seed

Profile.destroy_all

profile = Profile.create!(
  slug: "fahimeh-jafari",
  full_name: "Dr Fahimeh Jafari",
  title: "Senior Lecturer",
  department: "Department of Engineering & Computing, School of Architecture, Computing and Engineering",
  photo_url: ENV["PROFILE_PHOTO_URL"].presence,
  email: "F.Jafari@uel.ac.uk",
  phone: "020 8223 7743",
  office: "EB.1.89",
  institution_name: "University of East London",
  institution_url: "https://www.uel.ac.uk",
  publications_url: "https://uel-repository.worktribe.com/person/405893/fahimeh-jafari/outputs",
  msc_course_label: "MSc Internet of Things (IoT)",
  msc_course_url: "https://www.uel.ac.uk/postgraduate/courses/msc-internet-things",
  overview: <<~TEXT.strip,
    Fahimeh Jafari received her PhD in Electronic and Computer Systems from the KTH Royal Institute of Technology, Stockholm, Sweden, in 2015. She worked on the analysis and management of communication in On-Chip Networks to find out if the design of communication networks between devices on a chip can meet the criteria of real-time applications. The research progressed to providing a Design Optimisation Tool for NoC designers to provide effective guarantees of real-time performance for applications with different priorities via intelligent sharing of resources.

    In 2015, she joined, as a Post-Doctoral Teaching Fellow, the Department of Mathematics and Computer Science, Liverpool Hope University and, in less than one year, became a Lecturer at Liverpool Hope University and received the Postgraduate Certificate in Higher Education (PGCHE) and Fellowship of the Higher Education Academy (FHEA). In 2016, Fahimeh moved to UEL as a Lecturer and later became a Senior Lecturer and Programme Leader for MSc Computer Science. She is currently the Postgraduate Research Lead for Computer Science and Digital Technology and the Year Tutor for MSc Computer Science. She is supervising several BSc, MSc, and PhD students in the subject of Data Communication, Big Data and Machine learning.
  TEXT
  research_summary: <<~TEXT.strip,
    Dr Fahimeh Jafari received her PhD in Electronic and Computer Systems from the KTH Royal Institute of Technology, Stockholm, Sweden, in 2015. In 2016, Dr Jafari started at UEL as a lecturer and later became a Senior Lecturer and Programme Leader for MSc Computer Science. She is currently the Postgraduate Research Lead for Computer Science and Digital Technology and the Year Tutor for MSc Computer Science.

    She is supervising a number of BSc, MSc, and PhD students in the subject of Data Communication, Big Data and Machine learning.
  TEXT
  current_research: <<~TEXT.strip
    Fahimeh has more than 10 years of experience in teaching, research, supervision of students and collaboration with research groups, projects, and companies such as Techbuyer, Intel, DPFE, and Ericsson. She has published over 20 papers in international conferences and journals in the areas of Data Communication & Networking, AI & Machine learning, and Optimisation. She has served on a number of technical program committees of international conferences, such as ICIME, NoCArc, MES, and NOC. She has been an active reviewer for a number of conferences/journals such as JPDC and Recent Patents on Computer Science.

    Her current research interests include:
  TEXT
)

[
  "Big Data Analytics",
  "Artificial Intelligence and Machine Learning",
  "Interconnection Networks",
  "Performance Evaluation",
  "Distributed Systems",
  "Analytical Modelling",
  "Optimisation Theory"
].each_with_index do |name, i|
  profile.research_interests.create!(name: name, position: i)
end

[
  { period: "Jan 2019 – Dec 2020", description: "Academic Support in Knowledge Transfer Partnership (KTP) with TechBuyer, Innovate UK" },
  { period: "June 2018 – Oct 2018", description: "UEL Funded Research Internship, \"Reducing the Classification Error in Datasets with Similar Patterns\"" }
].each_with_index do |row, i|
  profile.fundings.create!(period: row[:period], description: row[:description], position: i)
end

[
  "CN7031 Big Data Analytics",
  "CN7030 Machine Learning on Big Data",
  "CN6022 Big Data Infrastructure & Manipulation",
  "CN5002 Data Communications and Networks",
  "CN5005 Data Structures and Algorithms",
  "Final year project supervision",
  "MSc dissertation supervision"
].each_with_index do |label, i|
  profile.teaching_modules.create!(label: label, position: i)
end

[
  {
    title: "Research publications & outputs",
    excerpt: "Browse papers and outputs in the UEL research repository (Data Communication, AI & ML, optimisation, and more).",
    link_url: "https://uel-repository.worktribe.com/person/405893/fahimeh-jafari/outputs",
    published_on: Date.new(2024, 9, 1),
    position: 0
  },
  {
    title: "Official UEL staff profile",
    excerpt: "Role, biography, modules, funding, and full academic overview on the University of East London website.",
    link_url: "https://www.uel.ac.uk/about-uel/staff/fahimeh-jafari",
    published_on: Date.new(2024, 6, 15),
    position: 1
  },
  {
    title: "UEL research repository — researcher page",
    excerpt: "Researcher profile and linked outputs on the institutional repository.",
    link_url: "https://repository.uel.ac.uk/researcher/81468/dr-fahimeh-jafari",
    published_on: Date.new(2023, 3, 10),
    position: 2
  }
].each do |row|
  profile.blog_entries.create!(row)
end

puts "Seeded profile for #{profile.full_name}"
