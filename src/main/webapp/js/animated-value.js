class AnimatedValue {
    constructor(element, start, end, duration, suffix = '', delay = 0) {
        this.element = element;
        this.start = start;
        this.end = end;
        this.duration = duration;
        this.suffix = suffix;
        this.delay = delay;
        this.value = start;
        this.animationId = null;
    }

    startAnimation() {
        const startTime = performance.now();
        const range = this.end - this.start;
        
        const updateValue = (currentTime) => {
            const elapsed = currentTime - startTime - this.delay;
            const progress = Math.min(Math.max(elapsed / this.duration, 0), 1);
            
            // Easing function for smooth animation
            const easeOutQuart = 1 - Math.pow(1 - progress, 4);
            const current = this.start + (range * easeOutQuart);
            
            this.value = Math.round(current);
            this.element.textContent = this.value + this.suffix;
            
            if (progress < 1) {
                this.animationId = requestAnimationFrame(updateValue);
            }
        };
        
        const timeoutId = setTimeout(() => {
            this.animationId = requestAnimationFrame(updateValue);
        }, this.delay);
        
        return () => {
            clearTimeout(timeoutId);
            if (this.animationId) {
                cancelAnimationFrame(this.animationId);
            }
        };
    }

    static animate(element, start, end, duration, suffix = '', delay = 0) {
        const animatedValue = new AnimatedValue(element, start, end, duration, suffix, delay);
        return animatedValue.startAnimation();
    }
}

// Utility function for easy use
window.animateValue = (element, start, end, duration, suffix = '', delay = 0) => {
    return AnimatedValue.animate(element, start, end, duration, suffix, delay);
};
