#!/usr/bin/env python3
"""
Fix firestore_data.json - Replace variable references with actual text
"""

import json
import re

# Mapping for quranTopics array (Level 1)
quranTopics = {
    0: {"eng": "Pronouns", "topic": "ضمائر"},
    1: {"eng": "Demonstrative Pronouns", "topic": "اسماء اشارہ"},
    2: {"eng": "Relative Pronouns", "topic": "اسماء موصولہ"},
    3: {"eng": "Prepositions", "topic": "حروف جارہ"},
    4: {"eng": "Prepositions with Pronouns", "topic": "حروف جارہ + ضمائر"},
    5: {"eng": "Preposition with Maa", "topic": "حرف جار + ما"},
    6: {"eng": "Conjunctions", "topic": "حروف الْعَطف"},
    7: {"eng": "Place Words", "topic": "ظروف الْمَکان"},
    8: {"eng": "Time Words", "topic": "ظروف الزَّمَان"},
    9: {"eng": "Negatives", "topic": "حروف النَّفی"},
    10: {"eng": "Interrogatives", "topic": "اسماء استفہام"},
    11: {"eng": "Interrogatives with Prepositions", "topic": "اسماء استفہام + حروف جارہ"},
    12: {"eng": "Conditionals", "topic": "حروف مشبہ بالفعل"},
    13: {"eng": "Separated Words", "topic": "الْفاظ"},
    14: {"eng": "Murakabs Izafi", "topic": "مرکبات اضافی"},
    15: {"eng": "Murakabs Ishari", "topic": "مرکبات اشاری"},
    16: {"eng": "Murakabs Jarri", "topic": "مرکبات جری"},
    17: {"eng": "Murakabs Tausefi", "topic": "مرکبات توصیفی"},
    18: {"eng": "Sentences", "topic": "متفرق جملے"},
    19: {"eng": "Signs", "topic": "علامات"}
}

# Mapping for twoTopics array (Level 2)
twoTopics = {
    0: {"eng": "Colors", "topic": "رنگ"},
    1: {"eng": "Fruits", "topic": "پھل"},
    2: {"eng": "Vegetables", "topic": "سبزیاں"},
    3: {"eng": "Animals", "topic": "جانور"},
    4: {"eng": "Fire", "topic": "آگ"},
    5: {"eng": "Jannah", "topic": "جنت"},
    6: {"eng": "Body Parts", "topic": "جسم کے اعضاء"},
    7: {"eng": "Relatives", "topic": "رشتے دار"},
    8: {"eng": "Blessings", "topic": "نعمتیں"},
    9: {"eng": "Deeds", "topic": "اعمال"},
    10: {"eng": "Allah's Attributes", "topic": "اسماء الحسنیٰ"},
    11: {"eng": "Adjectives", "topic": "صفات"},
    12: {"eng": "Allah's Attributes", "topic": "اسماء الحسنیٰ"}  # Duplicate for index 12
}

# Mapping for threeTopics array (Level 3)
threeTopics = {
    0: {"eng": "Patterns", "topic": "صیغے"},
    1: {"eng": "Past Tense", "topic": "فعل ماضی"},
    2: {"eng": "Present Future", "topic": "فعل مضارع"},
    3: {"eng": "Verb Forms", "topic": "ابواب"},
    4: {"eng": "Misal", "topic": "مثال"},
    5: {"eng": "Ajwaf", "topic": "اجوف"},
    6: {"eng": "Active Forms", "topic": "معروف"},
    7: {"eng": "Passive Forms", "topic": "مجہول"},
    8: {"eng": "Past Active", "topic": "فعل ماضی معروف"},
    9: {"eng": "Past Passive", "topic": "فعل ماضی مجہول"}
}

def fix_variable_references(data):
    """Replace all variable references with actual text"""
    
    json_str = json.dumps(data, ensure_ascii=False, indent=2)
    
    # Replace quranTopics references
    for index, values in quranTopics.items():
        # engheading
        json_str = json_str.replace(
            f'"quranTopics[{index}].eng.capitalize()"',
            f'"{values["eng"]}"'
        )
        # urduheading
        json_str = json_str.replace(
            f'"quranTopics[{index}].topic"',
            f'"{values["topic"]}"'
        )
    
    # Replace twoTopics references
    for index, values in twoTopics.items():
        # engheading
        json_str = json_str.replace(
            f'"twoTopics[{index}].eng.capitalize()"',
            f'"{values["eng"]}"'
        )
        # urduheading
        json_str = json_str.replace(
            f'"twoTopics[{index}].topic"',
            f'"{values["topic"]}"'
        )
    
    # Replace threeTopics references
    for index, values in threeTopics.items():
        # engheading
        json_str = json_str.replace(
            f'"threeTopics[{index}].eng.capitalize()"',
            f'"{values["eng"]}"'
        )
        # urduheading
        json_str = json_str.replace(
            f'"threeTopics[{index}].topic"',
            f'"{values["topic"]}"'
        )
    
    return json.loads(json_str)

