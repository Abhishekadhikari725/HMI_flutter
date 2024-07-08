# Project Timeline for Building HMI Mobile Application <!CTRL + Shift + V to open preview>

## 1. Technology Decision Phase

### Week 1: Choosing Flutter for Frontend Development

**Explanation**:

- **Why Flutter?**
  - **Cross-Platform**: Flutter allows the development of a single codebase for both iOS and Android platforms, saving time and effort.
  - **Rich UI Components**: Flutter provides a rich set of customizable widgets, making it easier to build beautiful UIs.
  - **Performance**: Flutter apps run smoothly due to the Dart language and Flutter's rendering engine.
  - **Hot Reload**: Developers can see the results of their changes almost instantly, improving productivity.

### Week 2: Deciding on Python for Backend Development

**Explanation**:

- **Why Python?**
  - **Ease of Use**: Python's syntax is simple and easy to learn, which speeds up development.
  - **Libraries and Frameworks**: Python has powerful libraries and frameworks (like Flask, Django) that simplify backend development.
  - **Integration**: Python can easily integrate with other services and databases, making it ideal for backend tasks.
  - **Community Support**: Python has a large and active community, providing extensive resources and support.

## 2. UI/UX Design Phase

### Week 3: Designing the User Interface

**Explanation**:

- **UI/UX Design**: Designing a user-friendly interface is crucial for user engagement and satisfaction.
- **Main Features**:
  - **Choose Photos from Gallery**: Allows users to select an image from their gallery for processing.
  - **Click Photos**: Enables users to take a new photo using the device's camera.
  - **Manual Entry of Serial Number**: Provides an option for users to manually enter the serial number if needed.

## 3. Implementation Phase

### Week 4-5: Implementing UI/UX

**Implementation**:

- Develop the frontend interface using Flutter.
- Ensure smooth navigation between different features: gallery selection, camera capture, and manual entry.

### Week 6-7: Backend Integration

**Backend Setup**:

- Set up the Python backend to handle requests from the Flutter app.
- Implement API endpoints for image upload and serial number processing.

## 4. OCR Research and Integration Phase

### Week 8: Researching OCR Technologies

**Explanation**:

- **OCR Overview**: Optical Character Recognition (OCR) converts different types of documents, such as scanned paper documents, PDF files, or images taken by a digital camera, into editable and searchable data.
- **OCR Implementation Options**:
  - **OpenAPI (e.g., Google Vision)**: Using cloud-based OCR services.
  - **Built-in Libraries**: Using existing libraries within programming languages.
  - **Machine Learning Approaches**: Developing custom models for OCR.

### Week 9: Choosing and Implementing Tesseract in Python

**Explanation**:

- **Why Tesseract?**
  - **Open Source**: Tesseract is free and open-source, with a strong community and ongoing support.
  - **Accuracy**: It provides good accuracy for text recognition in various languages.
  - **Integration with Python**: Easy to integrate with Python using libraries like `pytesseract`.
- **Implementation**:
  - Install and configure Tesseract.
  - Develop scripts to process images and extract text using Tesseract.

## 5. Enhancements and Finalization Phase

### Week 10: Database Connection overviewing

**Connection with DBMS**:

- Database model is available in teams overviewing database for result presenetation in the flutter app.

**Overviewing medium**:

- Database can be properly viewed from the application Dbeaver from where we can study about how should I query the data using serial no which is detected by serial number.

### Week 11-12: Implementation of DBMS connection in sqlite 

**Enhancements**:

- After proper study of database we can go forward to connect backend python with database.
- Python can provide query to extract proper result and display in app.
- overviewing the way to return the result and display in the app.

### Week 13: Backend Integration for Image Processing

**Backend Adjustments**:

- Modify backend scripts to handle cropped images.
- Process the cropped image using Tesseract to extract the serial number.
- Implement logic to check the extracted serial number against the database and fetch the endline result.

## 6. Testing and Deployment Phase

### Week 14-15: Testing and Debugging

**Testing**:

- Conduct thorough testing of the entire application.
- Ensure all features work seamlessly and the OCR accuracy is satisfactory.
- Fix any bugs or issues encountered during testing.

### Week 16: Deployment Preparation

**Deployment**:

- Prepare the application for deployment.
- Ensure all dependencies and configurations are properly set up.
- Deploy the backend and release the mobile application on relevant platforms.

## Summary of Achievements

- Successfully chose and implemented Flutter for the frontend and Python for the backend.
- Designed and developed a user-friendly UI/UX for the mobile application.
- Integrated essential features: choosing photos, capturing photos, and manual serial number entry.
- Researched and implemented Tesseract OCR for serial number extraction.
- Enhanced OCR accuracy by allowing users to crop images.
- Completed testing and prepared the application for deployment.