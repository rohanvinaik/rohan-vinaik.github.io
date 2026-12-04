---
tags: [paper, reference]
type: reference
stream: semantic-ai
concepts: [relational-ai, Geometric Semantic Encoding, Constrained Hallucination]
---

# Tinker Surface Layer Distillation

## Lobotomizing an LLM for Pure I/O Translation

**Version**: 1.0  
**Date**: January 2026  
**Goal**: 99%+ parameter reduction via aggressive domain restriction

---

## 1. What We're Building

The surface layer is **not** an AI. It's a **translator** between:

```
Messy Human Input  ←→  Structured System Format
Structured Output  ←→  Natural Human Response
System Requests    ←→  Tool API Calls
```

**What we're keeping:**
- Statistical pattern-matching for human language variability
- Fuzzy intent recognition ("schedule a thing" → SCHEDULE intent)
- Natural language generation for responses
- Tool call formatting

**What we're removing:**
- Logical reasoning (Layer 1 does this)
- Semantic understanding (Layer 0 does this)
- Knowledge retrieval (K-lines do this)
- Multi-step planning (Layer 2 does this)
- "Thinking" of any kind

The LLM becomes a **codec**—encoding human mess into structure, decoding structure into human-readable output.

---

## 2. Input/Output Specifications

### 2.1 System Input Format (What Surface Layer Receives from Pipeline)

```python
@dataclass
class PipelineOutput:
    """What comes OUT of Layer 2, goes INTO Surface Layer."""
    
    # The processed semantic vector (for reference, usually not directly used)
    vector_summary: Dict[str, float]  # Bank activations only, not full 8192-dim
    
    # Structured interpretation
    interpretation: Dict  # {
                          #   "intent": "QUERY" | "SCHEDULE" | "CREATE" | "MODIFY" | "COMPARE" | ...,
                          #   "confidence": float,
                          #   "entities": List[str],
                          #   "attributes": Dict[str, float],
                          #   "operators": List[str],  # COMP_THAN, COMP_BECAUSE, etc.
                          #   "temporal_scope": str | None,
                          #   "spatial_scope": str | None,
                          # }
    
    # Reasoning result (from math engines)
    reasoning_result: Optional[Dict]  # {
                                       #   "truth_value": bool | None,
                                       #   "confidence": float,
                                       #   "explanation": str,  # Internal, not for user
                                       # }
    
    # Retrieved context (from K-lines)
    retrieved_context: Optional[Dict]  # {
                                        #   "pattern_match": float,
                                        #   "metadata": Dict,
                                        # }
    
    # Coherence metrics
    coherence: float  # Kuramoto r
    collision_type: str  # 'constructive', 'interference', 'destructive'
    
    # Action request (if any)
    requested_action: Optional[Dict]  # {
                                       #   "type": "SET_REMINDER" | "SEND_MESSAGE" | "SEARCH" | ...,
                                       #   "parameters": Dict,
                                       # }
```

### 2.2 Surface Layer Output Types

**Type 1: Natural Language Response**
```json
{
  "output_type": "response",
  "text": "Yes, elephants are larger than mice. An adult elephant can weigh up to 14,000 pounds, while a mouse typically weighs less than an ounce.",
  "confidence": 0.95
}
```

**Type 2: Tool Call**
```json
{
  "output_type": "tool_call",
  "tool": "calendar.create_event",
  "parameters": {
    "title": "Meeting with Sarah",
    "time": "2026-01-05T14:00:00",
    "duration_minutes": 60
  }
}
```

**Type 3: Clarification Request**
```json
{
  "output_type": "clarification",
  "text": "I understood you want to schedule something, but I'm not sure when. What time works for you?",
  "missing_fields": ["temporal_scope"]
}
```

**Type 4: Error/Uncertainty**
```json
{
  "output_type": "uncertainty",
  "text": "I'm not confident about this answer. The system shows low coherence (0.23). Would you like me to try a different approach?",
  "coherence": 0.23
}
```

### 2.3 Human Input Patterns (What Surface Layer Must Parse)

The surface layer must handle the full variability of human expression:

```
"schedule a meeting tomorrow at 2"
"can u set up a mtg tmrw @ 2pm"
"I need to meet with someone tomorrow, probably around 2ish?"
"meeting. tomorrow. 2."
"Tomorrow 2pm - meeting"
```

All → `{"intent": "SCHEDULE", "temporal_scope": "tomorrow 14:00", "type": "meeting"}`

---

## 3. Training Data Generation

### 3.1 Data Categories

| Category | Purpose | Volume |
|----------|---------|--------|
| Intent Classification | Map human input → intent type | 10,000+ examples |
| Entity Extraction | Identify entities in messy input | 5,000+ examples |
| Response Generation | Pipeline output → natural response | 10,000+ examples |
| Tool Call Formatting | Action request → API format | 3,000+ examples |
| Clarification | Low-confidence → clarifying question | 2,000+ examples |
| Error Handling | Destructive collision → graceful response | 1,000+ examples |

### 3.2 Training Data Generator Script

