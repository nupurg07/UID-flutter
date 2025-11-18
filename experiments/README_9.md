# Experiment 9: REST API Integration

## Objective
- Fetch data from a REST API
- Display the fetched data in a meaningful way in the UI

## Description
This experiment demonstrates how to fetch data from a REST API (JSONPlaceholder) and display it in a Flutter application with proper error handling and loading states.

## Code Location
`experiments/experiment_9_rest_api.dart`

## How to Run
Launch the app and select "Experiment 9" from the home screen.

**Note**: Requires internet connection to fetch data from the API.

## Output Screenshots

### Loading State
![Loading](screenshots/experiment_9_loading.png)

*Note: Add your screenshot here showing the loading indicator*

### Posts List
![Posts List](screenshots/experiment_9_posts.png)

*Note: Add your screenshot here showing the list of posts fetched from API*

### User Information Dialog
![User Info](screenshots/experiment_9_user.png)

*Note: Add your screenshot here showing the user information dialog*

### Error State
![Error](screenshots/experiment_9_error.png)

*Note: Add your screenshot here showing error handling when API fails*

## Key Concepts Demonstrated
1. **HTTP Package**: Making HTTP requests
2. **async/await**: Handling asynchronous operations
3. **JSON Parsing**: Parsing JSON response data
4. **FutureBuilder**: Building UI based on future data
5. **Loading States**: Showing loading indicators
6. **Error Handling**: Handling API errors gracefully
7. **List Display**: Displaying data in ListView
8. **API Integration**: Connecting to external REST APIs

## API Used
- **JSONPlaceholder**: https://jsonplaceholder.typicode.com
  - Posts endpoint: `/posts`
  - Users endpoint: `/users/{id}`

