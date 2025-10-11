class FileUploadManager {
    constructor() {
        this.isDragOver = false;
        this.uploadArea = document.getElementById('uploadArea');
        this.fileInput = document.getElementById('fileInput');
        this.uploadBtn = document.getElementById('uploadBtn');
        
        this.setupEventListeners();
    }

    setupEventListeners() {
        // File input change
        this.fileInput.addEventListener('change', (e) => {
            const file = e.target.files[0];
            if (file) {
                this.handleFile(file);
            }
        });

        // Upload button click
        this.uploadBtn.addEventListener('click', (e) => {
            e.stopPropagation();
            this.fileInput.click();
        });

        // Upload area click
        this.uploadArea.addEventListener('click', () => {
            this.fileInput.click();
        });

        // Drag and drop events
        this.uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            this.isDragOver = true;
            this.uploadArea.classList.add('dragover');
        });

        this.uploadArea.addEventListener('dragleave', (e) => {
            e.preventDefault();
            this.isDragOver = false;
            this.uploadArea.classList.remove('dragover');
        });

        this.uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            this.isDragOver = false;
            this.uploadArea.classList.remove('dragover');
            
            const files = e.dataTransfer.files;
            if (files.length > 0) {
                this.handleFile(files[0]);
            }
        });
    }

    validateFile(file) {
        if (!file.type.startsWith('image/')) {
            throw new Error('Please select a valid image file');
        }

        if (file.size > 10 * 1024 * 1024) {
            throw new Error('Image size too large. Please select an image under 10MB');
        }

        return true;
    }

    async resizeImage(file, maxWidth = 1600, maxHeight = 1600, quality = 0.82) {
        return new Promise((resolve) => {
            try {
                const img = new Image();
                img.onload = () => {
                    let { width, height } = img;
                    const ratio = Math.min(maxWidth / width, maxHeight / height, 1);
                    const targetWidth = Math.round(width * ratio);
                    const targetHeight = Math.round(height * ratio);

                    const canvas = document.createElement('canvas');
                    canvas.width = targetWidth;
                    canvas.height = targetHeight;
                    const ctx = canvas.getContext('2d');
                    ctx.drawImage(img, 0, 0, targetWidth, targetHeight);

                    canvas.toBlob((blob) => {
                        if (!blob) return resolve(file);
                        const optimized = new File([blob], file.name.replace(/\.(png|jpg|jpeg|webp)$/i, '.jpg'), { type: 'image/jpeg' });
                        resolve(optimized);
                    }, 'image/jpeg', quality);
                };
                img.onerror = () => resolve(file);
                img.src = URL.createObjectURL(file);
            } catch (_) {
                resolve(file);
            }
        });
    }

    async processFile(file) {
        this.validateFile(file);
        const optimizedFile = await this.resizeImage(file);
        return optimizedFile || file;
    }

    async handleFile(file) {
        try {
            const processedFile = await this.processFile(file);
            if (window.app) {
                window.app.handleFileSelect(processedFile);
            }
        } catch (error) {
            console.error('Error processing file:', error);
            if (window.notificationManager) {
                window.notificationManager.show(error.message, 'error');
            }
        }
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    window.fileUploadManager = new FileUploadManager();
});