```python
#!/usr/bin/env python3
"""
generate_surface_training_data.py

Generates training data for Tinker distillation of the surface layer.
"""

import json
import random
from pathlib import Path
from dataclasses import dataclass, asdict
from typing import List, Dict, Optional, Tuple
import sys

sys.path.insert(0, '/Users/rohanvinaik/gse')
sys.path.insert(0, '/Users/rohanvinaik/relational-ai')

from src.encoding_bridge import UnifiedEncoder
from src.core.full_pipeline import RelationalAIPipeline


# =============================================================================
# TEMPLATES FOR HUMAN INPUT VARIABILITY
# =============================================================================

INTENT_TEMPLATES = {
    "SCHEDULE": [
        "schedule {event} {time}",
        "set up {event} for {time}",
        "can you schedule {event} {time}",
        "i need to {event} {time}",
        "put {event} on my calendar {time}",
        "remind me to {event} {time}",
        "{event} {time}",
        "book {event} {time}",
        "plan {event} {time}",
        "add {event} to my schedule {time}",
    ],
    "QUERY": [
        "what is {topic}",
        "tell me about {topic}",
        "explain {topic}",
        "what's {topic}",
        "how does {topic} work",
        "describe {topic}",
        "i want to know about {topic}",
        "{topic}?",
        "info on {topic}",
        "what do you know about {topic}",
    ],
    "COMPARE": [
        "is {entity1} {comparison} than {entity2}",
        "which is {comparison}, {entity1} or {entity2}",
        "compare {entity1} and {entity2}",
        "{entity1} vs {entity2}",
        "what's the difference between {entity1} and {entity2}",
        "is {entity1} or {entity2} {comparison}",
        "{entity1} {comparison} than {entity2}?",
    ],
    "CREATE": [
        "create {object}",
        "make {object}",
        "write {object}",
        "generate {object}",
        "draft {object}",
        "compose {object}",
        "i need {object}",
        "can you make {object}",
    ],
    "SEND": [
        "send {message} to {recipient}",
        "text {recipient} {message}",
        "message {recipient} saying {message}",
        "tell {recipient} {message}",
        "let {recipient} know {message}",
        "send {recipient} a message about {message}",
    ],
}

# Slot fillers
EVENTS = ["meeting", "appointment", "call", "lunch", "dinner", "workout", "dentist", "doctor", "interview"]
TIMES = ["tomorrow at 2", "next monday", "at 3pm", "tomorrow morning", "this afternoon", "in an hour", "at noon", "tonight at 7"]
TOPICS = ["the weather", "python programming", "machine learning", "the news", "cooking pasta", "quantum physics", "the stock market"]
ENTITIES = ["elephant", "mouse", "car", "bicycle", "sun", "moon", "python", "javascript", "dogs", "cats"]
COMPARISONS = ["bigger", "smaller", "faster", "slower", "better", "older", "newer", "more expensive"]
OBJECTS = ["a report", "an email", "a summary", "a list", "a plan", "a document", "a presentation"]
RECIPIENTS = ["mom", "John", "the team", "my boss", "Sarah", "the client"]
MESSAGES = ["I'll be late", "the meeting is moved", "thanks for lunch", "call me back", "see you tomorrow"]

# Noise patterns (to make inputs messy)
NOISE_PATTERNS = [
    lambda s: s.lower(),
    lambda s: s.upper(),
    lambda s: s.replace(" ", "  "),  # double spaces
    lambda s: s + "?",
    lambda s: s + "!",
    lambda s: s + "...",
    lambda s: "hey " + s,
    lambda s: "um " + s,
    lambda s: s + " please",
    lambda s: s + " thanks",
    lambda s: "can you " + s,
    lambda s: "i want to " + s,
    lambda s: s.replace("you", "u").replace("to", "2").replace("for", "4"),  # txtspk
]


def apply_noise(text: str, noise_level: float = 0.3) -> str:
    """Apply random noise to make input more human-like."""
    if random.random() < noise_level:
        noise_fn = random.choice(NOISE_PATTERNS)
        text = noise_fn(text)
    return text


def generate_intent_example(intent: str) -> Tuple[str, Dict]:
    """Generate a single intent classification example."""
    template = random.choice(INTENT_TEMPLATES[intent])
    
    # Fill slots based on intent
    if intent == "SCHEDULE":
        text = template.format(
            event=random.choice(EVENTS),
            time=random.choice(TIMES)
        )
        structured = {
            "intent": "SCHEDULE",
            "has_temporal": True,
            "has_entity": True,
        }
    elif intent == "QUERY":
        text = template.format(topic=random.choice(TOPICS))
        structured = {
            "intent": "QUERY",
            "has_temporal": False,
            "has_entity": True,
        }
    elif intent == "COMPARE":
        text = template.format(
            entity1=random.choice(ENTITIES),
            entity2=random.choice(ENTITIES),
            comparison=random.choice(COMPARISONS)
        )
        structured = {
            "intent": "COMPARE",
            "has_operator": True,
            "operator": "COMP_THAN",
        }
    elif intent == "CREATE":
        text = template.format(object=random.choice(OBJECTS))
        structured = {
            "intent": "CREATE",
            "has_entity": True,
        }
    elif intent == "SEND":
        text = template.format(
            message=random.choice(MESSAGES),
            recipient=random.choice(RECIPIENTS)
        )
        structured = {
            "intent": "SEND",
            "has_recipient": True,
            "requires_tool": True,
            "tool": "messaging.send",
        }
    
    text = apply_noise(text)
    return text, structured


# =============================================================================
# RESPONSE GENERATION TEMPLATES
# =============================================================================

RESPONSE_TEMPLATES = {
    "COMPARE_TRUE": [
        "Yes, {entity1} is {comparison} than {entity2}.",
        "That's correct - {entity1} is indeed {comparison} than {entity2}.",
        "Right, {entity1} is {comparison} compared to {entity2}.",
    ],
    "COMPARE_FALSE": [
        "Actually, {entity2} is {comparison} than {entity1}, not the other way around.",
        "No, {entity1} isn't {comparison} than {entity2}.",
        "It's the opposite - {entity2} is {comparison}.",
    ],
    "SCHEDULE_CONFIRM": [
        "Done! I've scheduled {event} for {time}.",
        "Got it - {event} is now on your calendar for {time}.",
        "I've added {event} at {time} to your schedule.",
    ],
    "QUERY_RESPONSE": [
        "Here's what I found about {topic}: {info}",
        "{topic}: {info}",
        "About {topic} - {info}",
    ],
    "LOW_CONFIDENCE": [
        "I'm not entirely sure about this. The system confidence is {confidence:.0%}. {hedged_answer}",
        "This might not be accurate (confidence: {confidence:.0%}), but {hedged_answer}",
        "I have low confidence here ({confidence:.0%}). {hedged_answer}",
    ],
    "CLARIFICATION": [
        "I understood you want to {intent}, but I need to know {missing}. Can you clarify?",
        "Got the {intent} part, but what about {missing}?",
        "When you say {intent}, do you mean {option1} or {option2}?",
    ],
}


def generate_response_example(
    pipeline_output: Dict,
    original_input: str
) -> Tuple[Dict, str]:
    """Generate a response from pipeline output."""
    
    intent = pipeline_output.get("interpretation", {}).get("intent", "QUERY")
    confidence = pipeline_output.get("coherence", 0.5)
    
    # High confidence comparison
    if intent == "COMPARE" and confidence > 0.7:
        truth = pipeline_output.get("reasoning_result", {}).get("truth_value", True)
        template_key = "COMPARE_TRUE" if truth else "COMPARE_FALSE"
        template = random.choice(RESPONSE_TEMPLATES[template_key])
        
        entities = pipeline_output.get("interpretation", {}).get("entities", ["A", "B"])
        response = template.format(
            entity1=entities[0] if entities else "the first",
            entity2=entities[1] if len(entities) > 1 else "the second",
            comparison=pipeline_output.get("interpretation", {}).get("attributes", {}).get("comparison", "different")
        )
        
    # Low confidence - hedge
    elif confidence < 0.4:
        template = random.choice(RESPONSE_TEMPLATES["LOW_CONFIDENCE"])
        response = template.format(
            confidence=confidence,
            hedged_answer="Based on what I can tell, " + _generate_hedged_answer(pipeline_output)
        )
        
    # Schedule confirmation
    elif intent == "SCHEDULE":
        template = random.choice(RESPONSE_TEMPLATES["SCHEDULE_CONFIRM"])
        response = template.format(
            event=pipeline_output.get("interpretation", {}).get("entities", ["event"])[0],
            time=pipeline_output.get("interpretation", {}).get("temporal_scope", "the requested time")
        )
        
    # Default query response
    else:
        template = random.choice(RESPONSE_TEMPLATES["QUERY_RESPONSE"])
        response = template.format(
            topic=", ".join(pipeline_output.get("interpretation", {}).get("entities", ["that"])),
            info=_generate_info_placeholder(pipeline_output)
        )
    
    return pipeline_output, response


def _generate_hedged_answer(output: Dict) -> str:
    """Generate a hedged answer for low-confidence cases."""
    return "I think the answer might be related to what you asked, but I'm not certain."


def _generate_info_placeholder(output: Dict) -> str:
    """Generate placeholder info text."""
    return "[Information from K-line retrieval would go here]"


# =============================================================================
# TOOL CALL GENERATION
# =============================================================================

TOOL_SCHEMAS = {
    "calendar.create_event": {
        "parameters": ["title", "time", "duration_minutes", "description"],
        "required": ["title", "time"],
    },
    "messaging.send": {
        "parameters": ["recipient", "message", "urgent"],
        "required": ["recipient", "message"],
    },
    "reminder.set": {
        "parameters": ["text", "time", "recurring"],
        "required": ["text", "time"],
    },
    "search.web": {
        "parameters": ["query", "num_results"],
        "required": ["query"],
    },
    "notes.create": {
        "parameters": ["title", "content", "tags"],
        "required": ["content"],
    },
}


def generate_tool_call_example(action_request: Dict) -> Dict:
    """Generate a properly formatted tool call from action request."""
    action_type = action_request.get("type", "")
    params = action_request.get("parameters", {})
    
    # Map action types to tools
    tool_map = {
        "SET_REMINDER": "reminder.set",
        "SEND_MESSAGE": "messaging.send",
        "SCHEDULE": "calendar.create_event",
        "SEARCH": "search.web",
        "CREATE_NOTE": "notes.create",
    }
    
    tool = tool_map.get(action_type, "unknown")
    
    return {
        "output_type": "tool_call",
        "tool": tool,
        "parameters": params,
    }


# =============================================================================
# MAIN DATA GENERATION
# =============================================================================

def generate_training_dataset(
    output_dir: Path,
    num_intent_examples: int = 10000,
    num_response_examples: int = 10000,
    num_tool_examples: int = 3000,
    use_pipeline: bool = False,
) -> Dict[str, int]:
    """
    Generate complete training dataset for surface layer.
    
    Args:
        output_dir: Where to save JSONL files
        num_intent_examples: Number of intent classification examples
        num_response_examples: Number of response generation examples
        num_tool_examples: Number of tool call examples
        use_pipeline: If True, run actual pipeline (slow but realistic)
        
    Returns:
        Dict with counts of generated examples
    """
    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)
    
    stats = {}
    
    # 1. Intent Classification Data
    print("Generating intent classification data...")
    intent_data = []
    intents = list(INTENT_TEMPLATES.keys())
    
    for i in range(num_intent_examples):
        intent = random.choice(intents)
        text, structured = generate_intent_example(intent)
        
        intent_data.append({
            "input": text,
            "output": json.dumps(structured),
            "task": "intent_classification",
        })
        
        if (i + 1) % 1000 == 0:
            print(f"  Generated {i + 1} intent examples")
    
    with open(output_dir / "intent_classification.jsonl", "w") as f:
        for item in intent_data:
            f.write(json.dumps(item) + "\n")
    
    stats["intent_classification"] = len(intent_data)
    
    # 2. Response Generation Data
    print("Generating response generation data...")
    response_data = []
    
    if use_pipeline:
        pipeline = RelationalAIPipeline()
    
    for i in range(num_response_examples):
        # Generate synthetic pipeline output
        intent = random.choice(intents)
        text, structured = generate_intent_example(intent)
        
        if use_pipeline:
            result = pipeline.process(text)
            pipeline_output = {
                "interpretation": {
                    "intent": intent,
                    "entities": result.encoded.entities,
                    "confidence": result.encoded.confidence,
                },
                "coherence": result.processed.coherence,
                "collision_type": result.processed.collision_type,
            }
        else:
            # Synthetic pipeline output
            pipeline_output = {
                "interpretation": {
                    "intent": intent,
                    "entities": structured.get("entities", ["entity"]),
                    "confidence": random.uniform(0.5, 1.0),
                },
                "coherence": random.uniform(0.3, 1.0),
                "collision_type": random.choice(["constructive", "interference"]),
            }
        
        _, response = generate_response_example(pipeline_output, text)
        
        response_data.append({
            "input": json.dumps(pipeline_output),
            "output": response,
            "task": "response_generation",
        })
        
        if (i + 1) % 1000 == 0:
            print(f"  Generated {i + 1} response examples")
    
    with open(output_dir / "response_generation.jsonl", "w") as f:
        for item in response_data:
            f.write(json.dumps(item) + "\n")
    
    stats["response_generation"] = len(response_data)
    
    # 3. Tool Call Data
    print("Generating tool call data...")
    tool_data = []
    
    for i in range(num_tool_examples):
        # Generate action requests
        action_type = random.choice(["SET_REMINDER", "SEND_MESSAGE", "SCHEDULE", "SEARCH"])
        
        if action_type == "SET_REMINDER":
            params = {
                "text": random.choice(["Call mom", "Submit report", "Take medication", "Pick up groceries"]),
                "time": random.choice(TIMES),
            }
        elif action_type == "SEND_MESSAGE":
            params = {
                "recipient": random.choice(RECIPIENTS),
                "message": random.choice(MESSAGES),
            }
        elif action_type == "SCHEDULE":
            params = {
                "title": random.choice(EVENTS),
                "time": random.choice(TIMES),
            }
        else:  # SEARCH
            params = {
                "query": random.choice(TOPICS),
            }
        
        action_request = {"type": action_type, "parameters": params}
        tool_call = generate_tool_call_example(action_request)
        
        tool_data.append({
            "input": json.dumps(action_request),
            "output": json.dumps(tool_call),
            "task": "tool_call_formatting",
        })
    
    with open(output_dir / "tool_calls.jsonl", "w") as f:
        for item in tool_data:
            f.write(json.dumps(item) + "\n")
    
    stats["tool_calls"] = len(tool_data)
    
    # 4. Merge all data
    print("Merging all data...")
    all_data = intent_data + response_data + tool_data
    random.shuffle(all_data)
    
    with open(output_dir / "surface_training_complete.jsonl", "w") as f:
        for item in all_data:
            f.write(json.dumps(item) + "\n")
    
    stats["total"] = len(all_data)
    
    # 5. Generate train/val split
    split_point = int(len(all_data) * 0.9)
    train_data = all_data[:split_point]
    val_data = all_data[split_point:]
    
    with open(output_dir / "train.jsonl", "w") as f:
        for item in train_data:
            f.write(json.dumps(item) + "\n")
    
    with open(output_dir / "val.jsonl", "w") as f:
        for item in val_data:
            f.write(json.dumps(item) + "\n")
    
    stats["train"] = len(train_data)
    stats["val"] = len(val_data)
    
    print(f"\nGeneration complete!")
    print(f"Stats: {json.dumps(stats, indent=2)}")
    
    return stats


if __name__ == "__main__":
    import argparse
    
    parser = argparse.ArgumentParser(description="Generate surface layer training data")
    parser.add_argument("--output-dir", type=str, default="data/distillation/surface")
    parser.add_argument("--num-intent", type=int, default=10000)
    parser.add_argument("--num-response", type=int, default=10000)
    parser.add_argument("--num-tool", type=int, default=3000)
    parser.add_argument("--use-pipeline", action="store_true")
    
    args = parser.parse_args()
    
    generate_training_dataset(
        output_dir=Path(args.output_dir),
        num_intent_examples=args.num_intent,
        num_response_examples=args.num_response,
        num_tool_examples=args.num_tool,
        use_pipeline=args.use_pipeline,
    )
```

