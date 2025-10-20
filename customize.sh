#!/bin/bash

# Property Visualization App - Customization Helper
# This script helps you customize the card for your property schema

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${GREEN}"
cat << "EOF"
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║      Property Visualization - Customization Helper       ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

echo ""
echo -e "${BLUE}This helper will guide you through customizing the card for your Property object.${NC}"
echo ""

# Ask for property field names
echo -e "${YELLOW}What is the name of your address field in the Property object?${NC}"
echo "(e.g., 'address', 'street_address', 'location', 'property_address')"
read -p "Address field name: " ADDRESS_FIELD

echo ""
echo -e "${YELLOW}Enter the property fields you want to display (comma-separated):${NC}"
echo "Examples: property_name, property_type, price, size, bedrooms, bathrooms"
read -p "Property fields: " PROPERTY_FIELDS

# Convert comma-separated fields to quoted array
IFS=',' read -ra FIELDS <<< "$PROPERTY_FIELDS"
FORMATTED_FIELDS=""
for field in "${FIELDS[@]}"; do
    # Trim whitespace
    field=$(echo "$field" | xargs)
    FORMATTED_FIELDS="${FORMATTED_FIELDS}      \"${field}\",\n"
done

# Remove trailing comma and newline
FORMATTED_FIELDS=$(echo -e "$FORMATTED_FIELDS" | sed '$ s/,$//')

# Backup original file
cp src/app/cards/NewCard.tsx src/app/cards/NewCard.tsx.backup

# Update the address field
sed -i.tmp "s/const address = \"123 Main St, San Francisco, CA\";/const address = propertyData.properties?.$ADDRESS_FIELD || \"No address\";/" src/app/cards/NewCard.tsx
rm src/app/cards/NewCard.tsx.tmp

echo ""
echo -e "${GREEN}✓ Updated address field to: ${BLUE}$ADDRESS_FIELD${NC}"

# Show property list update
echo ""
echo -e "${YELLOW}Please manually update the property list in src/app/cards/NewCard.tsx${NC}"
echo ""
echo "Replace lines 144-152 with:"
echo ""
echo -e "${BLUE}"
echo "      <CrmPropertyList"
echo "        objectTypeId={context.crm.objectTypeId}"
echo "        objectId={context.crm.objectId}"
echo "        properties={["
echo -e "$FORMATTED_FIELDS"
echo "        ]}"
echo "      />"
echo -e "${NC}"

echo ""
echo -e "${GREEN}Customization template created!${NC}"
echo ""
echo "Next steps:"
echo "1. Open: ${BLUE}src/app/cards/NewCard.tsx${NC}"
echo "2. Update the property list around line 144 with the fields shown above"
echo "3. Save the file"
echo "4. Run: ${BLUE}hs project upload${NC}"
echo "5. Refresh your HubSpot page to see the changes"
echo ""
echo -e "${YELLOW}Backup saved to: src/app/cards/NewCard.tsx.backup${NC}"
echo ""
