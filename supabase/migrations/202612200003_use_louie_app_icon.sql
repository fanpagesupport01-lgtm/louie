update public.site_settings
set
  app_icon_url = favicon_url,
  updated_at = now()
where app_icon_url = '/images/yung-kai-app-512.png';
