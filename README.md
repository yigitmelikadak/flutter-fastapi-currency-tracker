\#  Real-Time Currency Tracker (Flutter \& FastAPI)



A full-stack mobile application that fetches live exchange rates (USD, EUR, GBP) using a custom web-scraping REST API built with FastAPI and displays them in a Flutter client.



\---



\##  Architecture \& Project Structure



This repository is structured as a monorepo containing both frontend and backend codebases:



\* \*\*`borsa\_uygulamasi/`\*\*: Flutter mobile client application built with Dart and HTTP library.

\* \*\*`borsa\_uygulamasi\_api/`\*\*: Asynchronous Python backend built with FastAPI, BeautifulSoup4, and `httpx` to scrape real-time financial data from BloombergHT.



\---



\##  Tech Stack



\* \*\*Frontend:\*\* Flutter, Dart

\* \*\*Backend:\*\* Python 3.12, FastAPI, Uvicorn, BeautifulSoup4, HTTPX, AsyncIO

\* \*\*Data Source:\*\* BloombergHT (Web Scraping)



\---



\##  Getting Started \& Local Setup



\### 1. Running the FastAPI Backend



1\. Navigate to the backend directory:

&#x20;  ```bash

&#x20;  cd borsa\_uygulamasi\_api

