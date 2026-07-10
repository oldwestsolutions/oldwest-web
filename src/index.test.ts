import { describe, it, expect } from 'vitest';
import { hello } from '../src/index.js';

describe('{{REPO_NAME}}', () => {
  it('returns greeting', () => {
    expect(hello()).toBe('Hello from OldWest!');
  });
});