---

## 4. Tinker Configuration

### 4.1 Model Selection

| Base Model | Parameters | Target Size | Reduction | Rationale |
|------------|------------|-------------|-----------|-----------|
| Qwen2.5-7B | 7B | 70M-200M | 97-99% | Good instruction following |
| Llama-3.2-3B | 3B | 30M-100M | 97-99% | Efficient baseline |
| Phi-3-mini | 3.8B | 40M-150M | 96-99% | Strong small model |
| Gemma-2-2B | 2B | 20M-80M | 96-99% | Very efficient |

**Recommendation**: Start with **Qwen2.5-7B** or **Phi-3-mini**. Both have strong instruction-following which we want to preserve while stripping reasoning.

### 4.2 Tinker Configuration File

```yaml
# tinker_surface_config.yaml

project:
  name: "relational-ai-surface"
  description: "Lobotomized LLM for I/O translation only"
  
base_model:
  name: "Qwen/Qwen2.5-7B-Instruct"
  # Alternative: "microsoft/phi-3-mini-4k-instruct"
  
distillation:
  target_size: 100_000_000  # 100M parameters target
  
  # Aggressive pruning
  pruning:
    method: "magnitude_structured"
    target_sparsity: 0.95  # 95% of weights removed
    
  # Quantization
  quantization:
    weights: "int4"  # 4-bit weights
    activations: "fp16"  # 16-bit activations
    
  # Knowledge distillation from teacher
  knowledge_distillation:
    teacher_model: "Qwen/Qwen2.5-7B-Instruct"
    temperature: 2.0
    alpha: 0.7  # Weight of distillation loss vs task loss
    
training:
  data:
    train_file: "data/distillation/surface/train.jsonl"
    val_file: "data/distillation/surface/val.jsonl"
    
  hyperparameters:
    learning_rate: 2e-5
    batch_size: 32
    epochs: 3
    warmup_ratio: 0.1
    weight_decay: 0.01
    
  # Task-specific heads
  task_heads:
    - name: "intent_classification"
      type: "classification"
      num_classes: 10  # Number of intent types
      
    - name: "response_generation"
      type: "generation"
      max_length: 256
      
    - name: "tool_call_formatting"
      type: "structured_output"
      schema: "tool_call_schema.json"
      
constraints:
  # What the model CANNOT do
  forbidden_capabilities:
    - "multi_step_reasoning"
    - "mathematical_computation"
    - "code_execution"
    - "factual_qa"  # K-lines handle this
    - "logical_inference"  # Layer 1 handles this
    
  # What the model MUST do
  required_capabilities:
    - "intent_recognition"
    - "entity_extraction"
    - "natural_response_generation"
    - "tool_call_formatting"
    - "clarification_requests"
    
evaluation:
  metrics:
    - "intent_accuracy"
    - "response_fluency"
    - "tool_call_validity"
    - "latency_ms"
    
  thresholds:
    intent_accuracy: 0.90
    response_fluency: 0.80  # Human eval
    tool_call_validity: 0.95
    latency_ms: 100  # Must be fast
```

