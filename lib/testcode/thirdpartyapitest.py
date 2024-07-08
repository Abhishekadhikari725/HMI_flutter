import json

import requests


def ocr_space_file(filename, overlay=False, api_key='K83686622988957', language='eng'):
    """ OCR.space API request with local file.
        Python3.5 - not tested on 2.7
    :param filename: Your file path & name.
    :param overlay: Is OCR.space overlay required in your response.
                    Defaults to False.
    :param api_key: OCR.space API key.
                    Defaults to 'helloworld'.
    :param language: Language code to be used in OCR.
                    List of available language codes can be found on https://ocr.space/OCRAPI
                    Defaults to 'en'.
    :return: Result in JSON format.
    """

    payload = {'isOverlayRequired': overlay,
               'apikey': api_key,
               'language': language,
               }
    with open(filename, 'rb') as f:
        r = requests.post('https://api.ocr.space/parse/image',
                          files={filename: f},
                          data=payload,
                          )
    return r.content.decode()

json_content = ocr_space_file(filename='/home/abhicodenow/Documents/Coding/first/lib/pythonbackend/uploads/CAP5186355957526207679.jpg_cropped.jpg',overlay=False)
content = json.loads(json_content)
print(content['ParsedResults'][0]['ParsedText'])

"""{"ParsedResults":[{"TextOverlay":{"Lines":[{"LineText":"20","Words":[{"WordText":"20","Left":359.0,"Top":221.0,"Height":11.0,"Width":14.0}],"MaxHeight":11.0,"MinTop":221.0},{"LineText":"rating","Words":[{"WordText":"rating","Left":436.0,"Top":198.0,"Height":12.0,"Width":34.0}],"MaxHeight":12.0,"MinTop":198.0},{"LineText":"class","Words":[{"WordText":"class","Left":454.0,"Top":287.0,"Height":10.0,"Width":28.0}],"MaxHeight":10.0,"MinTop":287.0},{"LineText":"• cuss","Words":[{"WordText":"•","Left":414.0,"Top":313.0,"Height":3.0,"Width":3.0},{"WordText":"cuss","Left":460.0,"Top":308.0,"Height":11.0,"Width":28.0}],"MaxHeight":11.0,"MinTop":308.0},{"LineText"• cuss","Words":[{"WordText":"•","Left":414.0,"Top":313.0,"Height":3.0,"Width":3.0},{"WordText":"cuss","Left":460.0,"Top":308.0,"Height":11.0,"Width":28.0}],"MaxHeight":11.0,"MinTop":308.0},{"LineText":"N--&ui","Words":[{"WordText":"N--&ui","Left":458.0,"Top":350.0,"Height":11.0,"Width":34.0}],"MaxHeight":11.0,"MinTop":350.0},{"LineText":"f OSO•O","Words":[{"WordText":"f","Left":512.0,"Top":309.0,"Height":9.0,"Width":5.0},{"WordText":"OSO•O","Left":520.0,"Top":308.0,"Height":12.0,"Width":42.0}],"MaxHeight":12.0,"MinTop":308.0},{"LineText":"62160","Words":[{"WordText":"62160","Left":511.0,"Top":330.0,"Height":11.0,"Width":43.0}],"MaxHeight":11.0,"MinTop":330.0},{"LineText":"62160","Words":[{"WordText":"62160","Left":511.0,"Top":350.0,"Height":11.0,"Width":43.0}],"MaxHeight":11.0,"MinTop":350.0}],"HasOverlay":true,"Message":"Total lines: 8"},"TextOrientation":"0","FileParseExitCode":1,"ParsedText":"20\r\nrating\r\nclass\r\n• cuss\r\nN--&ui\r\nf OSO•O\r\n62160\r\n62160\r\n","ErrorMessage":"","ErrorDetails":""}],"OCRExitCode":1,"IsErroredOnProcessing":false,"ProcessingTimeInMilliseconds":"328","SearchablePDFURL":"Searchable PDF not generated as it was not requested."}"""