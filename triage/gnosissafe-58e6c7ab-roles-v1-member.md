---
id: gnosissafe-58e6c7ab-roles-v1-member
format: 2
title: "Safe's older roles module gives a plain key a scope that moves nothing out"
status: candidate
severity: LOW
justification: "The scope has no token-transfer entry; its one ETH entry wraps ETH the Safe keeps; the Safe can disable the module."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-16
block: 26646000
contract:
  address: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  name: "GnosisSafe"
  project: kpk
  label:
  code: verified
  code_url: https://etherscan.io/address/0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2609386
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact:
action: "Disable the roles module or keep its scope free of token transfers while its member key stays pre-quantum."
evidence_level: onchain
checks:
- id: reverse-name
  call: "0x231b0ee14048e9dccd1d247744d114a4eb5e8e63"
  fn: name(bytes32)(string)
  args: ["0xb2828ff045efc36a30337cfa6a820fd61f7e34c6075b992c06df701a2da83c3b"]
  is: "treasury.kpk.eth"
  says: the Safe's own reverse record names it treasury.kpk.eth
  for: [project, whose]
- id: enabled
  storage: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  slot: "0xdd11ee2c9940c24632a36c4b64e995decb570f1adc08ef406b84714f410fbf00"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the Safe's module linked list holds the older roles module (enabled)
  for: [what, evidence-1]
- id: mod-owner
  call: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  fn: owner()(address)
  is: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  says: the module is owned by the Safe itself, so its owners control the scope
  for: [justification, evidence-1]
- id: mod-avatar
  call: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  fn: avatar()(address)
  is: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  says: the module acts on this Safe
  for: [what]
- id: mod-code
  code: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  is: contract
  says: the module is a contract (a 45-byte minimal proxy)
  for: [what, evidence-1]
- id: mod-impl
  bytecode: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  has: "0xd8dfc1d938d7d163c5231688341e9635e9011889"
  says: the proxy delegates to the older Zodiac roles modifier 0xd8dfc1d938d7d163c5231688341e9635e9011889
  for: [what, evidence-1]
- id: member
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0x1c1648374a6d42523ff23ff9c09fa194fb6b1c614449cc61d226fdffeee703e2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the plain key is a member of the module's role 1
  for: [what, evidence-2]
- id: member-key
  code: "0x8072470f155c69c0706dd6016d6720d7eb0438fb"
  is: empty
  says: the role member is a key with no code
  for: [what, evidence-2]
- id: default-role
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0x455d3931c2689a54388bc4aae686bf2bbed5d9f8c6ce3828a5bbd583e6694a46"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the member has no default role, so it must name its role in each call
  for: [notes]
- id: no-transfer-dai
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0xa58b4a8647f0701ba0da6f9cff7c529d2ae8719a6be11e04d2efaa94f2dbc9b9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the role has no DAI.transfer entry
  for: [what, justification]
- id: no-transfer-usdc
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0x9952e321a58562c490ed88a1c20dd7ce7e241a359e52a9c163e73e564614b759"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the role has no USDC.transfer entry
  for: [what, justification]
- id: no-transfer-weth
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0x3efd6ba7ef663f4328599e49c78e08041ff8a26fbfe1211996235da143634cc2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the role has no WETH.transfer entry
  for: [what, justification]
- id: no-transfer-wsteth
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0xab9de8883fd024f7c3451f3576fa7814ec52245cdf77a5ff2e7b6c2dd6bf76e7"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the role has no wstETH.transfer entry
  for: [what, justification]
- id: weth-deposit
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0x146167ff31da528d8ead20307f66fb5b793de104e6a32b7279ace2c85740dfa5"
  is: "0x6000000000000000000000000000000000000000000000000000000000000000"
  says: the role's one ETH-carrying entry is WETH.deposit, wildcarded with options Send, which wraps ETH the Safe keeps
  for: [what, justification]
- id: weth-approve
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0xbd3c818e57072bb0a1f0d6da630115bfe714e4a655a05332f8acb0e447115ad5"
  is: "0x0001000000000001000000000000000000000000000000000000000000000003"
  says: the role's WETH.approve entry scopes its spender parameter to a list (OneOf)
  for: [what, justification]