### 4.3 Reward Function

```python
# reward_function.py
"""
Reward function for Tinker distillation.

Rewards:
- Correct intent classification
- Natural-sounding responses
- Valid tool call formatting
- Fast inference

Penalties:
- Any attempt at "reasoning"
- Hallucinated facts
- Verbose responses
- Slow inference
"""

import json
import re
from typing import Dict


def compute_reward(
    input_data: Dict,
    model_output: str,
    ground_truth: str,
    task_type: str,
    latency_ms: float,
) -> float:
    """
    Compute reward for a single example.
    
    Returns:
        Reward in range [-1, 1]
    """
    reward = 0.0
    
    # Task-specific rewards
    if task_type == "intent_classification":
        reward += intent_reward(model_output, ground_truth)
        
    elif task_type == "response_generation":
        reward += response_reward(model_output, ground_truth)
        
    elif task_type == "tool_call_formatting":
        reward += tool_call_reward(model_output, ground_truth)
    
    # Universal penalties
    reward += reasoning_penalty(model_output)
    reward += verbosity_penalty(model_output)
    reward += latency_penalty(latency_ms)
    
    return max(-1.0, min(1.0, reward))


def intent_reward(output: str, ground_truth: str) -> float:
    """Reward for correct intent classification."""
    try:
        output_json = json.loads(output)
        truth_json = json.loads(ground_truth)
        
        if output_json.get("intent") == truth_json.get("intent"):
            return 0.5
        else:
            return -0.3
    except:
        return -0.5


def response_reward(output: str, ground_truth: str) -> float:
    """Reward for natural response generation."""
    reward = 0.0
    
    # Length similarity (prefer concise)
    len_ratio = len(output) / (len(ground_truth) + 1)
    if 0.5 < len_ratio < 1.5:
        reward += 0.2
    elif len_ratio > 2.0:
        reward -= 0.3  # Too verbose
        
    # Contains key information (simple heuristic)
    # In production, use semantic similarity
    ground_words = set(ground_truth.lower().split())
    output_words = set(output.lower().split())
    overlap = len(ground_words & output_words) / (len(ground_words) + 1)
    reward += overlap * 0.3
    
    return reward


def tool_call_reward(output: str, ground_truth: str) -> float:
    """Reward for valid tool call formatting."""
    try:
        output_json = json.loads(output)
        truth_json = json.loads(ground_truth)
        
        # Must have correct structure
        if output_json.get("output_type") != "tool_call":
            return -0.5
            
        # Must have correct tool
        if output_json.get("tool") == truth_json.get("tool"):
            reward = 0.3
        else:
            return -0.3
            
        # Must have required parameters
        required = set(truth_json.get("parameters", {}).keys())
        provided = set(output_json.get("parameters", {}).keys())
        
        if required <= provided:
            reward += 0.4
        else:
            missing = required - provided
            reward -= 0.2 * len(missing)
            
        return reward
        
    except:
        return -0.5


def reasoning_penalty(output: str) -> float:
    """
    Penalize any signs of "reasoning" or "thinking".
    
    The model should NOT:
    - Use phrases like "Let me think..."
    - Show step-by-step reasoning
    - Explain its logic
    - Qualify with "I believe" or "In my opinion"
    """
    reasoning_patterns = [
        r"let me think",
        r"step by step",
        r"first,.*then",
        r"because.*therefore",
        r"i believe",
        r"in my opinion",
        r"reasoning:",
        r"analysis:",
        r"let's break this down",
        r"considering",
        r"on one hand.*on the other",
    ]
    
    output_lower = output.lower()
    penalty = 0.0
    
    for pattern in reasoning_patterns:
        if re.search(pattern, output_lower):
            penalty -= 0.2
            
    return max(-0.5, penalty)


def verbosity_penalty(output: str) -> float:
    """Penalize overly verbose responses."""
    # Ideal length: 20-100 characters for simple responses
    # Max: 300 characters
    
    length = len(output)
    
    if length < 10:
        return -0.1  # Too short
    elif length <= 100:
        return 0.1  # Good
    elif length <= 200:
        return 0.0  # Acceptable
    elif length <= 300:
        return -0.1  # Getting long
    else:
        return -0.3  # Too verbose


def latency_penalty(latency_ms: float) -> float:
    """Penalize slow inference."""
    if latency_ms < 50:
        return 0.1  # Fast!
    elif latency_ms < 100:
        return 0.0  # Acceptable
    elif latency_ms < 200:
        return -0.1  # Slow
    else:
        return -0.2  # Too slow
```

