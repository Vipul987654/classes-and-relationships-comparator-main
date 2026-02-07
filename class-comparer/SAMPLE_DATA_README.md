# Sample JSON Data for Class Comparer

This directory contains sample JSON files to test the Class Comparer application.

## Files

### 1. `sample_manual_classes.json` - Manual Analysis
This represents classes and relationships identified by a human analyst.

### 2. `sample_llm_classes.json` - LLM-Generated Analysis
This represents classes and relationships identified by an AI/LLM system.

## E-Commerce System Example

The sample data models an **E-Commerce System** with 4 user stories:

### Story 1: Product Browsing & Cart Management
- **Manual**: Includes `Inventory` class for stock tracking
- **LLM**: Omits `Inventory` (showing a potential oversight)
- **Classes**: User, Product, ShoppingCart, CartItem, (Inventory)

### Story 2: Order Creation & Payment
- **Manual**: Uses `PaymentGateway` for processing
- **LLM**: Uses `PaymentProcessor` (different terminology)
- **Classes**: User, ShoppingCart, Order, Payment, PaymentGateway/PaymentProcessor

### Story 3: Product Management (Admin)
- **Manual**: Separates `Inventory` and `PriceHistory`
- **LLM**: Uses simplified `Stock` class, adds extra tracking relationship
- **Classes**: Admin, Product, Category, ProductImage, Inventory/Stock

### Story 4: Order Shipping & Tracking
- **Manual**: Uses `Shipping`, `Notification` classes
- **LLM**: Uses `DeliveryService`, `EmailNotification` (more specific naming)
- **Different relationship structures** to test comparison algorithms

## Key Differences to Test

1. **Missing Classes**: LLM misses `Inventory` in Story 1
2. **Different Class Names**: `PaymentGateway` vs `PaymentProcessor`, `Stock` vs `Inventory`
3. **Missing Relationships**: Some relationships present in one but not the other
4. **Different Relationship Semantics**: Same intent, different relation names

## How to Use

1. Upload `sample_manual_classes.json` as the **Manual/Reference** file
2. Upload `sample_llm_classes.json` as the **LLM/Comparison** file
3. The application will compare and show:
   - Classes present in both (with similarity scores)
   - Classes only in manual
   - Classes only in LLM
   - Relationship matches and differences
   - Overall accuracy metrics

## Expected Results

- **Precision**: ~70-80% (some LLM classes match manual)
- **Recall**: ~80-90% (most manual classes are found by LLM)
- **F1-Score**: ~75-85%
- **Class-level differences**: Naming variations and missing entities
- **Relationship differences**: Different verbs for similar concepts

## JSON Structure

```json
{
    "Dataset_Name": {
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

## Testing Tips

1. Try uploading just one story at a time
2. Experiment with different datasets
3. Check how the similarity algorithm handles:
   - Exact matches
   - Case variations (e.g., "user" vs "User")
   - Synonym variations (e.g., "Admin" vs "Administrator")
   - Pluralization (e.g., "Product" vs "Products")

## Original Sample Data

The original sample files (`manual_classes.json` and `llm_classes.json`) contain a simpler **Camp Management System** example with 2 stories for quick testing.
