# 📊 Sample JSON Data - Quick Reference

## Available Sample Datasets

### 🏕️ Original Samples (Simple)
**Domain**: Camp Management System  
**Stories**: 2  
**Files**:
- `manual_classes.json` - Manual analysis
- `llm_classes.json` - LLM analysis

**Use Case**: Quick testing with minimal data

---

### 🛒 E-Commerce System (Comprehensive)
**Domain**: Online Shopping Platform  
**Stories**: 4 (Browsing, Checkout, Admin, Shipping)  
**Files**:
- `sample_manual_classes.json` - Manual analysis (5.5 KB)
- `sample_llm_classes.json` - LLM analysis (4.8 KB)

**Key Features**:
- Product catalog management
- Shopping cart & checkout flow
- Order processing & payment
- Shipping & tracking
- Admin product management

**Testing Focus**:
- Missing classes (LLM misses `Inventory` in Story 1)
- Different naming conventions (`PaymentGateway` vs `PaymentProcessor`)
- Relationship variations
- Complex multi-story comparison

---

### 📚 Library Management System (Alternative)
**Domain**: Library Book Management  
**Stories**: 3 (Catalog, Borrowing, Search)  
**Files**:
- `sample_library_manual.json` - Manual analysis (3.7 KB)
- `sample_library_llm.json` - LLM analysis (3.4 KB)

**Key Features**:
- Book cataloging with ISBN
- Member borrowing & returns
- Fine calculation
- Search by author/genre

**Testing Focus**:
- Terminology differences (`Member` vs `User`, `BookCopy` vs `PhysicalBook`)
- Simplified vs detailed modeling
- Different relationship semantics

---

## How to Test

### 1. **Quick Test** (Camp System)
```
Manual File:  manual_classes.json
LLM File:     llm_classes.json
Time:         < 1 minute
```

### 2. **Comprehensive Test** (E-Commerce)
```
Manual File:  sample_manual_classes.json
LLM File:     sample_llm_classes.json
Time:         2-3 minutes
Expected:     ~75-85% F1-Score
```

### 3. **Alternative Domain** (Library)
```
Manual File:  sample_library_manual.json
LLM File:     sample_library_llm.json
Time:         1-2 minutes
```

---

## Using the Application

1. **Open Frontend**: http://127.0.0.1:3000
2. **Upload Files**:
   - Left side: Manual/Reference JSON
   - Right side: LLM/Comparison JSON
3. **Click "Upload & Compare"**
4. **View Results**:
   - Overall metrics (Precision, Recall, F1)
   - Story-by-story comparison
   - Class matches and differences
   - Relationship analysis

---

## Expected Comparison Results

### E-Commerce Dataset
```
✅ Classes Found: ~12-15 matches
⚠️  Missing in LLM: ~3-5 classes
⚠️  Extra in LLM: ~2-3 classes
🔗 Relationship Matches: ~70-80%
📊 F1-Score: ~75-85%
```

### Library Dataset
```
✅ Classes Found: ~8-10 matches
⚠️  Missing in LLM: ~2-3 classes
⚠️  Extra in LLM: ~1-2 classes
🔗 Relationship Matches: ~65-75%
📊 F1-Score: ~70-80%
```

---

## File Locations

All JSON files are in:
```
class-comparer/
├── manual_classes.json              # Original - Camp (Manual)
├── llm_classes.json                 # Original - Camp (LLM)
├── sample_manual_classes.json       # E-Commerce (Manual)
├── sample_llm_classes.json          # E-Commerce (LLM)
├── sample_library_manual.json       # Library (Manual)
├── sample_library_llm.json          # Library (LLM)
└── SAMPLE_DATA_README.md            # Detailed documentation
```

---

## Creating Your Own Data

Use this JSON structure:
```json
{
    "Your_Dataset_Name": {
        "stories": [
            {
                "story_id": 1,
                "classes": ["Class1", "Class2"],
                "relationships": [
                    {
                        "source": "Class1",
                        "relation": "verb",
                        "target": "Class2"
                    }
                ]
            }
        ]
    }
}
```

**Tips**:
- Use descriptive class names (PascalCase recommended)
- Use clear relationship verbs (e.g., "creates", "manages", "has")
- Each story should be self-contained
- Test with 2-5 stories for best results

---

## Troubleshooting

**❌ JSON Parse Error**
- Validate JSON syntax at https://jsonlint.com
- Check for missing commas or brackets
- Ensure all strings use double quotes

**❌ No Results**
- Ensure both files have the same dataset name
- Check that story_id values match
- Verify classes array is not empty

**❌ Low Similarity Scores**
- Check for spelling differences
- Verify case sensitivity
- Review relationship verb variations

---

📝 For more details, see `SAMPLE_DATA_README.md`
