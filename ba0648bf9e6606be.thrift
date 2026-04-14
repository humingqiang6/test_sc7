namespace java com.example.service
namespace py example_service

service UserService {
    /**
     * Get user by ID
     */
    User getUser(1: i64 userId)
    
    /**
     * Create a new user
     */
    i64 createUser(1: User user)
    
    /**
     * Update an existing user
     */
    bool updateUser(1: User user)
    
    /**
     * Delete user by ID
     */
    bool deleteUser(1: i64 userId)
    
    /**
     * List users with pagination
     */
    list<User> listUsers(1: i32 offset, 2: i32 limit)
    
    /**
     * Search users by name
     */
    list<User> searchUsers(1: string query)
}

struct User {
    1: i64 id,
    2: string name,
    3: string email,
    4: i32 age,
    5: bool active,
    6: map<string, string> metadata
}

exception UserNotFoundException {
    1: string message,
    2: i64 userId
}

exception ValidationException {
    1: string message,
    2: map<string, string> fieldErrors
}
