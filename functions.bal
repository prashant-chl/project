import ballerina/ai;
import ballerina/file;

# Searches the ingested Markdown documentation for content relevant to a query.
# + query - the question or topic to search the documentation for
# + return - the most relevant excerpts from the documentation, or an error
@ai:AgentTool
isolated function searchDocs(string query) returns string|error {
    ai:QueryMatch[] matches = check docsAgentKnowledgeBase.retrieve(query, 5);
    string[] excerpts = from ai:QueryMatch 'match in matches
        select 'match.chunk.content.toString();
    return string:'join("\n\n---\n\n", ...excerpts);
}

# Loads every Markdown file under the given folder and ingests it into the docs knowledge base.
# + folderPath - path to the folder containing the Markdown documentation
# + return - an error if loading or ingestion fails
function ingestDocsFolder(string folderPath) returns error? {
    file:MetaData[] entries = check file:readDir(folderPath);
    string[] mdPaths = from file:MetaData entry in entries
        where !entry.dir && entry.absPath.endsWith(".md")
        select entry.absPath;
    if mdPaths.length() == 0 {
        return;
    }
    ai:TextDataLoader loader = check new (...mdPaths);
    ai:Document|ai:Document[] documents = check loader.load();
    check docsAgentKnowledgeBase.ingest(documents);
}
