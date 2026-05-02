package service;

import dao.UserDao;
import model.User;

public class UserService {

    private UserDao userDao = new UserDao();

    // LOGIN
    public User login(String email, String password) {
        return userDao.login(email, password);
    }

    // REGISTER (FIXED)
    public boolean register(String username, String email, String password, String repassword) {

        // 1. check confirm password
        if (!password.equals(repassword)) {
            return false;
        }

        // 2. check email tồn tại
        User existingUser = userDao.getUserByEmail(email);
        if (existingUser != null) {
            return false;
        }

        // 3. insert DB
        return userDao.insertUser(username, email, password);
    }

    public User getUserById(int id) {
        return userDao.getUserById(id);
    }
}
