import joblib
import pandas as pd

# Load trained model
model = joblib.load("model.pkl")

# New test sample (example)
# A=1, B=1, Sum=0, Carry=1
test_data = pd.DataFrame([[1, 1, 0, 1]],
                          columns=['A', 'B', 'Sum', 'Carry'])

prediction = model.predict(test_data)

if prediction[0] == 0:
    print("Circuit is NORMAL")
else:
    print("Circuit is FAULTY")
