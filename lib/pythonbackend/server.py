from flask import Flask, request, jsonify
from werkzeug.utils import secure_filename
import os
import main
import newlogicthird
import query

app = Flask(__name__)
app.config['UPLOAD_FOLDER'] = 'uploads/'

if not os.path.exists(app.config['UPLOAD_FOLDER']):
    os.makedirs(app.config['UPLOAD_FOLDER'])
@app.route('/')
def home():
    return 'Hello, Flask is running!'


@app.route('/upload', methods=['POST','GET'])
def upload_file():
    if request.method=='POST':
        
        if 'file' not in request.files:
            return jsonify({'error': 'No file part in the request'}), 400
        file = request.files['file']
        if file.filename == '':
            return jsonify({'error': 'No selected file'}), 400
        if file:
            filename = secure_filename(file.filename)
            file_path = os.path.join(app.config['UPLOAD_FOLDER'], filename)
            file.save(file_path)
            present,text=main.serial_no(file_path)
            text2=newlogicthird.new_image(file_path)
            new=text
            serial=extract_serial_no(new)
            data = query.Database_data(serial)
            cleaned_text = "\n".join([line for line in text.splitlines() if line.strip() != ""])
            cleaned_text2 = "\n".join([line for line in text2.splitlines() if line.strip() != ""])

            if True:
                result = {
                    'message': f'File {filename} successfully uploaded and processed. And serial no is available in the image. And the first main.py return text \n{cleaned_text}\n and newlogicthird.py return text \n{cleaned_text2}\n',
                    'table_data': {
                        'columns': data[0],
                        'rows': data[1]
                    }
                }
            else:
                result = {'message': f'File {filename} successfully uploaded and processed. And serial no is not available in the image. And the first main.py return text {text} and newlogicthird/py return text {text2}.'}
            return jsonify(result)
    else:
        return "GET request to retrive the data of the serial no in this API."
    
@app.route('/manualserial', methods=['POST','GET'])
def manual_serial():
    if request.method == 'POST':
        request_data = request.get_json()
        if not request_data or 'serial_number' not in request_data:
            return jsonify({'error': 'No serial number provided'}), 400
        
        serial_number = request_data['serial_number']
        print(serial_number)
        data = query.Database_data(serial_number)
        
        if data:
            result = {
                'message': f'Serial number {serial_number} processed successfully.',
                'table_data': {
                    'columns': data[0],
                    'rows': data[1]
                }
            }
        else:
            result = {'message': f'Serial number {serial_number} not found in the database.'}
        
        return jsonify(result)



def extract_serial_no(text):
    print(f"text till now :",text)
    splited=text.rsplit("Serial No. ")
    new=splited[1].rsplit("V")
    new=new[1]
    exact_serial_no="V"
    count=0
    for n in new:
        exact_serial_no+=n
        count+=1
        if count==10:
            print(exact_serial_no)
            return exact_serial_no

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
