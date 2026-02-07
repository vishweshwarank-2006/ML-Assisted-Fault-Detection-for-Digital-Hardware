ML-Assisted Fault Detection for Digital Hardware

📌 Project Overview
This project presents an ML-assisted fault detection framework for digital circuits.  
A Half Adder is used as a proof-of-concept to demonstrate how machine learning can complement traditional hardware testing and fault diagnosis.

The workflow integrates digital circuit simulation with machine learning classification to automatically detect faulty circuit behavior.


🎯 Motivation
Traditional digital fault detection relies heavily on manual truth-table analysis and waveform inspection.  
This project explores a data-driven approach where machine learning models learn circuit behavior patterns and assist in automated fault detection.


🧩 Methodology
Step 1 — Hardware Design & Simulation
- Designed a Half Adder using Verilog
- Simulated the design using Vivado
- Injected common stuck-at faults
- Generated input–output simulation data

Step 2 — Dataset Generation
- Extracted simulation results
- Created labeled datasets:
  - Normal
  - Faulty

Step 3 — Machine Learning Pipeline
- Data preprocessing using Pandas
- Model training using Logistic Regression
- Model evaluation using accuracy and confusion matrix


🧪 Proof of Concept Circuit
The Half Adder circuit serves as a minimal example to validate the ML-assisted fault detection methodology before scaling to complex designs.


📊 Machine Learning Model
- Algorithm: Logistic Regression  
- Task: Binary Classification (Normal vs Faulty Circuit)  
- Evaluation Metrics:
  - Accuracy
  - Confusion Matrix


🗂 Dataset Used
- Custom dataset generated from Vivado simulation results  
- Includes input combinations and corresponding circuit outputs  
- Contains both fault-free and fault-injected samples  


🛠 Tools & Technologies
- Verilog — RTL design  
- Vivado — Simulation and waveform analysis  
- Python — Data processing and ML pipeline  
- Pandas — Dataset handling  
- Scikit-learn — Machine learning implementation  
- VS Code — Development environment  
- Anaconda — Environment management  


📈 Results
The trained ML model successfully learned output-behavior patterns and classified the circuit as normal or faulty without manual truth-table verification.

This demonstrates the potential of ML-assisted techniques for digital testing.


🔭 Future Work
- Extend the framework to Full Adders  
- Apply the methodology to sequential circuits  
- Explore advanced ML and deep learning models  
- Investigate real-time hardware testing integration  


📂 Project Workflow
Verilog Design → Simulation → Dataset Generation → ML Training → Fault Classification


🚀 How to Run the Project
1. Clone the repository  
2. Install required dependencies  
3. Run the ML training and testing scripts  


💡 Key Learning Outcomes
- Integration of digital hardware simulation with machine learning  
- End-to-end ML workflow implementation  
- Fault modeling using stuck-at faults  
- Data-driven approach to digital circuit testing  

👤 Author
Vishweshwaran K
