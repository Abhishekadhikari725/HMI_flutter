from flask import Flask, request, jsonify
from werkzeug.utils import secure_filename
import os
import main
import newlogicthird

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
            if present:
                result = {'message': f'File {filename} successfully uploaded and processed.And serial no is available in the image.And the first main.py return text {text} and newlogicthird/py return text {text2}.'}
            else:
                result = {'message': f'File {filename} successfully uploaded and processed.And serial no is not available in the image.And the first main.py return text {text} and newlogicthird/py return text {text2}.'}
            return jsonify(result)
    else:
        return "GET request to retrive the data of the serial no in this API."

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
