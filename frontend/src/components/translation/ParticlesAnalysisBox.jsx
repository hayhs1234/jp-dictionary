import Icon from '../common/Icon.jsx';

export default function ParticlesAnalysisBox({ keyParticles = [] }) {
  if (!keyParticles || keyParticles.length === 0) {
    return null;
  }

  return (
    <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md shadow-sm">
      <div className="flex items-center justify-between mb-space-sm">
        <div className="flex items-center space-x-2">
          <Icon name="scatter_plot" className="text-lg text-primary" />
          <h3 className="text-label-lg font-bold text-on-surface">
            Phân tích trợ từ xuất hiện trong câu
          </h3>
        </div>
        <span className="text-label-sm text-outline">Tách tự động bằng Kuromoji</span>
      </div>

      <div className="flex flex-wrap gap-2">
        {keyParticles.map((item) => (
          <div
            key={item.particle}
            className="px-3 py-1.5 bg-surface-container-low rounded-lg border border-outline-variant/70 text-body-sm flex items-center space-x-1.5"
          >
            <span className="font-bold text-primary text-base">{item.particle}</span>
            <span className="text-on-surface-variant">— {item.meaning}</span>
          </div>
        ))}
      </div>
    </div>
  );
}

