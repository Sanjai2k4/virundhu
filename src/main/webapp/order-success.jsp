<%@ page pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>

<%
    Object orderIdObject = session.getAttribute("lastOrderId");

    int orderId = 0;

    if (orderIdObject != null) {
        orderId = (Integer) orderIdObject;
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Order Successful - Virundhu</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Pacifico&family=Poppins:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;

            font-family: 'Poppins', sans-serif;

            background:
                linear-gradient(
                    135deg,
                    #fff7ef,
                    #ffffff,
                    #fff1df
                );

            display: flex;
            align-items: center;
            justify-content: center;

            overflow: hidden;
        }


        /* =========================
           BACKGROUND CIRCLES
           ========================= */

        .circle {
            position: fixed;

            border-radius: 50%;

            opacity: 0.35;

            z-index: 0;

            animation: float 6s ease-in-out infinite;
        }

        .circle-one {
            width: 180px;
            height: 180px;

            background: #ffb36b;

            top: 5%;
            left: 8%;
        }

        .circle-two {
            width: 250px;
            height: 250px;

            background: #ffd18f;

            bottom: -80px;
            right: 5%;

            animation-delay: 1s;
        }

        .circle-three {
            width: 100px;
            height: 100px;

            background: #ff8c42;

            top: 20%;
            right: 15%;

            animation-delay: 2s;
        }

        @keyframes float {

            0%, 100% {
                transform: translateY(0);
            }

            50% {
                transform: translateY(-20px);
            }

        }


        /* =========================
           SUCCESS CARD
           ========================= */

        .success-card {

            position: relative;

            z-index: 2;

            width: 90%;

            max-width: 760px;

            background: rgba(255, 255, 255, 0.97);

            padding: 50px 45px;

            border-radius: 30px;

            text-align: center;

            box-shadow:
                0 20px 60px rgba(0, 0, 0, 0.12);

            animation:
                popup 0.7s ease forwards;
        }

        @keyframes popup {

            0% {
                opacity: 0;

                transform:
                    scale(0.6)
                    translateY(40px);
            }

            70% {
                transform:
                    scale(1.03)
                    translateY(-5px);
            }

            100% {
                opacity: 1;

                transform:
                    scale(1)
                    translateY(0);
            }

        }


        /* =========================
           SUCCESS ICON
           ========================= */

        .success-icon {

            width: 105px;
            height: 105px;

            margin: 0 auto 28px;

            border-radius: 50%;

            background: #18a957;

            display: flex;

            align-items: center;

            justify-content: center;

            box-shadow:
                0 0 0 12px rgba(24, 169, 87, 0.12);

            animation:
                iconPop 0.8s ease 0.3s both;
        }

        @keyframes iconPop {

            0% {
                transform: scale(0);
            }

            70% {
                transform: scale(1.15);
            }

            100% {
                transform: scale(1);
            }

        }

        .check {

            color: white;

            font-size: 58px;

            font-weight: 700;

            line-height: 1;

            animation:
                checkAnimation 0.5s ease 0.8s both;
        }

        @keyframes checkAnimation {

            from {
                opacity: 0;

                transform:
                    scale(0.3)
                    rotate(-30deg);
            }

            to {
                opacity: 1;

                transform:
                    scale(1)
                    rotate(0);
            }

        }


        /* =========================
           BRAND
           ========================= */

        .brand {

            font-family: 'Pacifico', cursive;

            color: #ff6b00;

            font-size: 34px;

            margin-bottom: 10px;
        }


        /* =========================
           HEADING
           ========================= */

        h1 {

            margin: 5px 0 12px;

            font-size: 40px;

            color: #222;

            font-weight: 700;
        }


        /* =========================
           MESSAGE
           ========================= */

        .message {

            color: #777;

            font-size: 17px;

            line-height: 1.8;

            margin-bottom: 28px;
        }


        /* =========================
           ORDER ID
           ========================= */

        .order-box {

            background: #fff7ef;

            border:
                1px dashed #ff9a4d;

            border-radius: 16px;

            padding: 18px;

            margin:
                20px 0 30px;
        }

        .order-label {

            font-size: 14px;

            color: #777;

            margin-bottom: 5px;
        }

        .order-id {

            font-size: 28px;

            font-weight: 700;

            color: #ff6b00;
        }


        /* =========================
           BUTTONS
           ========================= */

        .buttons {

            display: flex;

            gap: 16px;

            justify-content: center;

            flex-wrap: wrap;
        }

        .button {

            display: inline-flex;

            align-items: center;

            justify-content: center;

            min-width: 220px;

            padding: 15px 25px;

            border-radius: 13px;

            text-decoration: none;

            font-size: 15px;

            font-weight: 600;

            transition:
                all 0.3s ease;
        }


        /* Continue Shopping */

        .primary-button {

            background: #ff6b00;

            color: white;

            border:
                1px solid #ff6b00;
        }

        .primary-button:hover {

            background: #e85d00;

            transform:
                translateY(-3px);

            box-shadow:
                0 8px 20px
                rgba(255, 107, 0, 0.25);
        }


        /* View Orders */

        .secondary-button {

            background: white;

            color: #ff6b00;

            border:
                1px solid #ff6b00;
        }

        .secondary-button:hover {

            background: #fff3e8;

            transform:
                translateY(-3px);
        }


        /* =========================
           BUTTON ICON
           ========================= */

        .button-icon {

            width: 22px;

            height: 22px;

            margin-right: 9px;

            border-radius: 6px;

            display: inline-flex;

            align-items: center;

            justify-content: center;

            font-size: 14px;

            font-weight: 700;
        }

        .cart-icon {

            background: white;

            color: #ff6b00;
        }

        .orders-icon {

            background: #ff6b00;

            color: white;
        }

