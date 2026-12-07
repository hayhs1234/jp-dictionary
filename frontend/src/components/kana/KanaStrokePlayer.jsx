import { useMemo } from 'react';
import StrokeOrderPlayer from '../common/StrokeOrderPlayer.jsx';
import { getStrokeSequencesForKana } from '../../utils/kanaHelpers.js';

export default function KanaStrokePlayer({ char }) {
  const sequences = useMemo(() => getStrokeSequencesForKana(char), [char]);
  return <StrokeOrderPlayer char={char} sequences={sequences} />;
}
