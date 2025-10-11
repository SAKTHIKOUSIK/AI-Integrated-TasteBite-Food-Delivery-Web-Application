class NutritionAnalysisManager {
    constructor() {
        this.isLoading = false;
        this.nutritionData = null;
        this.error = null;
    }

    normalizeApiResponse(raw) {
        try {
            // Case 1: Expected root object
            if (raw && raw.status === 'success' && Array.isArray(raw.food)) {
                const total = raw.total || this.computeTotals(raw.food);
                return { status: 'success', food: raw.food, total };
            }

            // Case 2: Array-wrapped with output
            if (Array.isArray(raw) && raw.length > 0) {
                const first = raw[0];
                if (first && first.output) {
                    const out = first.output;
                    if (out.status === 'success' && Array.isArray(out.food)) {
                        const total = out.total || this.computeTotals(out.food);
                        return { status: 'success', food: out.food, total };
                    }
                }
                // Sometimes array contains the object directly
                if (first && first.status === 'success' && Array.isArray(first.food)) {
                    const total = first.total || this.computeTotals(first.food);
                    return { status: 'success', food: first.food, total };
                }
            }

            // Case 3: Wrapped under data/output keys
            const maybe = raw && (raw.output || raw.data || raw.result);
            if (maybe && maybe.status === 'success' && Array.isArray(maybe.food)) {
                const total = maybe.total || this.computeTotals(maybe.food);
                return { status: 'success', food: maybe.food, total };
            }

            return null;
        } catch (_) {
            return null;
        }
    }

    computeTotals(foodItems) {
        const totals = { calories: 0, protein: 0, carbs: 0, fat: 0 };
        if (!Array.isArray(foodItems)) return totals;
        for (const item of foodItems) {
            totals.calories += this.coerceNumber(item && item.calories);
            totals.protein += this.coerceNumber(item && item.protein);
            totals.carbs += this.coerceNumber(item && item.carbs);
            totals.fat += this.coerceNumber(item && item.fat);
        }
        // Round to one decimal for macros
        totals.calories = Math.round(totals.calories);
        totals.protein = Math.round(totals.protein * 10) / 10;
        totals.carbs = Math.round(totals.carbs * 10) / 10;
        totals.fat = Math.round(totals.fat * 10) / 10;
        return totals;
    }

    coerceNumber(value) {
        if (typeof value === 'number') return value;
        if (typeof value === 'string') {
            const num = Number(value.replace(/[^0-9.+-]/g, ''));
            return isNaN(num) ? 0 : num;
        }
        return 0;
    }

    async analyzeNutrition(file) {
        this.isLoading = true;
        this.error = null;

        const attemptRequest = async (attempt) => {
            const controller = (typeof AbortController !== 'undefined') ? new AbortController() : { abort: () => {}, signal: undefined };
            const timeoutMs = 30000 + (attempt * 5000);
            const timeoutId = setTimeout(() => controller.abort(), timeoutMs);
            
            try {
                const formData = new FormData();
                formData.append('image', file);

                const response = await fetch('https://kousikai.app.n8n.cloud/webhook/meal-ai', {
                    method: 'POST',
                    headers: {
                        'Accept': 'application/json'
                    },
                    body: formData,
                    signal: controller.signal
                });

                const responseText = await response.text();
                if (!response.ok) {
                    try {
                        const maybeJson = JSON.parse(responseText);
                        const msg = typeof maybeJson === 'string' ? maybeJson : (maybeJson.message || maybeJson.error || JSON.stringify(maybeJson));
                        const hint = (response.status === 413)
                            ? 'Image too large. Try a smaller/clearer photo.'
                            : (response.status === 429)
                                ? 'Server busy. Please wait a moment.'
                                : (response.status >= 500)
                                    ? 'Server error. Will retry automatically.'
                                    : '';
                        throw new Error(`API ${response.status}: ${msg}${hint ? ` — ${hint}` : ''}`);
                    } catch (_) {
                        throw new Error(`API ${response.status}: ${response.statusText}${responseText ? ` — ${responseText}` : ''}`);
                    }
                }

                let data;
                try {
                    data = JSON.parse(responseText);
                } catch (e) {
                    throw new Error('Invalid JSON response from API');
                }

                const normalized = this.normalizeApiResponse(data);
                if (normalized) return normalized;

                const snippet = typeof responseText === 'string' ? responseText.slice(0, 300) : '';
                throw new Error(`Unexpected response format from API: ${snippet}`);
            } catch (error) {
                if (error.name === 'AbortError') {
                    throw new Error('Request timed out. The server took too long to respond.');
                }
                throw error;
            } finally {
                clearTimeout(timeoutId);
            }
        };

        // Retry with exponential backoff on network/5xx/timeouts
        const maxRetries = 2;
        for (let attempt = 0; attempt <= maxRetries; attempt++) {
            try {
                const result = await attemptRequest(attempt);
                this.nutritionData = result;
                this.isLoading = false;
                return result;
            } catch (err) {
                const isTimeout = /timed out/i.test(err.message);
                const isServer = /server error|api 5\d{2}/i.test(err.message);
                const isNetwork = err.name === 'TypeError' || /Failed to fetch|NetworkError/i.test(err.message);
                const shouldRetry = attempt < maxRetries && (isTimeout || isServer || isNetwork);
                
                if (shouldRetry) {
                    const delay = Math.min(2000 * Math.pow(2, attempt), 6000);
                    await new Promise(r => setTimeout(r, delay));
                    continue;
                }
                
                this.error = err.message;
                this.isLoading = false;
                throw err;
            }
        }
    }

    resetAnalysis() {
        this.nutritionData = null;
        this.error = null;
        this.isLoading = false;
    }
}

// Create global instance
window.nutritionAnalysisManager = new NutritionAnalysisManager();
