function getLocalStorage() {
  if (typeof window === 'undefined' || typeof window.localStorage === 'undefined') {
    return null;
  }
  return window.localStorage;
}

export const storage = {
  /** Read and JSON-parse a key from localStorage, falling back to defaultValue on missing or corrupt data. */
  get: (key, defaultValue = null) => {
    const ls = getLocalStorage();
    if (!ls) {
      return defaultValue;
    }
    try {
      const raw = ls.getItem(key);
      if (raw === null || raw === '') {
        return defaultValue;
      }
      return JSON.parse(raw);
    } catch {
      return defaultValue;
    }
  },

  /** Serialize a value as JSON and write it to localStorage. */
  set: (key, val) => {
    const ls = getLocalStorage();
    if (!ls) {
      return;
    }
    try {
      if (val === undefined) {
        ls.removeItem(key);
        return;
      }
      ls.setItem(key, JSON.stringify(val));
    } catch {
      // Ignore storage quota or restricted-context errors
    }
  },

  /** Remove a key from localStorage if available. */
  remove: (key) => {
    const ls = getLocalStorage();
    if (!ls) {
      return;
    }
    try {
      ls.removeItem(key);
    } catch {
      // Ignore restricted-context errors
    }
  },
};
