# Model-Agentic Driven Engineering ("MADE")

> A Model Driven Engineering ("MDE") inspired software development methodology, that shares the same benefits of
> using high level model driven artifacts for design, but uses AI agentic approaches to address its challenges.
> In particular, the use of generative AI addresses the insufficiencies often experienced when using the model
> transformation and code generators found in traditional MDE approaches. 

The premise of MADE is that platform neutral specifications (written in natural language prose combined with more
formalized _model_ definitions), are combined with a platform specific profile to fully generate the code for a
software system. Code generation occurs for each component (following a generation pipeline), and ultimately, code
is considered commodity to the specification. When addressing issues or bugs in the future, the fix should be captured
as a change in the specification and the affected components regenerated.

The specifications must outline the constraints, invariants, and tests that are required for the software system. This
leads to:

- **tests** that capture the intended _behavior_ without over specifying an implementation,
- **models** that define crisp _boundaries_ between components, and
- **specifications** that communicate _intent_ clearly.

## The MADE Activity Pipeline

![MADE Activities](./made.svg)

### `specifying` Activity

In this activity, the user (with or without AI agent collaboration), will write specifications for a software
system, its containers, and their components. They maintain the following folder structure rooted from the `.made`
folder in the root of the target repository:

```
spec
├── [softwareSystem]                          # Software System
│   ├── spec.md                               # High level specification of the software system
│   └── spec
│       ├── [container]                       # Container
│       │   ├── spec.md                       # High level specification of the container that is part of the software system
│       │   ├── shape.json                    # Model types that can be made reference to in the adjacent specification
│       │   ├── spec
│       │   │   ├── [component]               # Component
│       │   │   │   ├── spec.md               # High level specification of a component that is part of the container
│       │   │   │   ├── shape.json            # Model types
│       │   │   │   └── spec
│       │   │   │       ├── [inner-component] # Component (inner child)
│       │   │   │       │   ├── spec.md
│       │   │   │       │   └── shape.json
│       │   │   │       └── [...]
│       │   │   └── [...]
│       │   └── [...]
│       └── [...]
└── [...]
```

`shape.json` files conform to the `shape.schema.json` JSON schema file.

### `scheduling` Activity

TODO.

### `synthesizing` Activity

Focusing on an individual component or container, the AI agent will synthesize a plan for how the code should be
generated. The synthesis will ingest both the specification and the shapes captured in the model, combine it with
elements from the `platform-profile`, and produce a design that is then captured in two outputs:

- **plan.md** - The detailed plan for how the code should be generated.  
  Future activities will consume this file as part of implementation and review.
- **outline.md** - A summary level version of the plan for easier review by the user.

The AI agent is free to produce a design in any way it feels is appropriate. It must however follow, any model
level details defined in the `shape.json` files since these are the architectural contracts that must be preserved.
Close attention should be paid to the constraints, invariants, and example tests defined in the specification.

### `implementing` Activity

Once the user has reviewed the planning artifacts produced by synthesizing, the AI agent then follows the produced
`plan.md` file and generates the code.

### `reviewing` Activity

Once the generated code is complete, and the tests are passing, a review pass should be made to ensure that the
code followed the instructions.