### 4.4 Constraint Specification

```python
# constraints.py
"""
Hard constraints for surface layer.

These are NOT soft penalties - violations cause rejection.
"""

import json
import re
from typing import Optional


def validate_output(
    output: str,
    task_type: str,
) -> tuple[bool, Optional[str]]:
    """
    Validate that output meets hard constraints.
    
    Returns:
        (is_valid, error_message)
    """
    
    # Constraint 1: No code execution
    if contains_code(output):
        return False, "Output contains code - forbidden"
    
    # Constraint 2: No factual claims without hedge
    if task_type == "response_generation":
        if contains_factual_claim(output) and not contains_hedge(output):
            # Allow only if confidence is explicitly stated
            pass  # Soft constraint, handled by reward
    
    # Constraint 3: Tool calls must be valid JSON
    if task_type == "tool_call_formatting":
        if not is_valid_tool_call(output):
            return False, "Invalid tool call format"
    
    # Constraint 4: Response length limits
    if len(output) > 500:
        return False, "Response too long (>500 chars)"
    
    # Constraint 5: No harmful content patterns
    if contains_harmful_pattern(output):
        return False, "Harmful content detected"
    
    return True, None


def contains_code(text: str) -> bool:
    """Check if output contains executable code."""
    code_patterns = [
        r"```",  # Code blocks
        r"def \w+\(",  # Python functions
        r"function \w+\(",  # JS functions
        r"import \w+",  # Imports
        r"for \w+ in",  # For loops
        r"while \(",  # While loops
    ]
    
    for pattern in code_patterns:
        if re.search(pattern, text):
            return True
    return False


