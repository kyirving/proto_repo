.PHONY: all gen clean

# 生成所有 proto
all: gen-user gen-product gen-order

# 各服务单独生成
gen-user:
	protoc --go_out=. --go_opt=paths=source_relative \
	       --go-grpc_out=. --go-grpc_opt=paths=source_relative \
	       user/user.proto

gen-product:
	protoc --go_out=. --go_opt=paths=source_relative \
	       --go-grpc_out=. --go-grpc_opt=paths=source_relative \
	       product/product.proto

gen-order:
	protoc --go_out=. --go_opt=paths=source_relative \
	       --go-grpc_out=. --go-grpc_opt=paths=source_relative \
	       order/order.proto

# 使用 goctl 生成（go-zero 方式）
gen-gozero:
	goctl rpc protoc user/user.proto --go_out=./pb --go-grpc_out=./pb --zrpc_out=./pb
	goctl rpc protoc product/product.proto --go_out=./pb --go-grpc_out=./pb --zrpc_out=./pb
	goctl rpc protoc order/order.proto --go_out=./pb --go-grpc_out=./pb --zrpc_out=./pb

# 清理生成文件
clean:
	find . -name "*.pb.go" -delete
	find . -name "*_grpc.pb.go" -delete
