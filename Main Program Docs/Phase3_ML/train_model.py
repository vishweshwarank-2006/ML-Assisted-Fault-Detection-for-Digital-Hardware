import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import accuracy_score
import joblib

# STEP 1: Load dataset
data = pd.read_csv("../Phase2_Data/combined_dataset.csv")

# STEP 2: Separate inputs and output
X = data[['A', 'B', 'Sum', 'Carry']]   # features
y = data['Label']                     # target

# STEP 3: Split into training and testing
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.3, random_state=42
)

# STEP 4: Create ML model
model = LogisticRegression()

# STEP 5: Train the model
model.fit(X_train, y_train)

# STEP 6: Test the model
y_pred = model.predict(X_test)
accuracy = accuracy_score(y_test, y_pred)

print("Model Accuracy:", accuracy)

# STEP 7: Save trained model
joblib.dump(model, "model.pkl")

from sklearn.metrics import confusion_matrix, classification_report
import matplotlib.pyplot as plt
import seaborn as sns

# Confusion Matrix
cm = confusion_matrix(y_test, y_pred)
print("Confusion Matrix:\n", cm)

# Classification Report
print("\nClassification Report:\n")
print(classification_report(y_test, y_pred))

# Plot confusion matrix
sns.heatmap(cm, annot=True, fmt="d", cmap="Blues")
plt.xlabel("Predicted")
plt.ylabel("Actual")
plt.title("Fault Detection Confusion Matrix")
plt.savefig("../Phase4_Results/confusion_matrix.png")
plt.show()
