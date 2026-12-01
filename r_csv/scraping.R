# Load the web scraping package
library(rvest)

# Specify the historical Wikipedia page
url <- "https://en.wikipedia.org/w/index.php?title=Comma-separated_values&oldid=1190162994"

# Read the HTML content of the webpage
webpage <- read_html(url)

# Extract all HTML tables
tables <- webpage |>
  html_elements("table") |>
  html_table(convert = FALSE)

# Display the column names of all tables
#print(lapply(tables, names))

# Select the table containing the car dataset
cars <- tables[[2]]

# Display the extracted dataset
print(cars)

# Save the car dataset as a CSV file
write.csv(cars, "cars.csv", row.names = FALSE)