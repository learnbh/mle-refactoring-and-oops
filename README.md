# Code Refactoring and Object-Oriented Programming

This repository is a hands-on learning path for writing cleaner Python code.  
It focuses on refactoring, core OOP concepts, and practical data validation with Pydantic.

## Learning Path

- [01 - Refactoring variables](01-refactoring-variables.ipynb): Learn the basics of variable refactoring through exercises on intent-revealing names, pronounceable naming, consistent vocabulary, and removing magic values. It also covers DRY, avoiding mental mapping, and using explanatory variables to make code easier to read.
- [02 - Refactoring functions](02-refactoring-functions.ipynb): Practice function refactoring by extracting reusable helpers, keeping functions focused on one task, and working at a single level of abstraction. The notebook also introduces clearer naming, type hints, avoiding side effects, using default arguments, removing boolean flags, and reducing parameter count.
- [03 - Object-oriented programming](03-object-oriented-programming.ipynb): Explore core OOP concepts including classes, objects, attributes, initializers, and methods. It also walks through encapsulation with getters and setters, inheritance, overridden methods, and hands-on exercises to reinforce the concepts.
- [04 - Pydantic](04-pydantic.ipynb): Get a practical introduction to Pydantic for data validation with typed models. The notebook covers type coercion, `ValidationError`, field and constrained types, strict types, custom validators in Pydantic v2, and model-building exercises.

This diagram mirrors the recommended learning order across the repository:

```mermaid
flowchart LR
    A["01 Refactoring variables"]
    B["02 Refactoring functions"]
    C["03 Object-oriented programming"]
    D["04 Pydantic"]

    A --> B --> C --> D
```

## Environment

Please make sure you **use this repository as a template** and set up a new virtual environment. You can use the following commands:

### **`macOS`**

```bash
  pyenv local 3.11.3
  python -m venv .venv
  source .venv/bin/activate
  python -m pip install --upgrade pip
  python -m pip install -r requirements.txt
  ```

### **`Windows`**

 For `PowerShell` CLI:

  ```PowerShell
  pyenv local 3.11.3
  python -m venv .venv
  .venv\Scripts\Activate.ps1
  python -m pip install --upgrade pip
  python -m pip install -r requirements.txt
  ```

  For `Git-Bash` CLI:

  ```bash
  pyenv local 3.11.3
  python -m venv .venv
  source .venv/Scripts/activate
  python -m pip install --upgrade pip
  python -m pip install -r requirements.txt
  ```

The [requirements.txt](requirements.txt) file contains all libraries and dependencies needed to execute the notebooks.

## Learning Objectives

By the end of this repository, you should be able to:

- Refactor variables and functions for readability and maintainability.
- Apply OOP concepts (classes, objects, encapsulation, inheritance) in Python.
- Build and validate structured data models with Pydantic.
