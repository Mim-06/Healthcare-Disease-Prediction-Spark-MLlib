# Assignment 3: Machine Learning Pipeline Using Spark MLlib

## Title
Healthcare Disease Prediction Using Apache Spark MLlib

## Dataset
Pima Indians Diabetes Dataset (`data/diabetes.csv`).

Dataset download:
https://raw.githubusercontent.com/npradaschnor/Pima-Indians-Diabetes-Dataset/master/diabetes.csv

The CSV contains 768 patient records, eight numeric input features and the binary target column `Outcome`.

## Features
Pregnancies, Glucose, BloodPressure, SkinThickness, Insulin, BMI,
DiabetesPedigreeFunction, Age

Target:
- 0: No diabetes recorded
- 1: Diabetes recorded

## Processing
- Load CSV into a Spark DataFrame.
- Convert zero measurements in Glucose, BloodPressure, SkinThickness, Insulin and BMI to null.
- Use the MLlib Imputer with median strategy.
- Split into training and testing sets.
- Apply VectorAssembler and StandardScaler.
- Train Logistic Regression, Decision Tree and Random Forest.
- Compare accuracy, weighted precision, weighted recall and F1-score.
- Select the model with the highest F1-score.
- Predict three illustrative new patient records.

## Requirements
- Java 21
- Scala CLI
- Apache Spark 4.0.1
- Scala 2.13.16

## Setup
1. Download `diabetes.csv` from the dataset URL above.
2. Place it in the `data` folder.
3. Open this folder in VS Code.
4. Run the command below in the VS Code terminal (PowerShell).

```powershell
scala-cli run src/main/scala/DiabetesPrediction.scala --server=false --java-opt=--add-opens=java.base/java.nio=ALL-UNNAMED --java-opt=--add-opens=java.base/java.lang.invoke=ALL-UNNAMED --java-opt=--add-opens=java.base/java.util=ALL-UNNAMED --java-opt=--add-opens=java.base/sun.util.calendar=ALL-UNNAMED
```

The Spark UI is available at http://localhost:4040 while the application is running.

## Results
The program writes:
- `results/model_comparison/`
- `results/new_patient_predictions/`

Spark writes CSV output directories containing part files and metadata.

## Note
This is an educational exercise using a historical dataset. Predictions are not medical diagnoses and must not be used for clinical decisions.
