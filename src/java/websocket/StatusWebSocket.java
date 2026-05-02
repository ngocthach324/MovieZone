package websocket;

import dao.UserDao;
import model.User;
import jakarta.websocket.*;
import jakarta.websocket.server.ServerEndpoint;
import java.io.IOException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@ServerEndpoint("/status-ws")
public class StatusWebSocket {

    // Lưu trữ tất cả các kết nối đang hoạt động: Map<UserId, Session>
    private static final Map<Integer, Session> clients = new ConcurrentHashMap<>();

    @OnOpen
    public void onOpen(Session session) {
        // Chúng ta sẽ nhận UserId qua tham số query hoặc gửi sau khi mở
        System.out.println("WebSocket opened: " + session.getId());
    }

    @OnMessage
    public void onMessage(String message, Session session) {
        // Khi client gửi tin nhắn định danh: "ID:11"
        if (message.startsWith("ID:")) {
            try {
                int userId = Integer.parseInt(message.substring(3));
                clients.put(userId, session);
                session.getUserProperties().put("userId", userId);
                
                // Cập nhật Database sang Online ngay lập tức
                new UserDao().updateUserStatus(userId, "Online");
                System.out.println("User " + userId + " is now Online via WebSocket.");
                
                // Thông báo cho tất cả các trang khác (bao gồm Admin) biết để cập nhật giao diện
                broadcastStatusUpdate(userId, "Online");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @OnClose
    public void onClose(Session session) {
        Integer userId = (Integer) session.getUserProperties().get("userId");
        if (userId != null) {
            clients.remove(userId);
            // Cập nhật Database sang Offline ngay lập tức khi tắt tab
            new UserDao().updateUserStatus(userId, "Offline");
            System.out.println("User " + userId + " is now Offline via WebSocket.");
            
            // Thông báo cho Admin biết để cập nhật giao diện
            broadcastStatusUpdate(userId, "Offline");
        }
    }

    // Hàm gửi thông báo tới tất cả mọi người đang kết nối
    private void broadcastStatusUpdate(int userId, String status) {
        String msg = "STATUS_UPDATE:" + userId + ":" + status;
        for (Session s : clients.values()) {
            if (s.isOpen()) {
                try {
                    s.getBasicRemote().sendText(msg);
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    @OnError
    public void onError(Session session, Throwable throwable) {
        System.err.println("WebSocket error for session " + session.getId() + ": " + throwable.getMessage());
    }

    // Hàm tĩnh để Admin gọi khi muốn "đá" người dùng
    public static void sendKickCommand(int userId) {
        Session session = clients.get(userId);
        if (session != null && session.isOpen()) {
            try {
                session.getBasicRemote().sendText("KICK_OUT");
                System.out.println("Sent KICK_OUT command to User " + userId);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    // Hàm tĩnh để Admin gọi khi muốn báo hiệu đã mở khóa
    public static void sendUnbanCommand(int userId) {
        Session session = clients.get(userId);
        if (session != null && session.isOpen()) {
            try {
                session.getBasicRemote().sendText("UNBAN_NOW");
                System.out.println("Sent UNBAN_NOW command to User " + userId);
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
}
