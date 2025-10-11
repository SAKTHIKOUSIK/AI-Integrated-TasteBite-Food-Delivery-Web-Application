class CaloriesAIApp {
    constructor() {
        this.previewImage = null;
        this.nutritionData = null;
        this.isLoading = false;
        this.error = null;
        
        // DOM elements
        this.resultsSection = document.getElementById('resultsSection');
        this.imagePreview = document.getElementById('imagePreview');
        this.previewImageElement = document.getElementById('previewImage');
        this.loadingIndicator = document.getElementById('loadingIndicator');
        this.nutritionResults = document.getElementById('nutritionResults');
        this.nutritionCards = document.getElementById('nutritionCards');
        this.foodItemsList = document.getElementById('foodItemsList');
        this.foodItemsGrid = document.getElementById('foodItemsGrid');
        this.closeResults = document.getElementById('closeResults');
        
        this.setupEventListeners();
    }

    setupEventListeners() {
        this.closeResults.addEventListener('click', () => {
            this.handleCloseResults();
        });
    }

    async handleFileSelect(file) {
        try {
            // Show preview
            const reader = new FileReader();
            reader.onload = (e) => {
                this.previewImage = e.target.result;
                this.showImagePreview();
            };
            reader.readAsDataURL(file);

            // Analyze nutrition
            await this.analyzeNutrition(file);
        } catch (error) {
            console.error('Error analyzing file:', error);
            if (window.notificationManager) {
                window.notificationManager.show(error.message || 'Error analyzing image. Please try again.', 'error');
            }
        }
    }

    async handleCameraCapture(file) {
        try {
            // Show preview
            const reader = new FileReader();
            reader.onload = (e) => {
                this.previewImage = e.target.result;
                this.showImagePreview();
            };
            reader.readAsDataURL(file);

            // Analyze nutrition
            await this.analyzeNutrition(file);
        } catch (error) {
            console.error('Error analyzing captured photo:', error);
            if (window.notificationManager) {
                window.notificationManager.show(error.message || 'Error analyzing captured photo. Please try again.', 'error');
            }
        }
    }

    async analyzeNutrition(file) {
        try {
            this.isLoading = true;
            this.showLoading();
            
            const result = await window.nutritionAnalysisManager.analyzeNutrition(file);
            this.nutritionData = result;
            this.isLoading = false;
            this.showResults();
        } catch (error) {
            this.isLoading = false;
            this.error = error.message;
            if (window.notificationManager) {
                window.notificationManager.show(this.error, 'error');
            }
        }
    }

    showImagePreview() {
        if (this.previewImage) {
            this.previewImageElement.src = this.previewImage;
            this.imagePreview.style.display = 'block';
        }
    }

    showLoading() {
        this.resultsSection.style.display = 'block';
        this.loadingIndicator.style.display = 'block';
        this.nutritionResults.style.display = 'none';
        
        // Scroll to results
        setTimeout(() => {
            this.resultsSection.scrollIntoView({ 
                behavior: 'smooth', 
                block: 'start' 
            });
        }, 100);
    }

    showResults() {
        this.loadingIndicator.style.display = 'none';
        this.nutritionResults.style.display = 'block';
        this.renderNutritionCards();
        this.renderFoodItems();
    }

    renderNutritionCards() {
        if (!this.nutritionData || !this.nutritionData.total) return;

        const { total } = this.nutritionData;
        
        this.nutritionCards.innerHTML = `
            <div class="nutrition-card protein">
                <div class="card-icon">
                    <i class="fas fa-dumbbell"></i>
                </div>
                <div class="card-content">
                    <h3>Protein</h3>
                    <div class="value">
                        <span class="animated-value" data-start="0" data-end="${total.protein || 0}" data-suffix="g">0g</span>
                    </div>
                </div>
            </div>
            <div class="nutrition-card carbs">
                <div class="card-icon">
                    <i class="fas fa-bread-slice"></i>
                </div>
                <div class="card-content">
                    <h3>Carbs</h3>
                    <div class="value">
                        <span class="animated-value" data-start="0" data-end="${total.carbs || 0}" data-suffix="g">0g</span>
                    </div>
                </div>
            </div>
            <div class="nutrition-card fat">
                <div class="card-icon">
                    <i class="fas fa-seedling"></i>
                </div>
                <div class="card-content">
                    <h3>Fat</h3>
                    <div class="value">
                        <span class="animated-value" data-start="0" data-end="${total.fat || 0}" data-suffix="g">0g</span>
                    </div>
                </div>
            </div>
            ${total.calories ? `
            <div class="nutrition-card calories">
                <div class="card-icon">
                    <i class="fas fa-fire"></i>
                </div>
                <div class="card-content">
                    <h3>Calories</h3>
                    <div class="value">
                        <span class="animated-value" data-start="0" data-end="${total.calories}" data-suffix=" kcal">0 kcal</span>
                    </div>
                </div>
            </div>
            ` : ''}
        `;

        // Animate the values
        this.animateNutritionValues();
    }

    animateNutritionValues() {
        const animatedElements = this.nutritionCards.querySelectorAll('.animated-value');
        animatedElements.forEach((element, index) => {
            const start = parseInt(element.dataset.start);
            const end = parseInt(element.dataset.end);
            const suffix = element.dataset.suffix || '';
            const delay = index * 200;
            
            setTimeout(() => {
                window.animateValue(element, start, end, 1000, suffix, 0);
            }, delay);
        });
    }

    renderFoodItems() {
        if (!this.nutritionData || !this.nutritionData.food || this.nutritionData.food.length === 0) {
            this.foodItemsList.style.display = 'none';
            return;
        }

        this.foodItemsList.style.display = 'block';
        
        this.foodItemsGrid.innerHTML = this.nutritionData.food.map((item, index) => `
            <div class="food-item" style="animation-delay: ${index * 0.1}s">
                <div class="food-item-header">
                    <h4>${item.name || 'Unknown Food'}</h4>
                    <span class="quantity">${item.quantity || '1 serving'}</span>
                </div>
                <div class="food-item-nutrition">
                    <div class="nutrition-item">
                        <span class="label">Calories:</span>
                        <span class="value">${item.calories || 0} kcal</span>
                    </div>
                    <div class="nutrition-item">
                        <span class="label">Protein:</span>
                        <span class="value">${item.protein || 0}g</span>
                    </div>
                    <div class="nutrition-item">
                        <span class="label">Carbs:</span>
                        <span class="value">${item.carbs || 0}g</span>
                    </div>
                    <div class="nutrition-item">
                        <span class="label">Fat:</span>
                        <span class="value">${item.fat || 0}g</span>
                    </div>
                </div>
            </div>
        `).join('');
    }

    handleCloseResults() {
        this.resetAnalysis();
        this.previewImage = null;
        this.imagePreview.style.display = 'none';
        this.resultsSection.style.display = 'none';
    }

    resetAnalysis() {
        this.nutritionData = null;
        this.error = null;
        this.isLoading = false;
        window.nutritionAnalysisManager.resetAnalysis();
    }
}

// Initialize app when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    window.app = new CaloriesAIApp();
});
