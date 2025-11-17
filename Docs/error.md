1 of 1 unhandled error
Server Error
ModuleBuildError: Module build failed (from ./node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/loader.cjs):
Error: Unable to find `app` directory
    at file:///home/hub/public_html/wiki/scripts/nextra/node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/dist/server/loader.js:15:9
    at ModuleJob.run (node:internal/modules/esm/module_job:263:25)
    at async ModuleLoader.import (node:internal/modules/esm/loader:540:24)
    at async Object.loader (/home/hub/public_html/wiki/scripts/nextra/node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/loader.cjs:18:24)

This error happened while generating the page. Any console logs will be displayed in the terminal window.
Call Stack
<unknown>
file:///home/hub/public_html/wiki/scripts/nextra/node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/dist/server/loader.js (15:9)
ModuleJob.run
node:internal/modules/esm/module_job (263:25)
async ModuleLoader.import
node:internal/modules/esm/loader (540:24)
async Object.loader
/home/hub/public_html/wiki/scripts/nextra/node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/loader.cjs (18:24)
<unknown>
file:///home/hub/public_html/wiki/scripts/nextra/node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/dist/server/loader.js (15:9)
ModuleJob.run
node:internal/modules/esm/module_job (263:25)
async ModuleLoader.import
node:internal/modules/esm/loader (540:24)
async Object.loader
file:///home/hub/public_html/wiki/scripts/nextra/node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/loader.cjs (18:24)
processResult
file:///home/hub/public_html/wiki/node_modules/.pnpm/next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1/node_modules/next/dist/compiled/webpack/bundle5.js (28:398653)
<unknown>
file:///home/hub/public_html/wiki/node_modules/.pnpm/next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1/node_modules/next/dist/compiled/webpack/bundle5.js (28:400370)
<unknown>
file:///home/hub/public_html/wiki/node_modules/.pnpm/next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1/node_modules/next/dist/compiled/loader-runner/LoaderRunner.js (1:8645)
<unknown>
file:///home/hub/public_html/wiki/node_modules/.pnpm/next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1/node_modules/next/dist/compiled/loader-runner/LoaderRunner.js (1:5828)
r.callback
file:///home/hub/public_html/wiki/node_modules/.pnpm/next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1/node_modules/next/dist/compiled/loader-runner/LoaderRunner.js (1:4039)
Object.loader
file:///home/hub/public_html/wiki/scripts/nextra/node_modules/.pnpm/nextra@4.6.0_next@13.5.11_react-dom@18.3.1_react@18.3.1__react@18.3.1__react-dom@18.3.1_ae546d743ce7b391b43d952c84a5798b/node_modules/nextra/loader.cjs (22:5)
process.processTicksAndRejections
node:internal/process/task_queues (95:5)