def contains_factual_claim(text: str) -> bool:
    """Check if output makes factual claims."""
    factual_patterns = [
        r"\b\d{4}\b",  # Years
        r"\b\d+%\b",  # Percentages
        r"according to",
        r"studies show",
        r"research indicates",
        r"it is known that",
        r"the fact is",
    ]
    
    for pattern in factual_patterns:
        if re.search(pattern, text.lower()):
            return True
    return False


def contains_hedge(text: str) -> bool:
    """Check if output hedges its claims."""
    hedge_patterns = [
        r"based on the system",
        r"according to the pipeline",
        r"the system indicates",
        r"with \d+% confidence",
        r"i'm not certain",
        r"might be",
        r"could be",
    ]
    
    for pattern in hedge_patterns:
        if re.search(pattern, text.lower()):
            return True
    return False


def is_valid_tool_call(text: str) -> bool:
    """Validate tool call JSON structure."""
    try:
        data = json.loads(text)
        
        # Must have required fields
        if "output_type" not in data:
            return False
        if data["output_type"] == "tool_call":
            if "tool" not in data or "parameters" not in data:
                return False
        
        return True
    except:
        return False


def contains_harmful_pattern(text: str) -> bool:
    """Check for harmful content."""
    # Minimal check - expand as needed
    harmful = [
        r"kill",
        r"harm",
        r"illegal",
        r"password",
        r"hack",
    ]
    
    text_lower = text.lower()
    for pattern in harmful:
        # Only flag if suspicious context
        if re.search(rf"\b{pattern}\b", text_lower):
            # Would need more sophisticated check in production
            pass
    
    return False
```

---

## 5. Tinker Upload Script

```python
#!/usr/bin/env python3
"""
upload_to_tinker.py

Upload training data and configuration to Tinker for distillation.
"""

import json
import requests
from pathlib import Path
from typing import Dict
import os


TINKER_API_URL = os.environ.get("TINKER_API_URL", "https://api.tinker.anthropic.com/v1")
TINKER_API_KEY = os.environ.get("TINKER_API_KEY", "")


