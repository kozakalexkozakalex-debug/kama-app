// frontend/app.js

// 1. Повідомляємо Telegram, що додаток готовий
const tg = window.Telegram.WebApp;
tg.expand(); 

// 2. Персоналізація
const greeting = document.getElementById('user-greeting');
if (tg.initDataUnsafe && tg.initDataUnsafe.user) {
    greeting.innerText = `Привіт, ${tg.initDataUnsafe.user.first_name}! 🔥`;
}

// 3. Функція для завантаження поз (ТУТ ВИПРАВЛЕНО НА async function)
async function loadPoses() {
    const container = document.getElementById('poses-container');
    
    try {
        // Стукаємо через універсальний localhost
        const response = await fetch('http://127.0.0.1:8000/api/poses');
        const poses = await response.json();
        
        container.innerHTML = '';
        
        poses.forEach(pose => {
            const card = document.createElement('div');
            card.className = 'pose-card';
            
            card.innerHTML = `
                <div class="pose-header">
                    <h3>${pose.name}</h3>
                    <span class="difficulty">Рівень: ${'⭐'.repeat(pose.difficulty)}</span>
                </div>
                <p class="pose-desc">${pose.description}</p>
                <div class="pose-footer">
                    <span>📍 Локація: ${pose.location === 'bed' ? 'Ліжко 🛏️' : 'Підлога 🪵'}</span>
                    <button class="fav-btn" onclick="toggleFavorite(${pose.id})">❤️</button>
                </div>
            `;
            container.appendChild(card);
        });
        
    } catch (error) {
        console.error("Помилка завантаження поз:", error);
        container.innerHTML = '<div class="error">Не вдалося зв\'язатися з сервером 😢</div>';
    }
}

loadPoses();

function toggleFavorite(poseId) {
    alert(`Позу з ID ${poseId} додано в обране!`);
}