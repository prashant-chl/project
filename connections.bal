import ballerina/ai;
import ballerina/http;

listener ai:Listener docsAgentListener = new (listenOn = check http:getDefaultListener());

service /docs\-agent on docsAgentListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check docsAgentAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