/* =========================================
   VIRUNDHU PARTY CONFETTI
   TWO-SIDED CRACKER BURST
   ========================================= */

.confetti-piece {
    position: fixed;
    top: 0;
    left: 0;

    z-index: 9999;

    pointer-events: none;

    will-change:
        transform,
        opacity;
}
        /* =========================
           MOBILE
           ========================= */

        @media (max-width: 600px) {

            .success-card {

                width: 94%;

                padding:
                    35px 22px;
            }

            h1 {

                font-size: 28px;
            }

            .brand {

                font-size: 30px;
            }

            .success-icon {

                width: 85px;

                height: 85px;
            }

            .check {

                font-size: 46px;
            }

            .message {

                font-size: 14px;
            }

            .buttons {

                flex-direction: column;
            }

            .button {

                width: 100%;
            }

        }

    </style>

</head>


<body>


    <!-- Background -->

    <div class="circle circle-one"></div>

    <div class="circle circle-two"></div>

    <div class="circle circle-three"></div>


    <!-- Success Card -->

    <div class="success-card">


        <!-- Success -->

        <div class="success-icon">

            <span class="check">
                ✓
            </span>

        </div>


        <!-- Brand -->

        <div class="brand">
            Virundhu
        </div>


        <!-- Heading -->

        <h1>
            Order Placed Successfully!
        </h1>


        <!-- Message -->

        <p class="message">

            Your delicious food is on its way!
            <br>

            Thank you for ordering with Virundhu.

        </p>


        <!-- Order ID -->

        <div class="order-box">

            <div class="order-label">
                Your Order ID
            </div>

            <div class="order-id">

                #<%= orderId %>

            </div>

        </div>


        <!-- Buttons -->

        <div class="buttons">


            <a href="<%= request.getContextPath() %>/restaurants"
               class="button primary-button">

                <span class="button-icon cart-icon">
                    +
                </span>

                Continue Shopping

            </a>


            <a href="<%= request.getContextPath() %>/orders.jsp"
               class="button secondary-button">

                <span class="button-icon orders-icon">
                    =
                </span>

                View My Orders

            </a>


        </div>


    </div>


    <!-- Confetti -->

    <script>

    function createConfetti() {

        const colors = [
            "#ff4d6d",
            "#ffd43b",
            "#4dabf7",
            "#ff6b00",
            "#51cf66",
            "#b197fc",
            "#f06595",
            "#00c2a8",
            "#ff922b"
        ];

        const pieces = [];

        function createBurst(side) {

            // HUGE amount of papers
            const count = 220;

            for (let i = 0; i < count; i++) {

                const piece =
                    document.createElement("div");

                piece.className = "confetti-piece";

                /*
                 * Random paper size
                 */

                const width =
                    6 + Math.random() * 9;

                const height =
                    10 + Math.random() * 15;

                piece.style.width = width + "px";
                piece.style.height = height + "px";

                /*
                 * Random colors
                 */

                piece.style.backgroundColor =
                    colors[
                        Math.floor(
                            Math.random() * colors.length
                        )
                    ];

                /*
                 * Paper shape
                 */

                piece.style.borderRadius =
                    Math.random() > 0.75
                        ? "50%"
                        : "1px";


                /*
                 * LEFT / RIGHT starting position
                 */

                let x;

                if (side === "left") {

                    x =
                        window.innerWidth * 0.12 +
                        Math.random() * 40;

                } else {

                    x =
                        window.innerWidth * 0.88 -
                        Math.random() * 40;
                }


                /*
                 * Start around middle
                 */

                let y =
                    window.innerHeight *
                    (0.40 + Math.random() * 0.25);


                /*
                 * Horizontal explosion
                 */

                let vx;

                if (side === "left") {

                    vx =
                        -(1 + Math.random() * 7);

                } else {

                    vx =
                        1 + Math.random() * 7;
                }


                /*
                 * Upward explosion
                 */

                let vy =
                    -(7 + Math.random() * 12);


                /*
                 * Add randomness
                 */

                vx +=
                    (Math.random() - 0.5) * 4;


                /*
                 * Gravity
                 */

                const gravity =
                    0.12 +
                    Math.random() * 0.10;


                /*
                 * Rotation
                 */

                let rotation =
                    Math.random() * 360;

                let rotationSpeed =
                    (Math.random() - 0.5) * 30;


                /*
                 * Falling movement
                 */

                let wind =
                    (Math.random() - 0.5) * 0.04;


                document.body.appendChild(piece);


                pieces.push({

                    element: piece,

                    x: x,
                    y: y,

                    vx: vx,
                    vy: vy,

                    gravity: gravity,

                    rotation: rotation,

                    rotationSpeed: rotationSpeed,

                    wind: wind,

                    life: 1

                });
            }
        }


        /*
         * TWO HUGE INDEPENDENT BURSTS
         */

        createBurst("left");
        createBurst("right");


        /*
         * Animate everything
         */

        function animate() {

            let activePieces = 0;


            pieces.forEach(function (particle) {

                if (particle.life <= 0) {
                    return;
                }


                activePieces++;


                /*
                 * Horizontal movement
                 */

                particle.vx += particle.wind;

                particle.x += particle.vx;


                /*
                 * Vertical movement
                 */

                particle.y += particle.vy;

                particle.vy += particle.gravity;


                /*
                 * Rotation
                 */

                particle.rotation +=
                    particle.rotationSpeed;


                /*
                 * Fade very slowly
                 */

                particle.life -= 0.0035;


                /*
                 * Draw paper
                 */

                particle.element.style.transform =
                    "translate3d(" +
                    particle.x +
                    "px, " +
                    particle.y +
                    "px, 0) " +
                    "rotate(" +
                    particle.rotation +
                    "deg)";


                particle.element.style.opacity =
                    Math.max(
                        particle.life,
                        0
                    );

            });


            if (activePieces > 0) {

                requestAnimationFrame(
                    animate
                );

            } else {

                pieces.forEach(function (particle) {

                    particle.element.remove();

                });

            }

        }


        requestAnimationFrame(
            animate
        );
    }


    /*
     * Start celebration
     */

    window.addEventListener(
        "load",
        function () {

            setTimeout(
                createConfetti,
                200
            );

        }
    );
    </script>


</body>

</html>