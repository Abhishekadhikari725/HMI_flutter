# **Mobile Machine Vision Application**
## **Project Overview**

---

### **Original Concept**

**Objective:**
Develop a mobile machine vision application with two primary use-cases:
1. **Extract Serial Number from a Pre-existing Image**: Capture and process an existing image to extract the serial number.
2. **Capture and Process a New Image**: Use the device’s camera to take a picture, extract the serial number, and display the corresponding data.

**Requirements:**
- **Platform:** Android/iOS
- **Framework:** Any applicable application framework
- **Database:** Query an SQLite database to fetch end-of-line measurement results corresponding to the extracted serial number.

---

### **Project Timeline & Phases**

#### **1. Technology Decision Phase**
- **Week 1:** Selected **Flutter** for Frontend Development
- **Week 2:** Chose **Python** for Backend Development

#### **2. UI/UX Design Phase**
- **Week 3:** Designed a user-friendly interface focusing on key features:
  - **Gallery Selection**
  - **Camera Capture**
  - **Manual Entry**

#### **3. Implementation Phase**
- **Week 4-5:** Implemented UI/UX using Flutter
- **Week 6-7:** Integrated Python Backend

#### **4. OCR Research and Integration Phase**
- **Week 8-9:** Researched and implemented **Tesseract OCR** for serial number extraction

#### **5. Database Integration Phase**
- **Week 10-12:** Connected Python backend with the SQLite database
- **Week 13:** Backend scripts were modified to process cropped images and return accurate results.


#### **6. Testing and Deployment Phase**
- **Week 14-15**: Extensive testing ensured that all features worked seamlessly and that the OCR accuracy was acceptable.
- **Week 16:** Tested, debugged, and prepared the application for deployment

---

### **Finished Product Showcase**

- **Functionalities Implemented:**
  - **Image Selection and Processing**: Users can select images from the gallery or take new photos to extract serial numbers.
  - **OCR Accuracy**: Utilized Tesseract for reliable serial number extraction.
  - **Database Querying**: Fetched corresponding data from an SQLite database.
  - **User Interface**: Provided a clean, intuitive UI for ease of use.

- **Application Screenshots:**

  - **Home Page:**


  <img src="final_result_ss/homepage.png" alt="Home Screen" width="250"/>

  - **Clicking Image Process:**


  <img src="final_result_ss/click_page.png" alt="Clicking Image Process" width="250"/>

  - **Choosing Image Process:**


  <img src="final_result_ss/choose_page.png" alt="Choosing Image Process" width="250"/>

  - **Manual Entry Process:**


  <img src="final_result_ss/manual_page.png" alt="Manual Entry Process" width="250"/>

  - **Result Display:**


  <img src="final_result_ss/result_page.png" alt="Result Display" width="250"/>



### **Personal Reflection**

#### **What I Learned:**
- Gained proficiency in **Flutter** and **Python**.
- Mastered the integration of **OCR technology** with mobile applications.
- Enhanced my understanding of **database management** and *jpeg
jpeg
jpeg
jpeg
jpeg*API development**.

#### **What I Liked the Most:**
- **Seamless Integration**: Successfully combined frontend and backend components to create a cohesive application.
- **Autonomy**: Enjoyed the freedom to make decisions and see the project evolve from concept to completion.

#### **What I Disliked the Most:**
- **Challenges of Working Alone**: Managing all aspects of the project without a team was sometimes overwhelming and slowed progress.

#### **What Could Be Improved:**
- **Time Management**: Allocating more time to research and planning phases.
- **Collaboration**: Working in a team would have brought diverse perspectives, enhanced problem-solving, and reduced the overall workload.

---

### **Final Thoughts**
This project was a deeply enriching experience that allowed me to grow both technically and personally. While I enjoyed the challenges and learning opportunities, I also recognized the value of teamwork in tackling complex projects. Going forward, I look forward to applying these lessons in collaborative environments to further enhance the development process.
