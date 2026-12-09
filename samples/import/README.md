# JSON Structure Import Extension Examples

This directory contains comprehensive examples demonstrating the JSON Structure Import Extension features. The Import Extension allows modular schema composition through the `$import` and `$importdefs` keywords.

## Examples Overview

The examples are organized in numbered directories, each containing a schema (`schema.struct.json`) and optionally example instances:

### Import Pattern Examples  
- **01-root-import/** - Direct root-level import of entire schemas
- **02-namespace-import/** - Namespace-qualified imports with prefixes (contains library schemas)
  - **person-library/** - Reusable person and contact information types
  - **financial-library/** - Reusable financial and payment types
- **03-importdefs-only/** - Importing only definitions without exposing root type
- **04-shadowing/** - Namespace shadowing and conflict resolution

## Key Features Demonstrated

### Import Mechanisms
- **`$import`**: Direct import of schemas with optional namespace prefixes
- **`$importdefs`**: Import only the definitions from external schemas
- **Namespace management**: Organize imported types under prefixed namespaces
- **Shadowing resolution**: Handle naming conflicts between imported schemas

### Advanced Patterns
- **Modular design**: Reusable library schemas for common types
- **Namespace organization**: Clean separation of imported type hierarchies
- **Local extensions**: Extending imported types with additional properties
- **Mixed imports**: Combining direct imports and definition-only imports
- **Offline resolution**: Import each library by its absolute `$id` and map that URI to a local file.

## Validation

Use the included PowerShell script to validate all examples:

```powershell
.\validate-imports.ps1
```

This script validates:
1. Library schemas for correctness
2. The four import example schemas
3. Each example instance against its schema

For example, from this directory, validate the namespace-import schema without
fetching either library:

```powershell
python -m json_structure.schema_validator --extended --allowimport `
  --importmap https://schemas.example.com/common/person=02-namespace-import/person-library/schema.struct.json `
  --importmap https://schemas.example.com/common/financial=02-namespace-import/financial-library/schema.struct.json `
  02-namespace-import/schema.struct.json
```

The instance validator takes the same two `--importmap` arguments. Only the
local filenames depend on the checkout; the import URIs do not change.