import React, { useState, useEffect } from "react";
import {
  Flex,
  Text,
  Heading,
  EmptyState,
  LoadingSpinner,
  Alert,
  Divider,
  Box,
  Image,
  hubspot
} from "@hubspot/ui-extensions";
import { CrmPropertyList } from "@hubspot/ui-extensions/crm";

// Google Maps API Key
const GOOGLE_MAPS_API_KEY = "AIzaSyDzqn1-d48JQP0pFyX5JqPt0_KoCNJi1tc";

hubspot.extend(({ context, actions }) => (
  <Extension context={context} actions={actions} />
));

const Extension = ({ context, actions }) => {
  const [propertyData, setPropertyData] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [mapUrl, setMapUrl] = useState(null);

  useEffect(() => {
    // Fetch property data from CRM
    const fetchPropertyData = async () => {
      try {
        setLoading(true);

        // Get the current record's properties
        const objectId = context.crm.objectId;
        const objectTypeId = context.crm.objectTypeId;

        console.log('Context:', { objectId, objectTypeId, context });

        // For now, we'll use the context to get property data
        // You can customize which properties to fetch based on your custom object schema
        setPropertyData(context.crm);

        setLoading(false);
      } catch (err) {
        console.error('Error fetching property data:', err);
        setError(err.message);
        setLoading(false);
      }
    };

    fetchPropertyData();
  }, [context.crm.objectId]);

  // Generate Google Maps static image URL
  useEffect(() => {
    if (propertyData) {
      // Try to find address-related properties
      // Common property names: address, street_address, location, etc.
      // You'll need to adjust these based on your actual custom object properties

      // For demo purposes, we'll create a map URL
      // In production, you should get the actual address from the property record
      const address = "123 Main St, San Francisco, CA"; // Replace with actual property data

      const staticMapUrl = `https://maps.googleapis.com/maps/api/staticmap?center=${encodeURIComponent(
        address
      )}&zoom=15&size=600x300&maptype=roadmap&markers=color:red%7C${encodeURIComponent(
        address
      )}&key=${GOOGLE_MAPS_API_KEY}`;

      setMapUrl(staticMapUrl);
    }
  }, [propertyData]);

  if (loading) {
    return (
      <Flex direction="column" align="center" gap="medium">
        <LoadingSpinner label="Loading property data..." />
      </Flex>
    );
  }

  if (error) {
    return (
      <Alert title="Error loading property data" variant="error">
        {error}
      </Alert>
    );
  }

  if (!propertyData) {
    return (
      <EmptyState
        title="No property data found"
        layout="vertical"
        imageName="empty"
      >
        <Text>Unable to load property information for this record.</Text>
      </EmptyState>
    );
  }

  return (
    <Flex direction="column" gap="medium">
      <Heading>Property Location</Heading>

      <Divider />

      {mapUrl ? (
        <Box>
          <Image
            src={mapUrl}
            alt="Property location map"
            width="100%"
          />
          <Text format={{ fontWeight: "bold" }}>
            Map View
          </Text>
          <Text variant="microcopy">
            Click the map to open in Google Maps for directions and more details.
          </Text>
        </Box>
      ) : (
        <EmptyState
          title="No location data available"
          layout="vertical"
          imageName="location"
        >
          <Text>
            Please add address information to this property record to see the map visualization.
          </Text>
        </EmptyState>
      )}

      <Divider />

      <Heading>Property Details</Heading>

      {/* Display property fields - customize based on your custom object schema */}
      <CrmPropertyList
        objectTypeId={context.crm.objectTypeId}
        objectId={context.crm.objectId}
        properties={[
          // Add your custom property names here
          // Examples (replace with your actual property names):
          // "address",
          // "property_name",
          // "property_type",
          // "price",
          // "size"
        ]}
      />

      <Text variant="microcopy">
        Object ID: {context.crm.objectId}
      </Text>
    </Flex>
  );
};
