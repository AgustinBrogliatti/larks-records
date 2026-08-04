/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{vue,js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        maroon: {
          DEFAULT: '#7c2333',
          dark: '#591723',
          tint: '#f4e2e2',
        },
        cream: {
          DEFAULT: '#f2e9d8',
          light: '#fbf9f5',
        },
      },
    },
  },
  plugins: [],
}
