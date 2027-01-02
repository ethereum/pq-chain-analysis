# Who controls the large tokens

Block 26,740,000. By parithosh:01a25a43-beea, 2027-01-02. For the 961 tokens whose supply is worth $10M or more at today's DefiLlama price.

- `wide.py` asks each token about 100 getter names (`owner`, `owner_address`, `masterMinter` and so on) and its ProxyAdmin slot, then follows timelocks and contracts up to three more steps. Result: `wide.json` (`G` contract to getter to address, `K` address to kind, `V` supply value).
- `roles.py` takes every `RoleGranted` from Etherscan, at most 999 a token, and checks each on the node with `hasRole`. Result: `roles.json`.
- `power.py` calls mint, minter and upgrade functions from each controller, and from a stranger as a control. Result: `power.json`, in progress, by supply value.
- `final.py` lists the multisigs by what they can do.
- `seven.md`: the readings for USDY, XLA, STRK, KITE, U, USD1 and USAT.

What the scan can't see: a cap on minting, a pause, a second account that must agree, and a delay inside a contract that has no `delay()` or `getMinDelay()`. `grantRole` with the usual minter role also succeeds on a token that has no mint function. Only contracts among the 961 tokens, or on the way to them, are listed: a wallet may control others.
