import grpc
from greeter_pb2 import HelloRequest
from greeter_pb2_grpc import AskerStub, SayerStub

asker_channel = grpc.insecure_channel('localhost:50051')
asker_stub = AskerStub(asker_channel)
try:
    response = asker_stub.AskHello(
        HelloRequest(name="World"),
        timeout=2.0
    )
    print("Asker replied:", response.message)
except grpc.RpcError as e:
    print(f"Status: {e.code()}, Details: {e.details()}")

sayer_channel = grpc.insecure_channel('localhost:50052')
sayer_stub = SayerStub(sayer_channel)
try:
    response = sayer_stub.SayHello(
        HelloRequest(name="World"),
        timeout=2.0
    )
    print("Sayer replied:", response.message)
except grpc.RpcError as e:
    print(f"Status: {e.code()}, Details: {e.details()}")

