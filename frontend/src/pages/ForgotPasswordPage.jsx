import { useEffect, useRef, useState } from 'react';
import { Link, Navigate, useLocation, useNavigate } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import { useAuth } from '../contexts/AuthContext.jsx';
import authService, { extractApiError } from '../services/authService.js';

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const PASSWORD_PATTERN = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,72}$/;
const OTP_LENGTH = 6;

function formatCountdown(totalSeconds) {
  const safe = Math.max(0, Number(totalSeconds) || 0);
  const mins = Math.floor(safe / 60);
  const secs = safe % 60;
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
}

export default function ForgotPasswordPage() {
  const { isAuthenticated, isLoading: isAuthBootstrapping } = useAuth();
  const navigate = useNavigate();
  const location = useLocation();
  const from = location.state?.from;
  const redirectTo = from ? `${from.pathname || '/'}${from.search || ''}` : '/';
  const prefilledEmail =
    typeof location.state?.email === 'string' ? location.state.email : '';

  const [step, setStep] = useState('email');
  const [email, setEmail] = useState(prefilledEmail);
  const [targetEmail, setTargetEmail] = useState('');
  const [otpDigits, setOtpDigits] = useState(() => Array(OTP_LENGTH).fill(''));
  const [otpSecondsLeft, setOtpSecondsLeft] = useState(0);
  const [resendSecondsLeft, setResendSecondsLeft] = useState(0);
  const [resetToken, setResetToken] = useState('');
  const [resetSecondsLeft, setResetSecondsLeft] = useState(0);
  const [newPassword, setNewPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [showNewPassword, setShowNewPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);

  const [submitting, setSubmitting] = useState(false);
  const [resending, setResending] = useState(false);
  const [errorMsg, setErrorMsg] = useState('');
  const [infoMsg, setInfoMsg] = useState('');

  const otpInputRefs = useRef([]);

  useEffect(() => {
    if (step !== 'otp' && step !== 'reset') return undefined;
    const timer = window.setInterval(() => {
      if (step === 'otp') {
        setOtpSecondsLeft((prev) => (prev > 0 ? prev - 1 : 0));
        setResendSecondsLeft((prev) => (prev > 0 ? prev - 1 : 0));
      } else {
        setResetSecondsLeft((prev) => (prev > 0 ? prev - 1 : 0));
      }
    }, 1000);
    return () => window.clearInterval(timer);
  }, [step]);

  useEffect(() => {
    if (step === 'otp') {
      otpInputRefs.current[0]?.focus();
    }
  }, [step]);

  if (!isAuthBootstrapping && isAuthenticated) {
    return <Navigate to={redirectTo} replace />;
  }

  const handleRequestOtp = async (e) => {
    e.preventDefault();
    setErrorMsg('');
    setInfoMsg('');

    const cleanEmail = email.trim();
    if (!EMAIL_PATTERN.test(cleanEmail)) {
      setErrorMsg('Vui lòng nhập địa chỉ email hợp lệ.');
      return;
    }

    setSubmitting(true);
    try {
      const dispatch = await authService.requestPasswordResetOtp({ email: cleanEmail });
      setTargetEmail(dispatch?.email || cleanEmail.toLowerCase());
      setOtpSecondsLeft(dispatch?.expiresInSeconds ?? 300);
      setResendSecondsLeft(dispatch?.resendCooldownSeconds ?? 60);
      setOtpDigits(Array(OTP_LENGTH).fill(''));
      setResetToken('');
      setResetSecondsLeft(0);
      setInfoMsg(
        'Mã OTP 6 chữ số đã được gửi tới email của bạn. Vui lòng kiểm tra hộp thư hoặc mục Spam.'
      );
      setStep('otp');
    } catch (err) {
      setErrorMsg(
        extractApiError(err, 'Không thể gửi mã OTP đặt lại mật khẩu. Vui lòng thử lại.')
      );
    } finally {
      setSubmitting(false);
    }
  };

  const handleOtpDigitChange = (index, rawValue) => {
    const cleanDigits = rawValue.replace(/\D/g, '');
    if (!cleanDigits) {
      setOtpDigits((prev) => {
        const next = [...prev];
        next[index] = '';
        return next;
      });
      return;
    }

    setOtpDigits((prev) => {
      const next = [...prev];
      if (cleanDigits.length > 1) {
        for (let i = 0; i < OTP_LENGTH; i += 1) {
          next[i] = cleanDigits[i] || '';
        }
      } else {
        next[index] = cleanDigits;
      }
      return next;
    });

    if (cleanDigits.length > 1) {
      const focusIdx = Math.min(cleanDigits.length - 1, OTP_LENGTH - 1);
      otpInputRefs.current[focusIdx]?.focus();
    } else if (index < OTP_LENGTH - 1) {
      otpInputRefs.current[index + 1]?.focus();
    }
  };

  const handleOtpKeyDown = (index, e) => {
    if (e.key === 'Backspace' && !otpDigits[index] && index > 0) {
      otpInputRefs.current[index - 1]?.focus();
    }
  };

  const handleOtpPaste = (e) => {
    const pasted = e.clipboardData?.getData('text')?.replace(/\D/g, '') || '';
    if (!pasted) return;
    e.preventDefault();
    const nextDigits = Array.from({ length: OTP_LENGTH }, (_, idx) => pasted[idx] || '');
    setOtpDigits(nextDigits);
    const focusIdx = Math.min(pasted.length, OTP_LENGTH) - 1;
    if (focusIdx >= 0) {
      otpInputRefs.current[focusIdx]?.focus();
    }
  };

  const handleVerifyOtp = async (e) => {
    e.preventDefault();
    setErrorMsg('');
    setInfoMsg('');

    const code = otpDigits.join('');
    if (!/^\d{6}$/.test(code)) {
      setErrorMsg('Vui lòng nhập đủ 6 chữ số OTP từ email.');
      return;
    }

    setSubmitting(true);
    try {
      const result = await authService.verifyPasswordResetOtp({
        email: targetEmail,
        otp: code,
      });
      setResetToken(result?.resetToken || '');
      setResetSecondsLeft(result?.expiresInSeconds ?? 600);
      setNewPassword('');
      setConfirmPassword('');
      setInfoMsg('Xác thực OTP thành công. Vui lòng tạo mật khẩu mới cho tài khoản của bạn.');
      setStep('reset');
    } catch (err) {
      setErrorMsg(extractApiError(err, 'Mã OTP không chính xác hoặc đã hết hạn.'));
    } finally {
      setSubmitting(false);
    }
  };

  const handleResendOtp = async () => {
    if (resendSecondsLeft > 0 || resending) return;
    setErrorMsg('');
    setInfoMsg('');
    setResending(true);
    try {
      const dispatch = await authService.resendPasswordResetOtp({ email: targetEmail });
      setOtpSecondsLeft(dispatch?.expiresInSeconds ?? 300);
      setResendSecondsLeft(dispatch?.resendCooldownSeconds ?? 60);
      setOtpDigits(Array(OTP_LENGTH).fill(''));
      setInfoMsg('Mã OTP đặt lại mật khẩu mới đã được gửi tới email của bạn.');
      otpInputRefs.current[0]?.focus();
    } catch (err) {
      setErrorMsg(extractApiError(err, 'Không thể gửi lại mã OTP lúc này.'));
    } finally {
      setResending(false);
    }
  };

  const handleResetPassword = async (e) => {
    e.preventDefault();
    setErrorMsg('');
    setInfoMsg('');

    if (!PASSWORD_PATTERN.test(newPassword)) {
      setErrorMsg(
        'Mật khẩu mới phải từ 8–72 ký tự, bao gồm ít nhất 1 chữ hoa, 1 chữ thường và 1 chữ số.'
      );
      return;
    }
    if (newPassword !== confirmPassword) {
      setErrorMsg('Xác nhận mật khẩu chưa khớp.');
      return;
    }

    setSubmitting(true);
    try {
      await authService.resetPassword({
        email: targetEmail,
        resetToken,
        newPassword,
      });
      navigate('/login', {
        replace: true,
        state: {
          from,
          resetSuccessMessage:
            'Đặt lại mật khẩu thành công. Vui lòng đăng nhập bằng mật khẩu mới.',
        },
      });
    } catch (err) {
      setErrorMsg(
        extractApiError(err, 'Không thể đặt lại mật khẩu. Vui lòng kiểm tra lại hoặc thử lại từ đầu.')
      );
    } finally {
      setSubmitting(false);
    }
  };

  const handleRestartFlow = () => {
    setStep('email');
    setResetToken('');
    setResetSecondsLeft(0);
    setOtpDigits(Array(OTP_LENGTH).fill(''));
    setErrorMsg('');
    setInfoMsg('');
  };

  const stepMeta = {
    email: {
      title: 'Quên mật khẩu',
      badge: 'Bước 1 / 3',
      description:
        'Nhập email tài khoản của bạn. Nếu tồn tại, hệ thống sẽ gửi mã OTP 6 chữ số để xác thực.',
    },
    otp: {
      title: 'Xác thực mã OTP',
      badge: 'Bước 2 / 3',
      description:
        'Nhập mã OTP 6 chữ số đã được gửi tới email để mở khóa bước tạo mật khẩu mới.',
    },
    reset: {
      title: 'Tạo mật khẩu mới',
      badge: 'Bước 3 / 3',
      description:
        'Đặt lại mật khẩu mới cho tài khoản. Tất cả phiên đăng nhập cũ sẽ được đăng xuất để bảo mật.',
    },
  }[step];

  return (
    <div className="flex-1 flex items-center justify-center py-space-md">
      <section className="w-full max-w-4xl bg-surface-container-lowest border border-surface-container-high rounded-xl shadow-sm overflow-hidden grid grid-cols-1 lg:grid-cols-12">
        {/* Left Cultural Panel */}
        <div className="lg:col-span-5 seigaiha-pattern border-b lg:border-b-0 lg:border-r border-surface-container-high p-space-xl relative overflow-hidden flex flex-col justify-between gap-space-lg">
          <div className="absolute -right-4 -bottom-8 select-none pointer-events-none opacity-5 font-kanji-headline text-[140px] leading-none text-on-surface">
            鍵
          </div>

          <div className="flex items-center space-x-3 relative z-10">
            <div className="w-12 h-12 rounded-lg bg-primary text-on-primary border-2 border-on-primary-fixed-variant shadow-sm flex flex-col items-center justify-center leading-tight select-none">
              <span className="font-kanji-headline text-sm font-bold tracking-widest">木漏</span>
              <span className="text-[9px] tracking-wider opacity-90">再設</span>
            </div>
            <div>
              <p className="text-label-sm font-bold uppercase tracking-widest text-primary">
                Komorebi Nihongo Hub
              </p>
              <p className="text-body-sm text-on-surface-variant">
                Khôi phục quyền truy cập tài khoản
              </p>
            </div>
          </div>

          <div className="space-y-2 relative z-10 my-2">
            <p className="text-label-sm font-bold text-secondary tracking-wider uppercase">
              パスワード再設定 • Đặt lại mật khẩu
            </p>
            <h1 className="font-kanji-headline text-3xl md:text-4xl font-bold text-on-surface tracking-wide leading-snug">
              <ruby>
                安心<rt>あんしん</rt>
              </ruby>
              して
              <ruby>
                再開<rt>さいかい</rt>
              </ruby>
            </h1>
            <p className="text-body-md text-on-surface-variant leading-relaxed">
              Chỉ cần xác thực email qua mã OTP 6 chữ số để đặt lại mật khẩu mới an toàn và tiếp
              tục hành trình học tiếng Nhật của bạn.
            </p>
          </div>

          <div className="relative z-10 p-3.5 rounded-lg bg-surface-container-lowest/90 border-l-2 border-secondary shadow-xs space-y-1">
            <p className="text-body-md font-bold text-on-surface font-kanji-headline">
              <ruby>
                七転<rt>ななころ</rt>
              </ruby>
              び
              <ruby>
                八起<rt>やお</rt>
              </ruby>
              き
            </p>
            <p className="text-label-sm text-on-surface-variant">
              <span className="font-bold text-secondary">Châm ngôn Nhật:</span> Ngã bảy lần, đứng
              dậy tám lần — mọi khởi đầu lại đều thật dễ dàng.
            </p>
          </div>
        </div>

        {/* Right Form Panel */}
        <div className="lg:col-span-7 p-space-xl flex flex-col justify-center space-y-space-md bg-surface-container-lowest">
          <div className="space-y-1 border-b border-surface-container-high pb-space-md">
            <div className="flex items-center justify-between gap-2">
              <h2 className="text-headline-md font-headline-md font-bold text-on-surface">
                {stepMeta.title}
              </h2>
              <span className="px-2.5 py-0.5 rounded bg-primary-fixed text-on-primary-fixed text-label-sm font-bold border border-outline-variant shrink-0">
                {stepMeta.badge}
              </span>
            </div>
            <p className="text-body-sm text-on-surface-variant">{stepMeta.description}</p>
          </div>

          {infoMsg && (
            <div
              role="status"
              className="flex items-start space-x-2 p-3 rounded-lg bg-surface-container-low border-l-2 border-secondary text-on-surface text-body-sm"
            >
              <Icon name="mark_email_read" className="text-lg text-secondary shrink-0 mt-0.5" />
              <span>{infoMsg}</span>
            </div>
          )}

          {errorMsg && (
            <div
              role="alert"
              className="flex items-start space-x-2 p-3 rounded-lg bg-error-container/70 border border-error/30 text-on-error-container text-body-sm"
            >
              <Icon name="error" className="text-lg shrink-0 mt-0.5" />
              <span>{errorMsg}</span>
            </div>
          )}

          {step === 'email' && (
            <form onSubmit={handleRequestOtp} className="space-y-space-md" noValidate>
              <div className="space-y-1.5">
                <label
                  htmlFor="forgot-email"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Email tài khoản
                </label>
                <div className="relative flex items-center">
                  <span className="absolute left-3.5 text-on-surface-variant flex items-center pointer-events-none">
                    <Icon name="mail" className="text-xl" />
                  </span>
                  <input
                    id="forgot-email"
                    type="email"
                    autoComplete="email"
                    value={email}
                    onChange={(e) => setEmail(e.target.value)}
                    placeholder="vd: tenban@gmail.com"
                    className="w-full pl-11 pr-4 py-2.5 bg-surface-container-lowest border border-outline-variant focus:border-primary-container focus:ring-2 focus:ring-primary-container/20 rounded-xl text-body-md text-on-surface placeholder:text-outline/70 transition-all"
                  />
                </div>
              </div>

              <button
                type="submit"
                disabled={submitting}
                className="w-full bg-primary hover:bg-primary-container text-on-primary py-3 px-space-md rounded-xl text-body-md font-bold flex items-center justify-center space-x-2 shadow-sm transition-all disabled:opacity-60 cursor-pointer"
              >
                <Icon name="send" className="text-xl" />
                <span>{submitting ? 'Đang kiểm tra...' : 'Tiếp tục'}</span>
              </button>
            </form>
          )}

          {step === 'otp' && (
            <form onSubmit={handleVerifyOtp} className="space-y-space-md" noValidate>
              <div className="p-3.5 rounded-xl bg-surface-container-low border border-surface-container-high flex flex-wrap items-center justify-between gap-2">
                <div className="text-body-sm text-on-surface-variant">
                  Mã OTP đã gửi tới <strong className="text-on-surface">{targetEmail}</strong>
                </div>
                <button
                  type="button"
                  onClick={handleRestartFlow}
                  className="text-label-md font-semibold text-secondary hover:text-primary underline cursor-pointer"
                >
                  Đổi email
                </button>
              </div>

              <div className="space-y-2">
                <div className="flex items-center justify-between">
                  <label className="text-label-md font-semibold text-on-surface">
                    Nhập mã OTP (6 chữ số)
                  </label>
                  <span
                    className={`text-label-sm font-bold ${
                      otpSecondsLeft === 0 ? 'text-error' : 'text-secondary'
                    }`}
                  >
                    {otpSecondsLeft > 0
                      ? `Hết hạn sau ${formatCountdown(otpSecondsLeft)}`
                      : 'Mã OTP đã hết hạn'}
                  </span>
                </div>

                <div className="grid grid-cols-6 gap-2 sm:gap-3" onPaste={handleOtpPaste}>
                  {otpDigits.map((digit, index) => (
                    <input
                      key={index}
                      ref={(el) => {
                        otpInputRefs.current[index] = el;
                      }}
                      type="text"
                      inputMode="numeric"
                      autoComplete={index === 0 ? 'one-time-code' : 'off'}
                      maxLength={6}
                      aria-label={`Chữ số OTP thứ ${index + 1}`}
                      value={digit}
                      onChange={(e) => handleOtpDigitChange(index, e.target.value)}
                      onKeyDown={(e) => handleOtpKeyDown(index, e)}
                      className="w-full h-12 sm:h-14 text-center text-headline-md font-bold bg-surface-container-lowest border border-outline-variant focus:border-primary focus:ring-2 focus:ring-primary/20 rounded-xl text-on-surface transition-all"
                    />
                  ))}
                </div>
              </div>

              <button
                type="submit"
                disabled={submitting || otpSecondsLeft === 0}
                className="w-full bg-primary hover:bg-primary-container text-on-primary py-3 px-space-md rounded-xl text-body-md font-bold flex items-center justify-center space-x-2 shadow-sm transition-all disabled:opacity-60 cursor-pointer"
              >
                <Icon name="verified" className="text-xl" />
                <span>{submitting ? 'Đang xác thực...' : 'Xác thực mã OTP'}</span>
              </button>

              <div className="flex items-center justify-between text-body-sm pt-1">
                <span className="text-on-surface-variant">Chưa nhận được email?</span>
                <button
                  type="button"
                  onClick={handleResendOtp}
                  disabled={resendSecondsLeft > 0 || resending}
                  className="font-semibold text-primary hover:text-primary-container disabled:text-outline disabled:cursor-not-allowed cursor-pointer transition-colors"
                >
                  {resending
                    ? 'Đang gửi lại...'
                    : resendSecondsLeft > 0
                      ? `Gửi lại mã sau ${resendSecondsLeft}s`
                      : 'Gửi lại mã OTP'}
                </button>
              </div>
            </form>
          )}

          {step === 'reset' && (
            <form onSubmit={handleResetPassword} className="space-y-space-md" noValidate>
              <div className="p-3.5 rounded-xl bg-surface-container-low border border-surface-container-high flex flex-wrap items-center justify-between gap-2">
                <div className="text-body-sm text-on-surface-variant">
                  Tài khoản: <strong className="text-on-surface">{targetEmail}</strong>
                </div>
                <span
                  className={`text-label-sm font-bold ${
                    resetSecondsLeft === 0 ? 'text-error' : 'text-secondary'
                  }`}
                >
                  {resetSecondsLeft > 0
                    ? `Phiên hết hạn sau ${formatCountdown(resetSecondsLeft)}`
                    : 'Phiên đã hết hạn'}
                </span>
              </div>

              <div className="space-y-1.5">
                <label
                  htmlFor="reset-new-password"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Mật khẩu mới
                </label>
                <div className="relative flex items-center">
                  <span className="absolute left-3.5 text-on-surface-variant flex items-center pointer-events-none">
                    <Icon name="lock" className="text-xl" />
                  </span>
                  <input
                    id="reset-new-password"
                    type={showNewPassword ? 'text' : 'password'}
                    autoComplete="new-password"
                    value={newPassword}
                    onChange={(e) => setNewPassword(e.target.value)}
                    placeholder="Tối thiểu 8 ký tự"
                    className="w-full pl-11 pr-11 py-2.5 bg-surface-container-lowest border border-outline-variant focus:border-primary-container focus:ring-2 focus:ring-primary-container/20 rounded-xl text-body-md text-on-surface placeholder:text-outline/70 transition-all"
                  />
                  <button
                    type="button"
                    onClick={() => setShowNewPassword((prev) => !prev)}
                    className="absolute right-3 p-1 text-on-surface-variant hover:text-primary rounded transition-colors cursor-pointer"
                    aria-label={showNewPassword ? 'Ẩn mật khẩu mới' : 'Hiện mật khẩu mới'}
                  >
                    <Icon
                      name={showNewPassword ? 'visibility_off' : 'visibility'}
                      className="text-xl"
                    />
                  </button>
                </div>
              </div>

              <div className="space-y-1.5">
                <label
                  htmlFor="reset-confirm-password"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Xác nhận mật khẩu mới
                </label>
                <div className="relative flex items-center">
                  <span className="absolute left-3.5 text-on-surface-variant flex items-center pointer-events-none">
                    <Icon name="lock_reset" className="text-xl" />
                  </span>
                  <input
                    id="reset-confirm-password"
                    type={showConfirmPassword ? 'text' : 'password'}
                    autoComplete="new-password"
                    value={confirmPassword}
                    onChange={(e) => setConfirmPassword(e.target.value)}
                    placeholder="Nhập lại mật khẩu mới"
                    className="w-full pl-11 pr-11 py-2.5 bg-surface-container-lowest border border-outline-variant focus:border-primary-container focus:ring-2 focus:ring-primary-container/20 rounded-xl text-body-md text-on-surface placeholder:text-outline/70 transition-all"
                  />
                  <button
                    type="button"
                    onClick={() => setShowConfirmPassword((prev) => !prev)}
                    className="absolute right-3 p-1 text-on-surface-variant hover:text-primary rounded transition-colors cursor-pointer"
                    aria-label={
                      showConfirmPassword
                        ? 'Ẩn mật khẩu xác nhận'
                        : 'Hiện mật khẩu xác nhận'
                    }
                  >
                    <Icon
                      name={showConfirmPassword ? 'visibility_off' : 'visibility'}
                      className="text-xl"
                    />
                  </button>
                </div>
              </div>

              <p className="text-label-sm text-on-surface-variant">
                Mật khẩu yêu cầu từ 8–72 ký tự, gồm chữ hoa (A-Z), chữ thường (a-z), chữ số (0-9)
                và không trùng mật khẩu cũ.
              </p>

              {resetSecondsLeft > 0 ? (
                <button
                  type="submit"
                  disabled={submitting}
                  className="w-full bg-primary hover:bg-primary-container text-on-primary py-3 px-space-md rounded-xl text-body-md font-bold flex items-center justify-center space-x-2 shadow-sm transition-all disabled:opacity-60 cursor-pointer"
                >
                  <Icon name="check_circle" className="text-xl" />
                  <span>{submitting ? 'Đang cập nhật...' : 'Đặt lại mật khẩu'}</span>
                </button>
              ) : (
                <button
                  type="button"
                  onClick={handleRestartFlow}
                  className="w-full bg-secondary hover:bg-primary text-on-primary py-3 px-space-md rounded-xl text-body-md font-bold flex items-center justify-center space-x-2 shadow-sm transition-all cursor-pointer"
                >
                  <Icon name="refresh" className="text-xl" />
                  <span>Yêu cầu mã OTP mới</span>
                </button>
              )}
            </form>
          )}

          <div className="flex flex-wrap items-center justify-between gap-2 text-body-sm text-on-surface-variant pt-2 border-t border-surface-container-high">
            <Link
              to="/login"
              state={{ from }}
              className="inline-flex items-center space-x-1 text-secondary hover:text-primary font-medium transition-colors"
            >
              <Icon name="arrow_back" className="text-base" />
              <span>Quay lại đăng nhập</span>
            </Link>
            <div>
              Chưa có tài khoản?{' '}
              <Link
                to="/register"
                state={{ from }}
                className="font-bold text-primary hover:text-primary-container transition-colors"
              >
                Đăng ký ngay
              </Link>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
}

