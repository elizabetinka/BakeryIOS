import json
import os
import requests
from pathlib import Path

folder = Path("DataTools/jsons")
SECRET_FILE = "Bakery/userSecrets.txt"

URL = "https://api.jsonbin.io/v3/b"

def load_secret(filename=SECRET_FILE):
    try:
        with open(filename, "r", encoding="utf-8") as f:
            return f.readline().strip()
    except FileNotFoundError:
        print(f"Файл '{filename}' не найден.")
        return None
    except Exception as e:
        print(f"Не удалось прочитать секрет: {e}")
        return None

def main():
    api_key = load_secret()

    print(f"API Key: {api_key}")

    result = {}

    for file in folder.glob("*.json"):
        with open(file, "r", encoding="utf-8") as f:
            jsn = json.load(f)

            headers = {
                'Content-Type': 'application/json',
                'X-Master-Key': api_key,
                'X-Bin-Name': file.stem
            }

            try:
                response = requests.post(f"{URL}", json=jsn, headers=headers)

                if response.status_code == 200:
                    print(f"Successfully uploaded {file.stem} json to {URL}")
                    response_json = response.json()
                    metadata_id = response_json["metadata"]["id"]
                    result[file.stem] = metadata_id
                else:
                    print(f"Failed to upload {file.stem} json. Status code: {response.status_code}")
                    print(f"Response: {response.text}")
            except requests.RequestException as e:
                print(f"Error uploading {file.stem} json: {e}")

    print("Save result to Bakery/keySecrets.json")

    with open("Bakery/keySecrets.json", "w", encoding="utf-8") as f:
        json.dump(result, f, ensure_ascii=False, indent=4)

if __name__ == "__main__":
    main()

