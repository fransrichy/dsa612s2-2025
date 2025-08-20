import ballerina/http;

@http:ServiceConfig {
    cors: {
        allowOrigins: ["http://localhost:5500", "http://127.0.0.1:5500"],
        allowMethods: ["POST", "OPTIONS"]
    }
}
service /echo on new http:Listener(9090) {
    resource function post .(http:Caller caller, http:Request req) returns error? {
        string msg = check req.getTextPayload();
        check caller->respond(msg);
    }
}