import { afterEach, describe, expect, it, vi } from 'vitest';
import { cleanup, fireEvent, render, screen } from '@testing-library/react';
import Pagination from './Pagination.jsx';

afterEach(cleanup);

describe('Pagination', () => {
  it('renders nothing when totalItems is 0', () => {
    const { container } = render(
      <Pagination page={0} totalPages={0} totalItems={0} itemLabel="video" onPageChange={vi.fn()} />
    );

    expect(container.firstChild).toBeNull();
  });

  it('renders only total summary without navigation buttons when totalPages <= 1', () => {
    render(
      <Pagination page={0} totalPages={1} totalItems={5} itemLabel="video" onPageChange={vi.fn()} />
    );

    expect(screen.getByText(/Tổng:/).textContent).toContain('5 video');
    expect(screen.queryByRole('button', { name: /Trang trước/i })).toBeNull();
    expect(screen.queryByRole('button', { name: /Trang sau/i })).toBeNull();
  });

  it('renders condensed page buttons, active aria-current, mobile indicator, and boundary disabled states', () => {
    const { rerender } = render(
      <Pagination page={0} totalPages={12} totalItems={140} itemLabel="video" onPageChange={vi.fn()} />
    );

    expect(screen.getByRole('navigation', { name: 'Phân trang' })).toBeTruthy();
    expect(screen.getByText(/Tổng:/).textContent).toContain('140 video');
    expect(screen.getByText('Trang 1 / 12')).toBeTruthy();

    const prevBtn = screen.getByRole('button', { name: /Trang trước/i });
    const nextBtn = screen.getByRole('button', { name: /Trang sau/i });
    expect(prevBtn.disabled).toBe(true);
    expect(nextBtn.disabled).toBe(false);

    const activeBtn = screen.getByRole('button', { name: 'Trang 1' });
    expect(activeBtn.getAttribute('aria-current')).toBe('page');
    expect(screen.getByRole('button', { name: 'Trang 5' })).toBeTruthy();
    expect(screen.getByRole('button', { name: 'Trang 12' })).toBeTruthy();
    expect(screen.getAllByText('…')).toHaveLength(1);

    rerender(
      <Pagination page={5} totalPages={12} totalItems={140} itemLabel="video" onPageChange={vi.fn()} />
    );

    expect(screen.getByText('Trang 6 / 12')).toBeTruthy();
    expect(screen.getByRole('button', { name: 'Trang 6' }).getAttribute('aria-current')).toBe('page');
    expect(screen.getAllByText('…')).toHaveLength(2);
    expect(screen.getByRole('button', { name: /Trang trước/i }).disabled).toBe(false);
    expect(screen.getByRole('button', { name: /Trang sau/i }).disabled).toBe(false);

    rerender(
      <Pagination page={11} totalPages={12} totalItems={140} itemLabel="video" onPageChange={vi.fn()} />
    );

    expect(screen.getByRole('button', { name: /Trang sau/i }).disabled).toBe(true);
  });

  it('calls onPageChange with 0-based page when clicking prev, next, or page numbers', () => {
    const onPageChange = vi.fn();
    render(
      <Pagination page={4} totalPages={12} totalItems={140} itemLabel="video" onPageChange={onPageChange} />
    );

    fireEvent.click(screen.getByRole('button', { name: /Trang trước/i }));
    fireEvent.click(screen.getByRole('button', { name: /Trang sau/i }));
    fireEvent.click(screen.getByRole('button', { name: 'Trang 1' }));
    fireEvent.click(screen.getByRole('button', { name: 'Trang 12' }));

    expect(onPageChange.mock.calls).toEqual([[3], [5], [0], [11]]);
  });

  it('ignores clicks on the active page and when disabled is true', () => {
    const onPageChange = vi.fn();
    const { rerender } = render(
      <Pagination page={2} totalPages={6} totalItems={72} itemLabel="video" onPageChange={onPageChange} />
    );

    fireEvent.click(screen.getByRole('button', { name: 'Trang 3' }));
    expect(onPageChange).not.toHaveBeenCalled();

    rerender(
      <Pagination
        page={2}
        totalPages={6}
        totalItems={72}
        itemLabel="video"
        disabled
        onPageChange={onPageChange}
      />
    );

    fireEvent.click(screen.getByRole('button', { name: /Trang trước/i }));
    fireEvent.click(screen.getByRole('button', { name: /Trang sau/i }));
    fireEvent.click(screen.getByRole('button', { name: 'Trang 1' }));
    expect(onPageChange).not.toHaveBeenCalled();
  });
});

