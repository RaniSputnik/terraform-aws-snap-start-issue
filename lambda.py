import json

raise ValueError("Simulated startup error")


def handler(event, context):
    return {"statusCode": 200, "body": json.dumps("Hello from Lambda!")}
