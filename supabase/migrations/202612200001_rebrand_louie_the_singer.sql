update public.site_settings
set
  artist_name = case
    when lower(artist_name) = 'yung kai' then 'Louie The Singer'
    else artist_name
  end,
  seo_title = regexp_replace(seo_title, 'yung kai', 'Louie The Singer', 'gi'),
  seo_description = case
    when seo_description = 'The official yung kai fan club. Find tour dates, join the community, and celebrate the music of Max Zhang.'
      then 'The official Louie The Singer fan community. Discover music, updates, and ways to join.'
    else regexp_replace(seo_description, 'yung kai', 'Louie The Singer', 'gi')
  end,
  translations = coalesce((
    select jsonb_object_agg(
      locale.key,
      case
        when jsonb_typeof(locale.value) = 'object' then (
          select coalesce(jsonb_object_agg(
            copy.key,
            case
              when jsonb_typeof(copy.value) = 'string'
                then to_jsonb(regexp_replace(copy.value #>> '{}', 'yung kai', 'Louie The Singer', 'gi'))
              else copy.value
            end
          ), '{}'::jsonb)
          from jsonb_each(locale.value) as copy
        )
        else locale.value
      end
    )
    from jsonb_each(translations) as locale
  ), '{}'::jsonb),
  updated_at = now()
where artist_name ilike 'yung kai'
  or seo_title ilike '%yung kai%'
  or seo_description ilike '%yung kai%'
  or translations::text ilike '%yung kai%';
