# kong api gateway

This docker compose runs three pods:
- postgrees: database where kong keeps it state;
- konga: open source GUI to mannage kong;
- kong: kong api gateway.

## How to run 

### kong/konga/postgrees
1. This docker compose has an external network that needs to be create before hand
```sh
docker network create kong-net
```

2. All services has a depends-on property, but just to be sure, run the database first
```sh
docker compose up db -d
```

3. Check for db availability. Keep chacking until the **STATUS** is **healthy**
```sh
docker compose ps
```

4. Run all other services
```sh
docker compose up -d
```

### Go services to test
```sh
docker build -t mchnqrnd/kong-service:latest .
```

```sh
docker compose -f docker-compose.mocksrv.yaml up -d
```


### Access the service
Konga service [http://localhost:1337](http://localhost:1337)
Configure the Kong URL in the dashboard
[http://kong:8001](http://kong:8001)

Configure a service setting: 
- protocol, 
- host(servicea) 
- port

Configure a route to each service
- path (/c)

To test the redirect just access the kong endpoint

http://localhost:80000/a \
http://localhost:80000/b \
http://localhost:80000/c





### References
https://github.com/codeedu/apigateway-kong
https://www.youtube.com/watch?v=_2GRXgYswhI
