update public.site_settings
set
  translations = coalesce((
    select jsonb_object_agg(
      locale.key,
      case
        when jsonb_typeof(locale.value) = 'object' then locale.value - array[
          'bioHistory1',
          'bioHistory2',
          'bioHistory3',
          'bioHistory4',
          'bioHistory5',
          'bioBorn',
          'bioRealName',
          'bioRootCities',
          'bioSoundGenres',
          'bioLead',
          'heroRole',
          'heroDescription'
        ]::text[]
        else locale.value
      end
    )
    from jsonb_each(translations) as locale
  ), '{}'::jsonb),
  updated_at = now()
where translations::text ~ '"(bioHistory[1-5]|bioBorn|bioRealName|bioRootCities|bioSoundGenres|bioLead|heroRole|heroDescription)"';