def fix_g_field(data):
    """
    Fix wrong g field values in demonstrative_pronouns
    The g field should contain grammar notes like (M), (F), not the heading
    """
    
    # Fix demonstrative_pronouns g field
    if 'level_1' in data and 'demonstrative_pronouns' in data['level_1']:
        pronouns = data['level_1']['demonstrative_pronouns']
        
        # Grammar notes based on the actual Dart file pattern
        grammar_notes = {
            'ھٰذَا': '(M)',
            'ھٰذَانِ': '(M)',
            'ھٰذِہٖ': '(F)',
            'ھَاتَانِ': '(F)',
            'ھٰؤُلَآءِ': '(M+F)',
            'ذٰلِکَ': '(M)',
            'ذٰانِکَ': '(M)',
            'تِلْکَ': '(F)',
            'تَانِکَ': '(F)',
            'اُولٓئِکَ': '',
            'ھٰذَیْنِ': '(M)',
            'ھَاتَیْنِ': '(F)',
            'ذَیْنِکَ': '(M)',
            'تَیْنِکَ': '(F)'
        }
        
        for word in pronouns:
            name = word.get('name', '')
            if name in grammar_notes:
                word['g'] = grammar_notes[name]
    
    return data

def main():
    """Main function"""
    import sys
    
    print("=" * 70)
    print("FIRESTORE DATA FIXER")
    print("=" * 70)
    print()
    
    # Get input file
    if len(sys.argv) > 1:
        input_file = sys.argv[1]
    else:
        print("Enter path to your firestore_data.json file:")
        input_file = input("Path: ").strip().strip('"').strip("'")
    
    print(f"Reading: {input_file}")
    print()
    
    # Read file
    try:
        with open(input_file, 'r', encoding='utf-8') as f:
            data = json.load(f)
    except Exception as e:
        print(f"❌ Error reading file: {e}")
        return
    
    print("✓ File loaded successfully")
    print()
    
    # Count issues before fix
    json_str = json.dumps(data, ensure_ascii=False)
    before_count = json_str.count('Topics[')
    
    print(f"Found {before_count} variable references to fix")
    print()
    
    # Fix variable references
    print("Step 1: Fixing variable references...")
    data = fix_variable_references(data)
    print("✓ Variable references fixed")
    print()
    
    # Fix g field
    print("Step 2: Fixing g field values...")
    data = fix_g_field(data)
    print("✓ G field values fixed")
    print()
    
    # Verify fixes
    json_str = json.dumps(data, ensure_ascii=False)
    after_count = json_str.count('Topics[')
    
    print("=" * 70)
    print("RESULTS")
    print("=" * 70)
    print(f"Variable references before: {before_count}")
    print(f"Variable references after: {after_count}")
    print()
    
    if after_count == 0:
        print("✅ ALL VARIABLE REFERENCES FIXED!")
    else:
        print(f"⚠️  {after_count} references still remain (check for unknown patterns)")
    
    print()
    
    # Save fixed file
    import os
    basename = os.path.basename(input_file)
    output_file = basename.replace('.json', '_FIXED.json')
    
    # If running in the outputs directory, save there
    if '/mnt/user-data/outputs' in sys.argv[0]:
        output_file = '/mnt/user-data/outputs/' + output_file
    
    with open(output_file, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    
    print(f"💾 Fixed file saved: {output_file}")
    print()
    
    # Show sample
    print("=" * 70)
    print("SAMPLE DATA (Conditional - First Entry)")
    print("=" * 70)
    if 'level_1' in data and 'conditional' in data['level_1']:
        sample = data['level_1']['conditional'][0]
        print(json.dumps(sample, ensure_ascii=False, indent=2))
    print()
    
    print("=" * 70)
    print("SAMPLE DATA (Demonstrative Pronouns - First Entry)")
    print("=" * 70)
    if 'level_1' in data and 'demonstrative_pronouns' in data['level_1']:
        sample = data['level_1']['demonstrative_pronouns'][0]
        print(json.dumps(sample, ensure_ascii=False, indent=2))
    print()
    
    print("=" * 70)
    print("✅ ALL DONE!")
    print("=" * 70)
    print()
    print("Next steps:")
    print("1. Review the samples above")
    print("2. Check the fixed file")
    print("3. If it looks good, rename it to firestore_data.json")
    print("4. Upload to Firestore: node upload_to_firestore_auto.js")
    print()

if __name__ == "__main__":
    main()