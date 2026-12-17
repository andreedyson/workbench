# Next.js + TanStack React Query + Axios Pattern

Use this reference when the repo uses Axios + `@tanstack/react-query`. Always prefer the repo's existing file structure if it differs.

## Axios client split
Check `src/lib/axios.ts` (or equivalent):
- **`api`** — Silent reads (`GET`). No success toast; global interceptor handles `401` and error normalization.
- **`apiToast`** (or equivalent mutation client) — Mutations (`POST`, `PUT`, `PATCH`, `DELETE`). Surfaces backend success and error messages automatically; do not stack manual `toast.error` in `onError`.
- Reuse the repo's shared `APIResponse<T>` / `PaginatedResponse<T>` types.

## Query hook template
```ts
export const thingKeys = {
  all: ["things"] as const,
  lists: () => [...thingKeys.all, "list"] as const,
  list: (filters: ThingFilters) => [...thingKeys.lists(), filters] as const,
  details: () => [...thingKeys.all, "detail"] as const,
  detail: (id: string) => [...thingKeys.details(), id] as const,
};

export const useThingDetail = (id?: string) =>
  useQuery({
    queryKey: thingKeys.detail(id ?? ""),
    queryFn: async () => {
      const res = await api.get<APIResponse<Thing>>(`/things/${id}`);
      return res.data.data;
    },
    enabled: Boolean(id),
  });
```
- Include every filter, sort, search, and pagination parameter in the query key.
- Gate queries on required context values (`enabled: Boolean(id && activePeriodId)`).

## Mutation hook template
```ts
export const useCloseThing = () => {
  const queryClient = useQueryClient();
  return useMutation({
    mutationFn: async (id: string) => {
      const res = await apiToast.patch<APIResponse<Thing>>(`/things/${id}/close`);
      return res.data.data;
    },
    onSuccess: async (_data, id) => {
      await Promise.all([
        queryClient.invalidateQueries({ queryKey: thingKeys.lists() }),
        queryClient.invalidateQueries({ queryKey: thingKeys.detail(id) }),
      ]);
    },
  });
};
```
- Invalidate every view showing the mutated entity (lists, details, summary counts/badges).
- Close modals/sheets and reset forms in the call-site `onSuccess` callback.
- Bind submit buttons to `mutation.isPending`.

## Forms
- Use `react-hook-form` + `zod` + `@hookform/resolvers/zod`.
- Surface field errors via the repo's form error component (`FormMessage` + `aria-invalid`).
- Reuse the repo's shared submit/loading button component when available.
