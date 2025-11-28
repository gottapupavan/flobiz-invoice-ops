from flask import Flask, jsonify, request
import os

app = Flask(__name__)

# Simple in-memory DB 
invoices = []

@app.route('/')
def home():
    return jsonify({"status": "active", "service": "Invoice Generator"})

@app.route('/invoice', methods=['POST'])
def create_invoice():
    data = request.json
    invoice = {
        "id": len(invoices) + 1,
        "amount": data.get('amount'),
        "client": data.get('client')
    }
    invoices.append(invoice)
    return jsonify(invoice), 201

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)