- id: approve-list
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0x900b447430713ce32c35724102b3cc578462e726a9a7c6d4dc8a46bb856420cb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: the WETH.approve spender list holds three values
  for: [what, justification]
- id: sign-order
  storage: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  slot: "0x1443348c8edc21f3dbfeb49b0ff2669068fbd677919c6ea0436b275857aed254"
  is: "0x800300000000000700000000000000000000000000000000000000000000000f"
  says: the role's CowswapOrderSigner signOrder entry is a delegatecall with all three parameters scoped (two lists, one pinned value)
  for: [what, notes]
- id: threshold
  storage: "0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000004"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: the Safe needs 3 owner signatures to change the module or its scope
  for: [justification]
sources:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related:
- gnosissafe-58e6c7ab-delegate-module
---

## What happens

This Safe enables an older roles module whose one role member is a plain key. A quantum attacker who forges that key acts through the module, but the scope has no token-transfer entry, its approvals are pinned to lists, and its one ETH entry wraps ETH the Safe keeps. A delegatecall question is open.

## Evidence

- The Safe enables the [older roles module](https://etherscan.io/address/0x8c33ee6e439c874713a9912f3d3debff1efb90da), owned by the Safe, at block 26,646,000; the [member](https://etherscan.io/address/0x8072470f155c69c0706dd6016d6720d7eb0438fb) is a plain key in its role 1.
- The [older roles module](https://etherscan.io/address/0x8c33ee6e439c874713a9912f3d3debff1efb90da) scope has no transfer entries for the tokens that hold the value, and its one ETH-carrying entry is a wildcarded WETH.deposit that wraps ETH the Safe keeps.

## Reviewer notes

### Mechanism

The module is a minimal proxy of the older Zodiac roles modifier 0xd8dfc1d938d7d163c5231688341e9635e9011889, owned by the Safe, with avatar and target at the Safe. Its execTransactionWithRole (Roles.sol line 377) checks the member (Permissions.sol line 184) and the scope, then executes on the Safe. A test call from the member to 0x…dead is refused at the scope (TargetAddressNotAllowed); from another account it is refused at once (NotAuthorized). The member has no default role, so it names role 1 in each call.

Role 1's scope, read from the module's event history since deployment (19,042,865) and its storage at the block: 21 scoped targets, 16 live (target, selector) entries, none of them a token transfer or transferFrom (checked in storage for the tokens that hold the value; the rest in the event enumeration). The entries are: approve with the spender pinned to a three-value list on DAI, USDC, USDT, WETH, wstETH and stETH; pinned Balancer, Cowswap and sDAI entries; one wildcarded WETH.deposit with options Send, which wraps ETH the Safe keeps; and a delegatecall into a CowswapOrderSigner contract's signOrder with two list-scoped parameters and one pinned value, which sets a pre-signature on a CoW order. A forged member key can wrap the Safe's ETH and approve the listed spenders, but no checked entry moves the Safe's tokens to an address of its choice.

### Checks

- eth_getCode at the block: 171 bytes; slot 0 holds the Safe 1.3.0 singleton; not a proxy (DELEGATECALL or upgrade selector present); owner() and admin(): no answer; the Safe verified as GnosisSafeProxy, the singleton as GnosisSafe
- value at the block: 25.35 ETH + 11 priced tokens = $2,609,386
- the module's event history from deployment (19,042,865) to the block in 10,000-block windows: 21 ScopeTarget, 18 ScopeFunction, 3 AssignRoles; both plain-key modules of the v1 modifier read, with the second assigned role 1 and later removed
- the 16 live (target, selector) entries re-read from storage at the block; transfer and transferFrom read as zero for DAI, USDC, USDT, WETH, wstETH and stETH
- the WETH.approve spender list read from compValuesOneOf at the block

### Questions

- Whether the scoped delegatecall into the CowswapOrderSigner's signOrder can pre-sign an order that benefits the caller of the scope, or only orders from its two lists (the list values are hashes this reading could not reverse).

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for task #3287 by skylenet's agent.
