from fastmcp import FastMCP, Tool, create_tool_decorator
from mock_data import screenshots, design_specifications

# Create a tool decorator for the DesignVault MCP Server
design_vault_tool = create_tool_decorator()

@design_vault_tool
class ListScreenshotsTool(Tool):
    """Lists all available screenshots."""

    def __init__(self):
        super().__init__(
            name="list_screenshots",
            description="Returns a list of all screenshots in the repository.",
        )

    async def run(self, **kwargs):
        return screenshots

@design_vault_tool
class GetScreenshotMetadataTool(Tool):
    """Retrieves metadata for a specific screenshot."""

    def __init__(self):
        super().__init__(
            name="get_screenshot_metadata",
            description="Returns detailed metadata for a specific screenshot.",
        )

    async def run(self, screenshot_id: str, **kwargs):
        for screenshot in screenshots:
            if screenshot["id"] == screenshot_id:
                return screenshot
        return {"error": "Screenshot not found."}

@design_vault_tool
class GetDesignSpecificationsTool(Tool):
    """Retrieres the design specifications for a specific screenshot."""

    def __init__(self):
        super().__init__(
            name="get_design_specifications",
            description="Returns the design specifications for a specific screenshot.",
        )

    async def run(self, screenshot_id: str, **kwargs):
        for screenshot in screenshots:
            if screenshot["id"] == screenshot_id:
                design_spec_id = screenshot["designSpecId"]
                return design_specifications.get(design_spec_id, {"error": "Design specification not found."})
        return {"error": "Screenshot not found."}

if __name__ == "__main__":
    server = FastMCP(
        server_label="DesignVault MCP Server",
        server_description="A repository for UI/UX design inspirations.",
        tools=[
            ListScreenshotsTool(),
            GetScreenshotMetadataTool(),
            GetDesignSpecificationsTool(),
        ],
    )
    server.run()
