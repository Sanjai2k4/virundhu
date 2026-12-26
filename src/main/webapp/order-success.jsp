
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%
    String contextPath = request.getContextPath();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Order Successful | Virundhu</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
      rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
    overflow: hidden;
    position: relative;
    font-family: 'Poppins', sans-serif;
    background:
        radial-gradient(circle at 15% 20%, #fff0df, transparent 35%),
        radial-gradient(circle at 85% 80%, #ffe9df, transparent 35%),
        #FFFDF9;
}

/* Background celebration glow */
body::before,
body::after {
    content: "";
    position: fixed;
    width: 300px;
    height: 300px;
    border-radius: 50%;
    filter: blur(90px);
    opacity: 0.35;
    pointer-events: none;
}

body::before {
    background: #ffbd79;
    top: -120px;
    left: -100px;
}

body::after {
    background: #ff8e73;
    bottom: -130px;
    right: -100px;
}

/* Success card */
.success-card {
    position: relative;
    z-index: 10;
    width: 100%;
    max-width: 470px;
    padding: 45px 32px 35px;
    text-align: center;
    background: rgba(255, 255, 255, 0.97);
    border: 1px solid #fff0e5;
    border-radius: 25px;
    box-shadow:
        0 20px 70px rgba(175, 92, 35, 0.13),
        0 0 35px rgba(255, 177, 113, 0.12);
    animation: grandPopup 0.8s cubic-bezier(.2, .8, .2, 1);
}

.success-icon-wrapper {
    position: relative;
    width: 112px;
    height: 112px;
    margin: 0 auto 24px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.success-icon {
    width: 88px;
    height: 88px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    background: linear-gradient(145deg, #36cf83, #159b56);
    color: white;
    font-size: 52px;
    font-weight: 700;
    box-shadow: 0 8px 25px rgba(32, 164, 91, 0.3);
    animation: iconPop 0.7s 0.25s both;
}

.icon-ring {
    position: absolute;
    inset: 0;
    border: 2px solid #55c989;
    border-radius: 50%;
    animation: ringPulse 1.8s ease-out infinite;
}

.icon-ring.second {
    animation-delay: 0.6s;
}

.celebration-label {
    color: #FF6B35;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 3px;
    text-transform: uppercase;
    margin-bottom: 9px;
}

.success-card h1 {
    color: #242424;
    font-size: 27px;
    line-height: 1.35;
    font-weight: 800;
    margin-bottom: 12px;
}

.success-card p {
    color: #777;
    font-size: 14px;
    line-height: 1.8;
    margin-bottom: 29px;
}

/* Buttons */
.button-container {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 12px;
    flex-wrap: nowrap;
}

.action-btn {
    display: inline-block;
    padding: 11px 17px;
    border-radius: 9px;
    font-size: 12px;
    font-weight: 600;
    font-family: 'Poppins', sans-serif;
    text-decoration: none;
    white-space: nowrap;
    transition: all 0.3s ease;
}

.continue-btn {
    background: linear-gradient(135deg, #ff814e, #FF6B35);
    color: #fff;
    border: 1px solid #FF6B35;
    box-shadow: 0 5px 14px rgba(255, 107, 53, 0.2);
}

.continue-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 18px rgba(255, 107, 53, 0.3);
}

.orders-btn {
    background: #fff;
    color: #292929;
    border: 1px solid #e8e2dc;
}

.orders-btn:hover {
    color: #FF6B35;
    border-color: #FF6B35;
    background: #fff8f3;
    transform: translateY(-3px);
}

/* Confetti particles */
.confetti {
    position: fixed;
    top: 0;
    left: 0;
    z-index: 3;
    pointer-events: none;
    will-change: transform, opacity;
    transform-style: preserve-3d;
    animation: confettiFlight var(--duration) cubic-bezier(.15, .65, .25, 1) forwards;
}

.confetti.rectangle {
    border-radius: 2px;
}

.confetti.circle {
    border-radius: 50%;
}

.confetti.ribbon {
    border-radius: 50%;
}

.confetti.star {
    background: transparent !important;
    color: #FFC857;
    font-size: var(--size);
    line-height: 1;
    text-shadow: 0 0 12px rgba(255, 190, 60, .7);
}

.confetti.shine {
    background: transparent !important;
    color: white;
    font-size: var(--size);
    text-shadow: 0 0 12px #FFC857;
}

.sparkle {
    position: fixed;
    z-index: 4;
    pointer-events: none;
    color: #FFB52E;
    text-shadow: 0 0 12px rgba(255, 181, 46, .8);
    font-size: var(--size);
    animation: sparkleAnimation 1.8s ease-out forwards;
}

/* Popup animation */
@keyframes grandPopup {
    0% {
        opacity: 0;
        transform: scale(.65) translateY(35px);
    }
    70% {
        opacity: 1;
        transform: scale(1.04) translateY(-5px);
    }
    100% {
        opacity: 1;
        transform: scale(1) translateY(0);
    }
}

@keyframes iconPop {
    0% { transform: scale(0) rotate(-35deg); }
    70% { transform: scale(1.2) rotate(10deg); }
    100% { transform: scale(1) rotate(0); }
}

@keyframes ringPulse {
    0% {
        transform: scale(.75);
        opacity: .8;
    }
    100% {
        transform: scale(1.4);
        opacity: 0;
    }
}

/* Simultaneous explosion and natural falling */
@keyframes confettiFlight {
    0% {
        transform:
            translate3d(0, 0, 0)
            rotateX(0deg) rotateY(0deg) rotateZ(0deg)
            scale(.4);
        opacity: 0;
    }

    8% {
        opacity: 1;
    }

    35% {
        transform:
            translate3d(var(--burst-x), var(--burst-y), 0)
            rotateX(360deg) rotateY(240deg)
            rotateZ(var(--spin))
            scale(1.15);
        opacity: 1;
    }

    65% {
        transform:
            translate3d(var(--fall-x), var(--fall-y), 0)
            rotateX(650deg) rotateY(520deg)
            rotateZ(var(--final-spin))
            scale(.95);
        opacity: 1;
    }

    100% {
        transform:
            translate3d(var(--end-x), var(--end-y), 0)
            rotateX(1000deg) rotateY(900deg)
            rotateZ(var(--final-spin))
            scale(.65);
        opacity: 0;
    }
}

@keyframes sparkleAnimation {
    0% {
        transform: scale(0) rotate(0);
        opacity: 0;
    }
    35% {
        transform: scale(1.4) rotate(100deg);
        opacity: 1;
    }
    100% {
        transform: scale(0) rotate(200deg);
        opacity: 0;
    }
}

@media (max-width: 420px) {
    .success-card {
        padding: 35px 17px 28px;
    }

    .success-card h1 {
        font-size: 22px;
    }

    .button-container {
        gap: 8px;
    }

    .action-btn {
        padding: 10px 12px;
        font-size: 11px;
    }
}

@media (prefers-reduced-motion: reduce) {
    .success-card,
    .success-icon,
    .icon-ring {
        animation-duration: .01ms !important;
        animation-iteration-count: 1 !important;
    }

    .confetti,
    .sparkle {
        display: none !important;
    }
}
</style>
</head>

<body>

<div class="success-card">

    <div class="success-icon-wrapper">
        <div class="icon-ring"></div>
        <div class="icon-ring second"></div>
        <div class="success-icon">✓</div>
    </div>

    <div class="celebration-label">Wonderful!</div>

    <h1>Order Placed Successfully!</h1>

    <p>
        Your order is confirmed!
        Thank you for choosing Virundhu.
        Get ready for something delicious!
    </p>

    <div class="button-container">

        <a href="<%= contextPath %>/restaurants"
           class="action-btn continue-btn">
            Continue to Order
        </a>

        <a href="<%= contextPath %>/myOrders"
           class="action-btn orders-btn">
            View My Orders
        </a>

    </div>
</div>

<script>
const colors = [
    '#FF6B35',
    '#FFC857',
    '#20B86B',
    '#FF4F81',
    '#58A6FF',
    '#A879E8',
    '#FF9F43',
    '#F4D03F',
    '#F76C9C',
    '#35C9C3',
    '#E879F9',
    '#FFDF6C'
];

const reducedMotion = window.matchMedia(
    '(prefers-reduced-motion: reduce)'
).matches;

/* Create one confetti particle */
function createConfetti(fromLeft) {

    const piece = document.createElement('div');

    const random = Math.random();
    const size = 6 + Math.random() * 12;
    const color = colors[Math.floor(Math.random() * colors.length)];

    let shape;

    if (random < .10) {
        shape = 'star';
        piece.textContent = '★';
        piece.style.setProperty('--size', (size + 5) + 'px');

    } else if (random < .18) {
        shape = 'shine';
        piece.textContent = '✦';
        piece.style.setProperty('--size', (size + 7) + 'px');

    } else if (random < .35) {
        shape = 'circle';
        piece.style.width = size + 'px';
        piece.style.height = size + 'px';
        piece.style.backgroundColor = color;

    } else if (random < .55) {
        shape = 'ribbon';
        piece.style.width = (3 + Math.random() * 4) + 'px';
        piece.style.height = (20 + Math.random() * 40) + 'px';
        piece.style.backgroundColor = color;

    } else {
        shape = 'rectangle';
        piece.style.width = size + 'px';
        piece.style.height = (size * (1 + Math.random() * 1.8)) + 'px';
        piece.style.backgroundColor = color;
    }

    piece.className = 'confetti ' + shape;

    /* Both corner starting positions */
    const startX = fromLeft
        ? Math.random() * 18
        : window.innerWidth - Math.random() * 18;

    const startY = window.innerHeight - Math.random() * 35;

    piece.style.left = startX + 'px';
    piece.style.top = startY + 'px';

    /* Spread in many directions */
    const direction = fromLeft ? 1 : -1;

    const burstX = direction * (
        50 + Math.random() * window.innerWidth * .85
    );

    const burstY = -(
        60 + Math.random() * window.innerHeight * .9
    );

    const fallX = burstX + (Math.random() - .5) * 220;
    const fallY = burstY + window.innerHeight * .65;

    const endX = fallX + (Math.random() - .5) * 240;
    const endY = fallY + window.innerHeight * .65;

    piece.style.setProperty('--burst-x', burstX + 'px');
    piece.style.setProperty('--burst-y', burstY + 'px');

    piece.style.setProperty('--fall-x', fallX + 'px');
    piece.style.setProperty('--fall-y', fallY + 'px');

    piece.style.setProperty('--end-x', endX + 'px');
    piece.style.setProperty('--end-y', endY + 'px');

    piece.style.setProperty(
        '--spin',
        (Math.random() * 1000 - 500) + 'deg'
    );

    piece.style.setProperty(
        '--final-spin',
        (Math.random() * 1800 - 900) + 'deg'
    );

    piece.style.setProperty(
        '--duration',
        (3.2 + Math.random() * 2.2) + 's'
    );

    /* No staggered delay */
    piece.style.animationDelay = '0s';

    document.body.appendChild(piece);

    setTimeout(() => piece.remove(), 6500);
}

/* Both corners explode together */
function launchConfetti() {

    const countPerSide = 85;

    for (let i = 0; i < countPerSide; i++) {
        createConfetti(true);
        createConfetti(false);
    }
}

/* Golden sparkles */
function launchSparkles() {

    for (let i = 0; i < 28; i++) {

        const sparkle = document.createElement('div');

        sparkle.className = 'sparkle';
        sparkle.textContent = Math.random() > .5 ? '✦' : '✧';

        sparkle.style.left = (3 + Math.random() * 94) + 'vw';
        sparkle.style.top = (5 + Math.random() * 85) + 'vh';

        sparkle.style.setProperty(
            '--size',
            (12 + Math.random() * 19) + 'px'
        );

        sparkle.style.animationDelay = '0s';

        document.body.appendChild(sparkle);

        setTimeout(() => sparkle.remove(), 3200);
    }
}

/* One immediate celebration */
window.addEventListener('load', () => {

    if (reducedMotion) return;

    launchConfetti();
    launchSparkles();

});
</script>

</body>
</html>
