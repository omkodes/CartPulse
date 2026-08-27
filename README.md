# 🛒 CartPulse AI

CartPulse AI is a next-generation conversational commerce agent that allows users to shop, add to cart, and checkout seamlessly, all through natural language.

Built for the future of frictionless e-commerce, this Flutter application interfaces directly with the CartPulse AI Backend to provide a seamless chat UI, an intelligent guardrail system, visual reasoning timelines, and instant Razorpay checkouts.

## 🌟 Key Features

*   **💬 Conversational Commerce**: Shop entirely through natural chat. The AI understands intent, colors, sizes, and handles upselling.
*   **🛡️ Guardrail Shield**: Built-in revenue protection. The UI visually warns and blocks transactions that exceed business rules (e.g., spending limits).
*   **🧑‍💻 Human Handoff**: Seamlessly transitions the UI from an AI Agent to a Human Agent when out-of-bounds requests are made.
*   **🔍 Explainable AI (Audit Trail)**: A beautiful "Agent Reasoning Timeline" that logs the AI's internal thoughts, intent parsing, and checkout steps in real-time.
*   **💳 Instant Checkout**: Integrated with Razorpay for instant, frictionless payment processing directly inside the chat.

## 🛠️ Tech Stack

*   **Framework**: Flutter (Dart)
*   **State Management**: BLoC Pattern
*   **Payment Gateway**: Razorpay Flutter SDK
*   **Styling**: Google Fonts (Inter), Slate UI Palette

## 🚀 Getting Started

To run this project locally:

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/YourUsername/cartpulse-frontend.git
    cd cartpulse-frontend
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Run the application (Web or Mobile):**
    ```bash
    # To run on Web
    flutter run -d chrome

    # To run on Desktop/Emulator
    flutter run
    ```

## 🔌 Connecting to the Backend
The frontend is designed to interface with the CartPulse AI Backend, which powers the AI logic, guardrails, and Razorpay signature verifications.

**🔗 Backend Repository:** [CartPulse-backend](https://github.com/omkodes/CartPulse-backend)

> **⚠️ Important Note regarding Backend Hosting:** 
> The live CartPulse backend is currently deployed using Render's Free tier. Due to the nature of this free tier, the server spins down after periods of inactivity. **When you first launch the app or send your first message, it may take up to 50–60 seconds for the backend to "wake up" (cold start).** Please be patient during this initial request! Subsequent requests will be fast.

### Backend Architecture:
* **Node.js & Express**: Fast and scalable REST API.
* **Google Gemini AI**: Powers the intent classification, context retention, and reasoning.
* **Supabase (PostgreSQL)**: Stores session histories, cart items, and the cryptographic audit trail ledger.
* **Razorpay Server SDK**: Securely generates order IDs and validates webhook signatures to prevent tampering.

The frontend is currently configured to talk to the live deployed backend. If you wish to run the backend locally, modify `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'http://localhost:3000/api'; // Or your local IP for mobile
```

## 🏆 Hackathon Submission
This project demonstrates the power of Agentic Workflows in e-commerce, proving that shopping can be entirely intent-driven, completely safe (via guardrails), and transparent to the user.
