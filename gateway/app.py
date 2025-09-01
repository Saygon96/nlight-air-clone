from fastapi import FastAPI
from ble_manager import BLEManager
from mqtt_client import MQTTClient

app = FastAPI()
ble = BLEManager()
mqtt = MQTTClient()

@app.get("/devices")
def list_devices():
    return ble.get_devices()

@app.post("/devices/{device_id}/on")
def turn_on(device_id: str):
    ble.send_command(device_id, "on")
    mqtt.publish(f"devices/{device_id}/state", "on")
    return {"status": "on"}
