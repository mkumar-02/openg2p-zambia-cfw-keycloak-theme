# Zambia Cash for Work Keycloak Theme

A custom Keycloak login theme for the Zambia Cash for Work Digital Platform, designed for the Ministry of Local Government and Rural Development.

## Features

- Modern, responsive design with Zambia government branding
- Animated background effects and micro-interactions
- Mobile-responsive layout
- Keycloak integration with internationalization support
- Accessibility-focused design

## Theme Structure

```
zambia-cfw/
├── login/
│   ├── login.ftl              # Main login page template
│   ├── template.ftl           # Base template
│   ├── theme.properties       # Theme configuration
│   └── resources/
│       ├── css/
│       │   └── styles.css     # Complete stylesheet
│       └── img/
│           └── README.md      # Image requirements
└── README.md                  # This file
```

## Installation

1. Copy the entire `zambia-cfw` folder to your Keycloak themes directory
2. Add the required images to `login/resources/img/` (see img/README.md)
3. Configure Keycloak to use the theme:
   - Go to Realm Settings → Themes
   - Set Login Theme to "zambia-cfw"

## Customization

### Colors
The theme uses CSS custom properties (variables) that can be easily customized:

```css
:root{
  --green-300:#86efac;
  --green-500:#22c55e;
  --green-600:#16a34a;
  --green-700:#15803d;
  --green-900:#14532d;
  --green-950:#052e16;
  --orange-500:#ff6900;
  --orange-600:#e37000;
  --orange-100:#fff1e6;
  /* ... more variables */
}
```

### Images
Replace the placeholder images in `resources/img/` with your actual assets:
- `coat-trans.png` - Zambia Coat of Arms
- `cashfinal2.png` - Main platform illustration

### Content
Edit the text content in `login.ftl` to customize:
- Header text
- Hero section content
- Footer information
- Contact details

## Browser Support

- Chrome 90+
- Firefox 88+
- Safari 14+
- Edge 90+

## Dependencies

- Font Awesome 6.4.0 (CDN)
- Google Fonts: DM Sans & DM Serif Display (CDN)
- Keycloak base theme

## License

This theme is part of the Zambia Cash for Work Digital Platform project.
