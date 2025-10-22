import os
from fastapi import Depends, HTTPException, status
from fastapi.security import APIKeyHeader
from fastmcp import FastMCP, Tool, create_tool_decorator
from mock_data import screenshots, design_specifications, projects

API_KEY = os.environ.get("API_KEY", "your-secret-api-key")
api_key_header = APIKeyHeader(name="Authorization")

async def get_api_key(api_key: str = Depends(api_key_header)):
    if api_key == API_KEY:
        return api_key
    else:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid API Key",
        )

# Create a tool decorator for the DesignVault MCP Server
design_vault_tool = create_tool_decorator(dependencies=[Depends(get_api_key)])

@design_vault_tool
class ListScreenshotsTool(Tool):
    """Lists all available screenshots."""

    def __init__(self):
        super().__init__(
            name="list_screenshots",
            description="Returns a list of all screenshots in the repository.",
        )

    async def run(self, tags: list[str] = None, project_id: str = None, **kwargs):
        filtered_screenshots = screenshots
        if tags:
            filtered_screenshots = [
                s for s in filtered_screenshots if any(tag in s["tags"] for tag in tags)
            ]
        if project_id:
            filtered_screenshots = [
                s for s in filtered_screenshots if s["projectId"] == project_id
            ]
        return filtered_screenshots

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

@design_vault_tool
class AnalyzeScreenshotTool(Tool):
    """Analyzes a screenshot and returns design specifications."""

    def __init__(self):
        super().__init__(
            name="analyze_screenshot",
            description="Analyzes a screenshot and returns design specifications.",
        )

    async def run(self, image_path: str, **kwargs):
        return {
            "design_specifications": {
                "id": "ds-003",
                "screenshotId": "ss-003",
                "createdAt": "2025-10-22T12:00:00Z",
                "updatedAt": "2025-10-22T12:00:00Z",
                "typography": {
                    "fontFamilies": [],
                    "fontSizes": [],
                    "styles": {},
                },
                "colors": {
                    "palette": [],
                },
                "layout": {
                    "type": "grid",
                    "columns": 12,
                    "gutterWidth": "24px",
                    "maxWidth": "1200px",
                },
                "components": [],
            },
            "categories": ["new", "uploaded", "mobile"],
            "tags": ["button", "text-input", "dark-mode"],
        }

if __name__ == "__main__":
    server = FastMCP(
        server_label="DesignVault MCP Server",
        server_description="A repository for UI/UX design inspirations.",
        tools=[
            ListScreenshotsTool(),
            GetScreenshotMetadataTool(),
            GetDesignSpecificationsTool(),
            AnalyzeScreenshotTool(),
            ListProjectsTool(),
        ],
    )
    server.run()

@design_vault_tool
class ListProjectsTool(Tool):
    """Lists all available projects."""

    def __init__(self):
        super().__init__(
            name="list_projects",
            description="Returns a list of all projects.",
        )

    async def run(self, **kwargs):
        return projects
