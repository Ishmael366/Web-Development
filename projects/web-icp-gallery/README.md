# Gallery Exchange

An independently authored Internet Computer project with a real Motoko backend and React frontend. It is pinned to SDK 0.24.3 for reproducible course-era Motoko builds. The local tests use only a disposable local replica, generated test identities and virtual balances. No real money, valuable tokens, live-chain deployment, wallet transaction or paid cycles are involved.

With the pinned DFINITY SDK available (Linux/macOS, or WSL on Windows), run dfx start --background, then dfx deploy --network local from this folder. Dfx prints the frontend URL. The build writes the current backend ID into public/canister-config.json; no manual ID editing is required. Browser libraries load from pinned CDN modules. No SDK or dependencies were installed on this Mac.

The member apps offer Internet Identity sign-in as a user-initiated action. That external sign-in flow requires your own identity and is separate from the local command-line identity tests. Do not interpret local test credits or registry items as assets on a production marketplace.

CI runs verify-local.sh on an isolated runner. Its --clean flag is intended only for that disposable test environment; the normal run instructions above preserve your local replica. Backend state, authorization and upgrade-persistence results are recorded separately from browser and live-service verification.
