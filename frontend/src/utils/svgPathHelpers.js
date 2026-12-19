export function parseSvgStartPoint(pathD) {
  if (!pathD || typeof pathD !== 'string') {
    return { x: 20, y: 20 };
  }
  const match = pathD.match(/[Mm]\s*(-?\d+(?:\.\d+)?)[,\s]+(-?\d+(?:\.\d+)?)/);
  if (!match) {
    return { x: 20, y: 20 };
  }
  return {
    x: Number.parseFloat(match[1]),
    y: Number.parseFloat(match[2]),
  };
}