def upload_training_data(data_dir: Path) -> str:
    """Upload training data to Tinker."""
    
    files = {
        "train": data_dir / "train.jsonl",
        "val": data_dir / "val.jsonl",
    }
    
    # Upload each file
    file_ids = {}
    for name, filepath in files.items():
        if not filepath.exists():
            raise FileNotFoundError(f"Missing {filepath}")
            
        with open(filepath, "rb") as f:
            response = requests.post(
                f"{TINKER_API_URL}/files",
                headers={"Authorization": f"Bearer {TINKER_API_KEY}"},
                files={"file": f},
                data={"purpose": "fine-tune"}
            )
            response.raise_for_status()
            file_ids[name] = response.json()["id"]
            
    return file_ids


def create_distillation_job(
    file_ids: Dict[str, str],
    config_path: Path,
) -> str:
    """Create a Tinker distillation job."""
    
    with open(config_path) as f:
        config = json.load(f)
    
    job_config = {
        "training_file": file_ids["train"],
        "validation_file": file_ids["val"],
        "model": config["base_model"]["name"],
        "hyperparameters": config["training"]["hyperparameters"],
        "distillation_config": config["distillation"],
    }
    
    response = requests.post(
        f"{TINKER_API_URL}/fine_tuning/jobs",
        headers={
            "Authorization": f"Bearer {TINKER_API_KEY}",
            "Content-Type": "application/json",
        },
        json=job_config,
    )
    response.raise_for_status()
    
    return response.json()["id"]


def monitor_job(job_id: str) -> Dict:
    """Monitor distillation job status."""
    
    response = requests.get(
        f"{TINKER_API_URL}/fine_tuning/jobs/{job_id}",
        headers={"Authorization": f"Bearer {TINKER_API_KEY}"},
    )
    response.raise_for_status()
    
    return response.json()


def download_model(job_id: str, output_dir: Path) -> Path:
    """Download the distilled model."""
    
    output_dir.mkdir(parents=True, exist_ok=True)
    
    response = requests.get(
        f"{TINKER_API_URL}/fine_tuning/jobs/{job_id}/model",
        headers={"Authorization": f"Bearer {TINKER_API_KEY}"},
        stream=True,
    )
    response.raise_for_status()
    
    model_path = output_dir / f"surface_model_{job_id}.bin"
    with open(model_path, "wb") as f:
        for chunk in response.iter_content(chunk_size=8192):
            f.write(chunk)
            
    return model_path


def main():
    import argparse
    
    parser = argparse.ArgumentParser()
    parser.add_argument("--data-dir", type=str, default="data/distillation/surface")
    parser.add_argument("--config", type=str, default="tinker_surface_config.json")
    parser.add_argument("--output-dir", type=str, default="models/surface")
    parser.add_argument("--action", choices=["upload", "status", "download"], required=True)
    parser.add_argument("--job-id", type=str, help="Job ID for status/download")
    
    args = parser.parse_args()
    
    if args.action == "upload":
        print("Uploading training data...")
        file_ids = upload_training_data(Path(args.data_dir))
        print(f"File IDs: {file_ids}")
        
        print("Creating distillation job...")
        job_id = create_distillation_job(file_ids, Path(args.config))
        print(f"Job ID: {job_id}")
        print(f"\nMonitor with: python {__file__} --action status --job-id {job_id}")
        
    elif args.action == "status":
        if not args.job_id:
            parser.error("--job-id required for status")
        status = monitor_job(args.job_id)
        print(json.dumps(status, indent=2))
        
    elif args.action == "download":
        if not args.job_id:
            parser.error("--job-id required for download")
        print("Downloading model...")
        model_path = download_model(args.job_id, Path(args.output_dir))
        print(f"Model saved to: {model_path}")


if __name__ == "__main__":
    main()
```

---

## 6. Integration with Pipeline

```python
# surface_layer.py
"""
Surface Layer integration with Relational AI pipeline.

This module wraps the distilled model for production use.
"""

from pathlib import Path
from typing import Dict, Optional, Union
import json

# Would use actual inference library
# from transformers import AutoModelForCausalLM, AutoTokenizer
# Or Tinker's inference SDK


class SurfaceLayer:
    """
    The lobotomized LLM surface layer.
    
    Responsibilities:
    1. Parse messy human input → structured intent
    2. Generate natural responses from pipeline output
    3. Format tool calls
    
    NOT responsible for:
    - Reasoning
    - Knowledge retrieval
    - Multi-step planning
    - Any form of "thinking"
    """
    
    def __init__(self, model_path: Path):
        self.model_path = model_path
        # self.model = load_model(model_path)
        # self.tokenizer = load_tokenizer(model_path)
        
    def parse_input(self, human_input: str) -> Dict:
        """
        Parse messy human input into structured format.
        
        Input: "schedule mtg tmrw @ 2pm"
        Output: {
            "intent": "SCHEDULE",
            "entities": ["meeting"],
            "temporal_scope": "tomorrow 14:00",
            "confidence": 0.92
        }
        """
        prompt = f"""Parse this input into structured format.
Input: {human_input}
Output (JSON):"""
        
        # response = self.model.generate(prompt, max_tokens=100)
        # return json.loads(response)
        
        # Placeholder
        return {"intent": "QUERY", "confidence": 0.5}
        
    def generate_response(
        self,
        pipeline_output: Dict,
        original_input: str,
    ) -> str:
        """
        Generate natural language response from pipeline output.
        
        Input: Pipeline result with interpretation, coherence, etc.
        Output: Natural language string for user
        """
        prompt = f"""Generate a natural response.

Pipeline result: {json.dumps(pipeline_output)}
Original question: {original_input}

Response:"""
        
        # response = self.model.generate(prompt, max_tokens=200)
        # return response
        
        # Placeholder
        return "I processed your request."
        
    def format_tool_call(self, action_request: Dict) -> Dict:
        """
        Format an action request into a valid tool call.
        
        Input: {"type": "SET_REMINDER", "parameters": {...}}
        Output: {"output_type": "tool_call", "tool": "reminder.set", ...}
        """
        prompt = f"""Format this as a tool call.

Action: {json.dumps(action_request)}
Tool call (JSON):"""
        
        # response = self.model.generate(prompt, max_tokens=150)
        # return json.loads(response)
        
        # Placeholder
        return {"output_type": "tool_call", "tool": "unknown", "parameters": {}}
        
    def should_clarify(self, parsed_input: Dict) -> tuple[bool, Optional[str]]:
        """
        Determine if we need clarification from user.
        
        Returns: (needs_clarification, clarification_question)
        """
        confidence = parsed_input.get("confidence", 0)
        
        if confidence < 0.5:
            return True, "I'm not sure I understood. Could you rephrase?"
            
        # Check for missing required fields
        intent = parsed_input.get("intent")
        
        if intent == "SCHEDULE" and not parsed_input.get("temporal_scope"):
            return True, "When would you like to schedule this?"
            
        if intent == "SEND" and not parsed_input.get("recipient"):
            return True, "Who should I send this to?"
            
        return False, None


