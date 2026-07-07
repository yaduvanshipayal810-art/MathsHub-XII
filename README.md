# Class XII Mathematics Hub

A comprehensive, self-contained static React website for CBSE Class 12 students preparing for Board Exams and JEE.

## Features

- **Self-Contained & Static**: Does not require Node.js, npm, or a build step to run. It runs directly in your browser.
- **Modern UI**: Fully responsive, card-based layout with a beautiful dark mode option.
- **Comprehensive Data**: 
  - NCERT MCQs, Case Studies, and Assertion & Reasoning questions.
  - Previous Year Questions (PYQ) from 2019-2024.
  - Detailed CBSE Board and JEE curriculum breakdowns, important formulas, and strategies.
- **Interactive**: Search functionality, chapter-wise filtering, and difficulty sorting.

## How to Run

Because this project is entirely self-contained using CDN scripts (React, ReactDOM, Babel), you can run it in two ways:

### Option 1: Direct Open (Easiest)
Simply double-click the `index.html` file to open it in your default web browser (Chrome, Firefox, Edge, etc.).

### Option 2: Local Server (Recommended for Best Experience)
If you encounter any CORS issues with local files (though most modern browsers should handle this structure fine), you can run a simple local server.

If you have Python installed, you can use the included `run.ps1` script (on Windows):
1. Right-click `run.ps1` and select "Run with PowerShell"
2. Or open PowerShell in this directory and run `.\run.ps1`

Alternatively, using Python directly:
```bash
python -m http.server 8000
```
Then navigate to `http://localhost:8000` in your browser.

## File Structure

- `index.html`: The main entry point. Contains the HTML shell, CDN links, and the entire inline React application (JSX compiled on the fly by Babel).
- `styles.css`: All the CSS styling, including variables for themes and responsive design.
- `data/`: Contains all the JavaScript files that inject data into the global scope.
  - `chapters.js`: Defines the 13 chapters, marks distribution, and icons.
  - `curriculum.js`: Contains syllabus, exam patterns, formulas, and strategies for both Board and JEE.
  - `ncertQuestions.js`: Data for NCERT MCQs, Case Studies, and A&R questions.
  - `pyqQuestions.js`: Data for Previous Year Questions (2019-2024).
  - `stats.js`: General statistics and FAQ data used across the site.

## Technologies Used

- **React 18** (Loaded via CDN)
- **Babel Standalone** (For in-browser JSX compilation)
- **Vanilla CSS** (No external CSS frameworks required)
- **Vanilla JS Data Files** (No database or backend required)
