import requests  # library to make API requests

# URL of the API
url = "https://jsonplaceholder.typicode.com/todos/1"

# Make a GET request to the API
response = requests.get(url)

# Convert response to JSON
data = response.json()

# Print the result
print("Fetched data from API:")
print(data)