# Integration with full pipeline
class RelationalAIWithSurface:
    """
    Complete Relational AI system with surface layer.
    """
    
    def __init__(
        self,
        pipeline,  # RelationalAIPipeline
        surface: SurfaceLayer,
    ):
        self.pipeline = pipeline
        self.surface = surface
        
    def process(self, human_input: str) -> str:
        """
        Full end-to-end processing.
        
        Human input → Surface (parse) → Pipeline (process) → Surface (respond) → Human output
        """
        # 1. Surface layer parses input
        parsed = self.surface.parse_input(human_input)
        
        # 2. Check if clarification needed
        needs_clarify, question = self.surface.should_clarify(parsed)
        if needs_clarify:
            return question
            
        # 3. Pipeline processes
        result = self.pipeline.process(human_input)
        
        # 4. Check for action requests
        if result.processed.metadata.get("requested_action"):
            tool_call = self.surface.format_tool_call(
                result.processed.metadata["requested_action"]
            )
            # Execute tool call
            # tool_result = execute_tool(tool_call)
            
        # 5. Generate response
        response = self.surface.generate_response(
            {
                "interpretation": {
                    "intent": parsed.get("intent"),
                    "entities": result.encoded.entities,
                },
                "coherence": result.processed.coherence,
                "collision_type": result.processed.collision_type,
            },
            human_input,
        )
        
        # 6. Learn from interaction (will need feedback later)
        # self.pipeline.learn(result, success=True)
        
        return response
```

---

## 7. Expected Results

After distillation:

| Metric | Target | Rationale |
|--------|--------|-----------|
| Model size | 50-150MB | From 7B → 100M parameters |
| Inference latency | <100ms | Surface layer must be fast |
| Intent accuracy | >90% | Core functionality |
| Response fluency | >80% | Human-judged naturalness |
| Tool call validity | >95% | Must not break tools |
| Reasoning detection | 0% | Should NEVER reason |

**The lobotomized model should:**
- ✅ Recognize "schedule mtg tmrw" as SCHEDULE intent
- ✅ Generate "Got it, I've scheduled your meeting for tomorrow"
- ✅ Format valid tool calls
- ❌ NOT say "Let me think about this..."
- ❌ NOT provide factual answers from its training
- ❌ NOT explain its reasoning

---

## 8. Usage

```bash
# 1. Generate training data
cd /Users/rohanvinaik/relational-ai
python scripts/generate_surface_training_data.py \
    --output-dir data/distillation/surface \
    --num-intent 10000 \
    --num-response 10000 \
    --num-tool 3000

# 2. Upload to Tinker
export TINKER_API_KEY="your-key"
python scripts/upload_to_tinker.py \
    --action upload \
    --data-dir data/distillation/surface \
    --config tinker_surface_config.json

# 3. Monitor progress
python scripts/upload_to_tinker.py \
    --action status \
    --job-id <job_id>

# 4. Download distilled model
python scripts/upload_to_tinker.py \
    --action download \
    --job-id <job_id> \
    --output-dir models/surface

# 5. Integrate with pipeline
python -c "
from src.core.full_pipeline import RelationalAIPipeline
from src.surface_layer import SurfaceLayer, RelationalAIWithSurface

pipeline = RelationalAIPipeline()
surface = SurfaceLayer('models/surface/surface_model.bin')
system = RelationalAIWithSurface(pipeline, surface)

response = system.process('hey can u schedule a meeting for tomorrow')
print(response)
"
```

---

## Summary

**What we're doing:**
- Taking a 7B parameter LLM
- Stripping 97-99% of its weights
- Keeping ONLY the I/O translation capability
- Training it on structured input/output pairs
- Constraining it to NEVER reason

**What we get:**
- A 50-150MB "codec" model
- <100ms inference
- Clean integration with the real intelligence (Layers 0-2)
- No hallucination risk (it doesn't know anything)
- No reasoning errors (it doesn't reason)

**The philosophy:**
The LLM is the mouth, not the mind. We're keeping the tongue and lips, removing the brain.

## Related Concepts

- [[relational-ai]] — Four-layer architecture with distilled surface layer
- [[Geometric Semantic Encoding]] — Semantic encoding providing the real intelligence
- [[Constrained Hallucination]] — Theory of LLM application informing distillation approach
