import Vapi from "@vapi-ai/web";

if (!process.env.NEXT_PUBLIC_VAPI_WEB_TOKEN) {
  console.error('VAPI_WEB_TOKEN is not configured. Please add NEXT_PUBLIC_VAPI_WEB_TOKEN to your .env file');
}

export const vapi = new Vapi(process.env.NEXT_PUBLIC_VAPI_WEB_TOKEN || '');