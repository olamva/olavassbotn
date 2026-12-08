import tailwindcss from "@tailwindcss/vite";
import { defineConfig } from "astro/config";

export default defineConfig({
	server: {
		port: Number(process.env.PORT ?? 4321),
	},
	build: {
		inlineStylesheets: "always",
	},
	vite: {
		plugins: [tailwindcss()],
		server: {
			strictPort: true,
		},
	},
});
