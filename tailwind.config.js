/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{vue,js,ts,jsx,tsx}'],
  theme: {
    extend: {
      colors: {
        maroon: {
          DEFAULT: '#872639',
          dark: '#5f1b28',
          tint: '#f1e5e7',
        },
        cream: {
          DEFAULT: '#fbb03b',
          light: '#fdd18c',
        },
        sky: {
          DEFAULT: '#93cff4',
        },
      },
    },
  },
  plugins: [],
}
