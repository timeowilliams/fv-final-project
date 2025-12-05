import json
import random

def simulate(num_steps: int = 40):
    """Generate a simple sequence of VQA/telemetry events."""
    trace = []
    for t in range(num_steps):
        event = {
            "t": t,
            "frame_captured": random.random() < 0.2,
            "vqa_ready":      random.random() < 0.15,
            "net_available":  random.random() < 0.85,
            "ack_received":   random.random() < 0.25,
            "corrupted_frame":    random.random() < 0.05,
            "malformed_response": random.random() < 0.03,
            "dropped_message":    random.random() < 0.10,
        }
        trace.append(event)
    return trace

if __name__ == "__main__":
    data = simulate()
    with open("trace_example.json", "w") as f:
        json.dump(data, f, indent=2)
    print("Wrote trace_example.json")
