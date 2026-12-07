import ballerina/ai;

final ai:Wso2ModelProvider docsAgentModel = check ai:getDefaultModelProvider();

final ai:Wso2EmbeddingProvider docsAgentEmbeddingProvider = check ai:getDefaultEmbeddingProvider();
final ai:InMemoryVectorStore docsAgentVectorStore = check new ai:InMemoryVectorStore();
final ai:VectorKnowledgeBase docsAgentKnowledgeBase =
        new ai:VectorKnowledgeBase(docsAgentVectorStore, docsAgentEmbeddingProvider);

final ai:Agent docsAgentAgent = check new (
    systemPrompt = {
        role: string `Markdown documentation assistant`,
        instructions: string `You answer user questions using only the excerpts returned by the searchDocs tool.
Always call searchDocs first to find relevant excerpts before answering.
If the excerpts do not contain the answer, say you do not know rather than guessing.
Keep answers concise and cite the relevant document content when helpful.`
    }, model = docsAgentModel, tools = [searchDocs]
);
