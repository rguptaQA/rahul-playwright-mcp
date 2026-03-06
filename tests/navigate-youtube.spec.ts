import { test, expect } from '@playwright/test';

test('navigate to YouTube', async ({ page }) => {
  await page.goto('https://www.youtube.com/');
  await expect(page).toHaveURL(/youtube\.com/);
});