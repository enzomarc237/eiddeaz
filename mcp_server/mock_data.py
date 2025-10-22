screenshots = [
    {
        "id": "ss-001",
        "title": "Login Screen",
        "description": "A clean and simple login screen.",
        "imagePath": "/path/to/image1.png",
        "thumbnailPath": "/path/to/thumbnail1.png",
        "tags": ["login", "authentication", "mobile"],
        "projectId": "proj-001",
        "designSpecId": "ds-001",
        "createdAt": "2025-10-21T10:00:00Z",
        "updatedAt": "2025-10-21T10:00:00Z",
    },
    {
        "id": "ss-002",
        "title": "Dashboard",
        "description": "The main dashboard with key metrics.",
        "imagePath": "/path/to/image2.png",
        "thumbnailPath": "/path/to/thumbnail2.png",
        "tags": ["dashboard", "analytics", "web"],
        "projectId": "proj-001",
        "designSpecId": "ds-002",
        "createdAt": "2025-10-21T11:00:00Z",
        "updatedAt": "2025-10-21T11:00:00Z",
    },
]

projects = [
    {
        "id": "proj-001",
        "name": "Mobile App Redesign",
        "description": "A complete redesign of the mobile app.",
        "createdAt": "2025-10-20T09:00:00Z",
        "updatedAt": "2025-10-20T09:00:00Z",
    }
]

design_specifications = {
    "ds-001": {
        "id": "ds-001",
        "screenshotId": "ss-001",
        "createdAt": "2025-10-21T10:00:00Z",
        "updatedAt": "2025-10-21T10:00:00Z",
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
    "ds-002": {
        "id": "ds-002",
        "screenshotId": "ss-002",
        "createdAt": "2025-10-21T11:00:00Z",
        "updatedAt": "2025-10-21T11:00:00Z",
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
}
