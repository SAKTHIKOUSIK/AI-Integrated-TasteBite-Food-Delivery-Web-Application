class CameraManager {
    constructor() {
        this.isCameraOpen = false;
        this.isCapturing = false;
        this.video = document.getElementById('cameraVideo');
        this.cameraModal = document.getElementById('cameraModal');
        this.cameraBtn = document.getElementById('cameraBtn');
        this.cameraBtnText = document.getElementById('cameraBtnText');
        this.captureBtn = document.getElementById('captureBtn');
        this.closeCameraBtn = document.getElementById('closeCameraBtn');
        this.stream = null;
        this.isMobile = /Android|webOS|iPhone|iPad|iPod|BlackBerry|IEMobile|Opera Mini/i.test(navigator.userAgent);
        
        this.setupEventListeners();
        this.updateCameraButtonText();
    }

    setupEventListeners() {
        this.cameraBtn.addEventListener('click', () => {
            if (!this.isCameraOpen) {
                this.openCamera();
            }
        });

        this.captureBtn.addEventListener('click', () => {
            this.capturePhoto();
        });

        this.closeCameraBtn.addEventListener('click', () => {
            this.closeCamera();
        });

        // Close camera when clicking outside the video
        this.cameraModal.addEventListener('click', (e) => {
            if (e.target === this.cameraModal) {
                this.closeCamera();
            }
        });
    }

    updateCameraButtonText() {
        if (this.cameraBtnText) {
            this.cameraBtnText.textContent = this.isMobile ? 'Take Photo' : 'Open Camera';
        }
    }

    async openCamera() {
        try {
            this.stream = await navigator.mediaDevices.getUserMedia({
                video: {
                    facingMode: 'environment', // Use back camera on mobile
                    width: { ideal: 1280 },
                    height: { ideal: 720 }
                }
            });
            
            this.video.srcObject = this.stream;
            this.isCameraOpen = true;
            this.cameraModal.style.display = 'flex';
            this.cameraBtn.disabled = true;
            this.updateCameraButtonText();
        } catch (error) {
            console.error('Error accessing camera:', error);
            if (window.notificationManager) {
                window.notificationManager.show('Camera access denied or not available', 'error');
            }
        }
    }

    closeCamera() {
        if (this.stream) {
            this.stream.getTracks().forEach(track => track.stop());
            this.stream = null;
        }
        this.isCameraOpen = false;
        this.isCapturing = false;
        this.cameraModal.style.display = 'none';
        this.cameraBtn.disabled = false;
        this.updateCameraButtonText();
    }

    capturePhoto() {
        if (!this.video || !this.video.videoWidth || !this.video.videoHeight) {
            return null;
        }

        this.isCapturing = true;
        this.captureBtn.disabled = true;
        
        const canvas = document.createElement('canvas');
        const context = canvas.getContext('2d');
        
        canvas.width = this.video.videoWidth;
        canvas.height = this.video.videoHeight;
        
        context.drawImage(this.video, 0, 0);
        
        canvas.toBlob((blob) => {
            if (blob) {
                const file = new File([blob], 'captured-photo.jpg', { type: 'image/jpeg' });
                if (window.app) {
                    window.app.handleCameraCapture(file);
                }
            }
            this.isCapturing = false;
            this.captureBtn.disabled = false;
            this.closeCamera();
        }, 'image/jpeg', 0.8);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    window.cameraManager = new CameraManager();
});
