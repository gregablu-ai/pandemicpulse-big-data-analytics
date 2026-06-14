# PandemicPulse: Global Epidemiological Analytics with Big Data

![PandemicPulse Architecture](docs/PandemicPulse_Architecture.png)

PandemicPulse is a Big Data platform designed to collect, process, analyze and visualize global epidemiological data through a unified architecture combining distributed processing, real-time streaming, graph analytics and interactive dashboards.

The project integrates heterogeneous data sources related to COVID-19 and infodemic phenomena, transforming them into actionable insights for public health analysis and decision support.

---

## Key Highlights

- 450,000+ epidemiological records processed
- 184 countries analyzed
- Apache Spark distributed ETL pipeline
- Real-time streaming with Apache Kafka
- MongoDB and Neo4j integration
- Random Forest forecasting (+60 days)
- Infodemic analysis using Google Trends and FakeCovid
- Interactive Streamlit dashboard
- Fully containerized deployment with Docker Compose

---

## Project Overview

PandemicPulse was developed to address two interconnected challenges:

- Monitoring the evolution of a global pandemic
- Quantifying the impact of misinformation on public health

The platform combines epidemiological indicators, government policies, vaccination campaigns, public sentiment and fact-checking information into a single analytical environment.

The final result is an interactive dashboard capable of exploring historical data, monitoring real-time updates, generating forecasts and analyzing relationships between countries.

---

## Architecture

The system is built around a multi-layer Big Data architecture.

### Data Sources

- Kaggle COVID-19 In-Depth Dataset
- Our World in Data (OWID)
- Google Trends
- FakeCovid Fact-Checking Dataset

### Data Processing

- Apache Spark for distributed ETL
- Data cleaning and quality checks
- Dataset enrichment and integration

### Storage Layer

- MongoDB for historical and real-time collections
- Neo4j for graph-based epidemiological analysis

### Streaming Layer

- Apache Kafka Producer
- Apache Kafka Consumer
- Real-time epidemiological updates

### Presentation Layer

- Streamlit Dashboard
- Interactive visual analytics
- Forecasting and graph exploration

---

## Key Features

### Distributed ETL Pipeline

Processing of approximately 450,000 epidemiological records through Apache Spark.

Main tasks:

- Data ingestion
- Schema harmonization
- Quality validation
- Data enrichment
- MongoDB loading

### Real-Time Analytics

A Kafka-based architecture simulates live epidemiological streams.

Features:

- Producer/Consumer model
- Fault-tolerant messaging
- Idempotent updates
- Real-time dashboard refresh

### Predictive Analytics

The platform includes a forecasting module based on:

- Random Forest (200 trees)
- Time-lag features (7, 14 and 21 days)
- Exponential Smoothing
- 60-day forward predictions

### Infodemic Analysis

The project introduces a quantitative framework for measuring misinformation.

Custom indicators:

- Disinfo Index
- ProScience Index
- Trust Ratio

The indicators are validated using the FakeCovid fact-checking dataset and Google Trends data.

### Graph Analytics

Neo4j is used to model relationships among 184 countries.

Relationship types include:

- Similar epidemic patterns
- Similar government policies
- Geographic propagation links

Graph queries identify:

- Epidemiological hubs
- Diffusion chains
- Policy-outcome anomalies
- Connectivity patterns

---

## Dashboard

The Streamlit dashboard provides four main analytical areas.

### Global Overview

- Worldwide KPIs
- Pandemic timelapse maps
- Global epidemic curves
- Top affected countries

### Country Dossier

- Cases and deaths
- Vaccinations
- Hospitalization metrics
- Government response indicators
- Infodemic monitoring

### Real-Time Forecasting

- Kafka-powered updates
- Random Forest predictions
- Feature importance analysis

### Network Explorer

- Neo4j graph visualization
- Propagation paths
- Country similarity networks

---

## Technologies

### Big Data

- Apache Spark
- Apache Kafka
- MongoDB
- Neo4j

### Data Science

- Python
- Pandas
- Scikit-Learn
- Random Forest

### Visualization

- Streamlit
- Plotly
- PyVis

### Infrastructure

- Docker
- Docker Compose

---

## Repository Structure

```text
.
├── README.md
│
├── docs/
│   ├── PandemicPulse_Presentation.pdf
│   └── PandemicPulse_Architecture.png
│
├── infrastructure/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── requirements.txt
│   └── start.sh
│
├── scripts/
│   ├── 2_spark_to_mongo.py
│   ├── 5_dashboard.py
│   ├── 6_kafka_producer_adapted.py
│   ├── 7_kafka_consumer_adapted.py
│   └── 8_neo4j_graph_analysis.py
│
└── screenshots/
```

---

## Main Results

- Integration of four heterogeneous data sources
- Analysis covering 184 countries
- Processing of approximately 450,000 records
- Real-time epidemiological monitoring through Kafka
- Forecast generation up to 60 days ahead
- Quantification of misinformation through custom indicators
- Graph-based analysis of international epidemiological relationships

---

## Academic Context

This project was developed as part of the Information Systems for Big Data course within the M.Sc. in Data Science and Innovation Management at the University of Salerno.

The objective was to design and implement an end-to-end Big Data analytics platform integrating distributed processing, streaming architectures, graph databases and predictive analytics.

---

## Authors

**Giuseppe Rega**  
**Asia Bruno**  
**Felicita Giliberti**

University of Salerno
