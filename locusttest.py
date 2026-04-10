import time
from locust import HttpUser, task, constant_throughput

class testUser(HttpUser):
    wait_time = constant_throughput(0.1)

    def on_start(self):
        self.client.verify = False 

    @task
    def try_get(self):
        self.client.get("/test")
