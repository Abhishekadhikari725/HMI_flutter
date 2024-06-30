
import pytesseract
import PIL.Image
import cv2

myconfig = r"--psm 6 --oem 3"

text=pytesseract.image_to_string(PIL.Image.open("Picture1.jpg"),config = myconfig)
print(text)

serial_no=["-V","- V","- ¥","Serial","Serial No.","Setial No."]

for s in serial_no:
    if s in text:
        print("it is serial no")
    else:
        print("there is some error")

