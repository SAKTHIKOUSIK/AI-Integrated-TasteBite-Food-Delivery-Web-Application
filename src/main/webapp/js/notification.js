class NotificationManager {
    constructor() {
        this.container = document.getElementById('notificationContainer');
        this.notifications = [];
    }

    show(message, type = 'info', duration = 3000) {
        const id = Date.now() + Math.random();
        const notification = { id, message, type };
        
        this.notifications.push(notification);
        this.render();
        
        setTimeout(() => {
            this.remove(id);
        }, duration);
    }

    remove(id) {
        this.notifications = this.notifications.filter(n => n.id !== id);
        this.render();
    }

    render() {
        if (this.notifications.length === 0) {
            this.container.innerHTML = '';
            return;
        }

        this.container.innerHTML = this.notifications.map(notification => `
            <div class="notification ${notification.type}">
                <div class="notification-content">
                    <i class="fas fa-${notification.type === 'error' ? 'exclamation-circle' : 'info-circle'}"></i>
                    <span>${notification.message}</span>
                </div>
            </div>
        `).join('');
    }
}

// Create global instance
window.notificationManager = new NotificationManager();
