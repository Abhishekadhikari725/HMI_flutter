import cv2
import pytesseract
from PIL import Image

# Path to the Tesseract executable (change if necessary)
pytesseract.pytesseract.tesseract_cmd = r'C:/Program Files/Tesseract-OCR/tesseract.exe'  # Windows

# Load the image
image_path = 'C:/flutterapp/first/lib/testcode/Picture1.jpg'  # Update this path to your image file
img = cv2.imread(image_path)

# Crop the region where the serial number is located
# Adjust the coordinates (y, y+h, x, x+w) based on your image
cropped_img = img  # Example coordinates, you need to adjust these

# Convert the image to grayscale
gray_image = cv2.cvtColor(cropped_img, cv2.COLOR_BGR2GRAY)

# Apply adaptive thresholding
thresh_img = cv2.adaptiveThreshold(
    gray_image, 255, cv2.ADAPTIVE_THRESH_GAUSSIAN_C, cv2.THRESH_BINARY, 11, 2
)

# Optionally apply other image processing techniques to enhance the text
# Example: Dilation and Erosion to improve text visibility
kernel = cv2.getStructuringElement(cv2.MORPH_RECT, (2, 2))
processed_img = cv2.dilate(thresh_img, kernel, iterations=1)
processed_img = cv2.erode(processed_img, kernel, iterations=1)

# Save the processed image (optional, for debugging purposes)
cv2.imwrite('processed_image.jpg', processed_img)

# Use Tesseract to extract text from the processed image
text = pytesseract.image_to_string(processed_img)

# Extract the serial number using regex
import re
serial_number_match = re.search(r'Ser\. (\S+)', text)

if serial_number_match:
    serial_number = serial_number_match.group(1)
    print(f"Serial Number: {serial_number}")
else:
    print("Serial Number not found")

print(text)



