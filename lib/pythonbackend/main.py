
import pytesseract
import PIL.Image
import cv2


def serial_no(image):
    myconfig = r"--psm 6 --oem 3"

    text=pytesseract.image_to_string(PIL.Image.open(image),config = myconfig)
    print("Start from here:")
    print(text)

    serial_no=["-V","- V","- ¥","Serial","Serial No.","Setial No."]
    present=False

    for s in serial_no:
        if s in text:
            present =True
    print(f"Serial number is present in the image {image} given")
    return present,text
            


