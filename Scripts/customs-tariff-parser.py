import json
import csv
import os

# --- CONFIGURATION ---
RAW_TEXT_FILE = r"G:\SCSIC\Scripts\customs-raw.txt"
OUTPUT_DIR = r"G:\SCSIC\R-02 Knowledge\Budget-FY2026-27\Extracted-Data"
COID = "BNIPIP-DAT-DS-000010"

# --- PARSING LOGIC ---
def parse_customs_data(raw_text):
    """
    Parses the tab-separated customs data with headers:
    Hscode, TARRIFF_DESCRIPTION, CD, SD, VAT, AIT, RD, AT, TTI
    """
    lines = raw_text.strip().split('\n')
    data = []
    
    # Skip the header line (first line)
    for line in lines[1:]:
        if not line.strip():
            continue
        
        # Split by tabs (or multiple spaces) to handle the raw format
        parts = line.split('\t')
        if len(parts) < 9:
            # Fallback: split by whitespace (for the raw text you pasted, which uses spaces)
            parts = line.split()
            if len(parts) < 9:
                print(f"⚠️ Skipping malformed line: {line[:50]}...")
                continue
        
        # Clean and map fields
        hs_code = parts[0].strip()
        description = parts[1].strip()
        
        # Convert numeric fields (handle '<' or '>' if present)
        def clean_number(val):
            val = val.strip()
            if val in ['', 'N/A', '-']:
                return None
            # Remove % and other non-numeric characters
            return val
        
        cd = clean_number(parts[2])
        sd = clean_number(parts[3])
        vat = clean_number(parts[4])
        ait = clean_number(parts[5])
        rd = clean_number(parts[6])
        at_val = clean_number(parts[7])
        tti = clean_number(parts[8])
        
        data.append({
            "hs_code": hs_code,
            "description": description,
            "cd": cd,
            "sd": sd,
            "vat": vat,
            "ait": ait,
            "rd": rd,
            "at": at_val,
            "tti": tti
        })
    
    return data

# --- SAVE THE DATA ---
if __name__ == "__main__":
    print("🚀 Starting Customs Tariff Extraction (Text Parser)...")
    
    if not os.path.exists(RAW_TEXT_FILE):
        print(f"❌ Error: Raw text file not found at {RAW_TEXT_FILE}")
        print("📝 Please save the raw tariff text as 'customs-raw.txt' in G:\\SCSIC\\Scripts\\")
        exit(1)
        
    # Ensure output directory exists
    os.makedirs(OUTPUT_DIR, exist_ok=True)

    # Read the raw text file
    with open(RAW_TEXT_FILE, 'r', encoding='utf-8') as f:
        raw_text = f.read()
    
    # Run extraction
    data = parse_customs_data(raw_text)
    print(f"✅ Extracted {len(data)} HS code entries.")

    if len(data) == 0:
        print("⚠️ No entries found. Please check the format of customs-raw.txt.")
        print("📝 Expecting a header line: Hscode TARRIFF_DESCRIPTION CD SD VAT AIT RD AT TTI")
        exit(0)

    # Save as JSON (Primary Source)
    json_path = os.path.join(OUTPUT_DIR, f"{COID}-v1.0.json")
    with open(json_path, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)
    print(f"✅ JSON saved to: {json_path}")

    # Save as CSV (Derived View)
    csv_path = os.path.join(OUTPUT_DIR, f"{COID}-v1.0.csv")
    if data:
        with open(csv_path, "w", newline='', encoding="utf-8") as f:
            writer = csv.DictWriter(f, fieldnames=["hs_code", "description", "cd", "sd", "vat", "ait", "rd", "at", "tti"])
            writer.writeheader()
            writer.writerows(data)
    print(f"✅ CSV saved to: {csv_path}")
    
    print("🎉 Extraction complete!")