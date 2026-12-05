```mermaid
flowchart TD
    %% Start
    A([App Opens]) --> B[Splash Screen]
    
    %% Main Flow
    B --> C[Home Screen<br/>Current Location Weather]
    
    %% User Actions on Home Screen
    C --> D{User Action}
    
    %% Refresh Flow
    D -->|Tap Refresh| E[Fetch Weather API]
    E --> F[Update UI with New Data]
    F --> C
    
    %% Optional: Add more actions later
    D -->|App Closed| G([End])
    
    %% Styling
    style A fill:#4CAF50,stroke:#2E7D32,color:#fff
    style C fill:#2196F3,stroke:#1565C0,color:#fff
    style E fill:#FF9800,stroke:#E65100,color:#fff
    style G fill:#F44336,stroke:#B71C1C,color:#fff