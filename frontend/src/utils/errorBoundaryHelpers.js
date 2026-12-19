const CHUNK_ERROR_PATTERN =
  /failed to fetch dynamically imported module|importing a module script failed|loading chunk|loading css chunk/i;

export function isChunkLoadError(error) {
  if (!error) {
    return false;
  }
  if (error.name === 'ChunkLoadError') {
    return true;
  }
  const message = typeof error.message === 'string' ? error.message : String(error);
  return CHUNK_ERROR_PATTERN.test(message);
}

