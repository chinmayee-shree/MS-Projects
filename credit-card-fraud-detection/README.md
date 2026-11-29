# Credit Card Fraud Detection Using Machine Learning

## Overview

This project focuses on identifying fraudulent credit card transactions using machine learning and anomaly detection techniques.

The project compares six models to evaluate their ability to detect fraudulent transactions in a highly imbalanced dataset. A chronological train-validation-test split is used to assess model performance on future transactions.

## Dataset

The project uses a credit card transaction dataset containing:

- Original transactions: 284,807
- Transactions after duplicate removal: 283,726
- Legitimate transactions after cleaning: 283,253
- Fraudulent transactions after cleaning: 473
- Input features: 30

The dataset contains anonymised transaction features (V1–V28), transaction time, transaction amount and a binary fraud label.

The dataset is not included in this repository.

## Methodology

1. Performed exploratory data analysis to understand transaction distributions and class imbalance.
2. Removed duplicate transactions and checked data quality.
3. Applied chronological splitting: 70% training, 15% validation and 15% testing.
4. Standardised features for models requiring scaled inputs.
5. Trained and compared supervised and unsupervised learning approaches.
6. Optimised classification thresholds using validation data.
7. Evaluated the selected model on an unseen chronological test set.

## Models Implemented

Six models were implemented and compared:

1. Isolation Forest – Unsupervised anomaly detection.
2. Local Outlier Factor (LOF) – Density-based anomaly detection.
3. Logistic Regression – Supervised classification with class weighting.
4. Random Forest – Ensemble classification with balanced class weights.
5. XGBoost – Gradient boosting with positive-class weighting.
6. Autoencoder – Neural network-based anomaly detection using reconstruction errors.

## Results

Random Forest achieved the strongest validation F1-score among the six evaluated models.

On the held-out test set, the selected Random Forest model achieved:

| Metric | Test Result |
|---|---:|
| Precision | 88.64% |
| Recall | 75.00% |
| F1-score | 81.25% |
| PR-AUC | 77.60% |
| ROC-AUC | 97.75% |

The model correctly identified 39 of the 52 fraudulent transactions in the test set, with 5 false positives.

## Visualisations

### Normal vs Fradulent Transactions (log scale)

![Class Distribution](results/figures/normal-vs-fradulent.png)

### Transaction Amount Distribution

![Transaction Amount Distribution](results/figures/amount-distribution-class.png)

### Model Comparison

![Model Comparison](results/figures/model-comparison.png)

### Confusion Matrix

![Confusion Matrix](results/figures/confusion-matrix.png)

## Technologies Used

- Python
- Pandas and NumPy
- Matplotlib and Seaborn
- Scikit-learn
- XGBoost
- TensorFlow / Keras
- Joblib
- Google Colab

## Repository Structure

```text
Credit-Card-Fraud-Detection/
├── notebooks/
│   └── Fraud_Detection.ipynb
├── models/
│   └── fraud_detection_model.pkl
├── results/
│   ├── figures/
│   └── metrics/
├── README.md
├── requirements.txt
└── .gitignore
```

## Installation

Clone the main portfolio repository:

```bash
git clone <your-repository-url>
```

Navigate to this project folder:

```bash
cd Credit-Card-Fraud-Detection
```

Install the required packages:

```bash
pip install -r requirements.txt
```

Open the notebook using Jupyter Notebook or Google Colab.

The dataset must be downloaded separately and made available at the path expected by the notebook.

## Limitations

- Fraudulent transactions represent a very small proportion of the dataset.
- Some fraudulent transactions remain undetected.
- Model performance may change with different transaction patterns.
- The dataset contains anonymised features, limiting direct interpretation of individual transaction variables.

## Future Improvements

- Explore additional anomaly detection techniques.
- Investigate more advanced ensemble models.
- Improve fraud recall while controlling false positives.
- Develop an interactive fraud prediction interface.

## Author
Chinmayee Shree N R/n
Developed as a machine learning project exploring fraud detection, anomaly detection and classification of highly imbalanced transaction data.
