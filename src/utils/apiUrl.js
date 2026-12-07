/**
 * Shared API & WebSocket URL resolution for local, LAN, ngrok/tunnel, and deployed environments.
 * Ensures ngrok / HTTPS tunnel clients route /api and /ws through the Vite proxy (same-origin)
 * instead of hitting mixed-content http://127.0.0.1:8000 URLs.
 */

const MAIN_STREAM_BACKEND_URL = "https://consultation-honors-britannica-rebound.trycloudflare.com";
const MAIN_STREAM_WS_URL = "wss://consultation-honors-britannica-rebound.trycloudflare.com/ws";
export const MAIN_LIVE_STREAM_URL = `${MAIN_STREAM_BACKEND_URL}/api/stream`;

export function isLocalNetworkHost(hostname) {
  if (!hostname) return true;
  return (
    hostname === "localhost" ||
    hostname === "127.0.0.1" ||
    hostname.startsWith("192.168.") ||
    hostname.startsWith("10.")
  );
}

export function isDeployedCloudHost(hostname) {
  if (!hostname) return false;
  return hostname.endsWith(".vercel.app") || hostname.endsWith(".onrender.com");
}

export function getApiBaseUrl() {
  const envUrl = import.meta.env.VITE_API_BASE_URL;
  if (typeof window === "undefined") {
    return envUrl || "http://127.0.0.1:8000";
  }

  const { hostname } = window.location;
  if (isLocalNetworkHost(hostname)) {
    return `http://${hostname}:8000`;
  }

  // Deployed static frontend (Vercel / Render): use configured remote backend or main Cloudflare tunnel
  if (isDeployedCloudHost(hostname)) {
    if (envUrl && !envUrl.includes("127.0.0.1") && !envUrl.includes("localhost")) {
      return envUrl;
    }
    return MAIN_STREAM_BACKEND_URL;
  }

  // Tunnel / ngrok / reverse-proxied Vite dev host: use same-origin Vite proxy (/api -> 127.0.0.1:8000)
  return "";
}

export function getWsUrl() {
  const envWs = import.meta.env.VITE_WS_URL;
  if (typeof window === "undefined") {
    return envWs || "ws://127.0.0.1:8000/ws";
  }

  const { hostname, host, protocol } = window.location;
  if (isLocalNetworkHost(hostname)) {
    return `ws://${hostname}:8000/ws`;
  }

  if (isDeployedCloudHost(hostname)) {
    if (envWs && !envWs.includes("127.0.0.1") && !envWs.includes("localhost")) {
      return envWs;
    }
    return MAIN_STREAM_WS_URL;
  }

  // Tunnel / ngrok: route WebSocket through same-origin Vite proxy (/ws -> ws://127.0.0.1:8000)
  const wsProto = protocol === "https:" ? "wss:" : "ws:";
  return `${wsProto}//${host}/ws`;
}

