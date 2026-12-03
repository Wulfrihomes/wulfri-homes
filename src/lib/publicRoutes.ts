const publicRoutes = new Set([
  "/",
  "/about",
  "/investment",
  "/faqs",
  "/contact",
]);

const hiddenRouteRoots = [
  "/projects",
  "/project",
  "/land-estates",
  "/housing",
  "/commercial",
  "/blog",
];

function normalizePath(pathname: string) {
  if (pathname === "/") return pathname;
  return pathname.replace(/\/+$/, "");
}

export function isPublicRoute(pathname: string) {
  return publicRoutes.has(normalizePath(pathname));
}

export function isHiddenRoute(pathname: string) {
  const path = normalizePath(pathname);
  return hiddenRouteRoots.some((root) => path === root || path.startsWith(`${root}/`));
}