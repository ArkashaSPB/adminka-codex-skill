# Wiring Checklist

After `scaffold_from_prices.sh` completes, wire the new module in these places.

## Frontend

1. `admin/resources/js/data/routes.tsx`
- Add routes for list/edit/create pages.
- Use lazy imports aligned with existing style.

2. `admin/resources/js/data/menu.ts`
- Add section/menu item(s) for the new module.

3. `admin/resources/js/data/ui.tsx` (only if module adds showcase UI examples)
- Register UI demo pages if required.

## Backend

1. Create controller and requests in `admin/app/Http/Controllers` and `admin/app/Http/Requests`.
2. Add model and migration in `admin/app/Models` and `admin/database/migrations`.
3. Register API routes in `admin/routes/api.php`.

## Validation

1. Build frontend in `admin/`: `npm run build`.
2. Run project tests as needed.
3. Open admin UI and verify list/edit/create flows.
