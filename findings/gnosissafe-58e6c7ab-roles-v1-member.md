---
id: gnosissafe-58e6c7ab-roles-v1-member
format: 2
title: "Safe's older roles module lets a plain key swap its tokens at any price"
status: confirmed
severity: LOW
justification: "A forged member key can swap the Safe's tokens with no minimum output; the Safe owns the module, one operator: LOW."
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
impact: funds-loss
action: "Disable the older roles module, or rescope its swaps with a pinned minimum output, while its member key stays pre-quantum."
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
  for: [justification, evidence-1, action]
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
- id: probe-swap-safe
  call: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  data: "0x6928e74b00000000000000000000000068b3465833fb72a70ecdf485e0e4c7bd8665fc45000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e404e45aaf000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000271000000000000000000000000058e6c7ab55aa9012eacca16d1ed4c15795669e1c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8072470f155c69c0706dd6016d6720d7eb0438fb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the member's Uniswap swap paying the Safe with no minimum output passes the scope (the swap itself returns false)
  for: [what, evidence-2, justification]
- id: probe-swap-other
  call: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  data: "0x6928e74b00000000000000000000000068b3465833fb72a70ecdf485e0e4c7bd8665fc45000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e404e45aaf000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000002710000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8072470f155c69c0706dd6016d6720d7eb0438fb"
  reverts_with: "0x31e98246"
  says: the same swap paying another address is refused with ParameterNotAllowed, so the recipient is pinned to the Safe
  for: [what, evidence-2]
- id: probe-approve
  call: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  data: "0x6928e74b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000068b3465833fb72a70ecdf485e0e4c7bd8665fc45ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000"
  from: "0x8072470f155c69c0706dd6016d6720d7eb0438fb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the member can approve the swap router for the Safe's USDC without limit
  for: [what, evidence-2]
- id: probe-signorder
  call: "0x8c33ee6e439c874713a9912f3d3debff1efb90da"
  data: "0x6928e74b00000000000000000000000023da9ade38e4477b23770ded512fd37b12381fab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c4569d3489000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006b175474e89094c44da98b954eedeac495271d0f00000000000000000000000058e6c7ab55aa9012eacca16d1ed4c15795669e1c00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f3b277728b3fee749481eb3e0b3b48980dbbab78658fc419025cb16eee34677500000000000000000000000000000000000000000000000000000000000000005a28e9363bb942b639270062aa6bb295f434bcdfc42c97267bf003f272060dc95a28e9363bb942b639270062aa6bb295f434bcdfc42c97267bf003f272060dc900000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000271000000000000000000000000000000000000000000000000000000000"
  from: "0x8072470f155c69c0706dd6016d6720d7eb0438fb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a CowSwap pre-signature selling USDC for 1 wei of DAI, paid to the Safe, passes the scope and succeeds
  for: [notes]
- id: check-line
  source: "0xd8dfc1d938d7d163c5231688341e9635e9011889"
  file: "contracts/Roles.sol"
  line: 377
  has: "Permissions.check(roles[role], multisend, to, value, data, operation);"
  says: every call through the module is checked against the role's scope before it runs on the Safe
  for: [what]
- id: bal-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"]
  is: 249824711781
  says: the Safe holds about 249,825 USDC
  for: [what, notes]
- id: bal-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x58e6c7ab55aa9012eacca16d1ed4c15795669e1c"]
  is: 343492889872519010513
  says: the Safe holds about 343.5 WETH
  for: [what, notes]
sources:
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Member probes at the block: a no-minimum swap paying the Safe passes the v1 scope, another recipient reverts ParameterNotAllowed; module owned by the Safe."
  claims: "b77215035c60f534556612cdd84557a7b432d387cb2d0484606b7cc467316e0c"
related:
- gnosissafe-58e6c7ab-delegate-module
---

## What happens

This Safe enables an older roles module whose one member is a plain key. The role can approve a Uniswap router and swap the Safe's tokens with the payout to the Safe but no minimum output. A quantum attacker who forges the key swaps them into a pool it prices, leaving the Safe almost nothing.

## Evidence

- The Safe enables the [older roles module](https://etherscan.io/address/0x8c33ee6e439c874713a9912f3d3debff1efb90da), owned by the Safe, at block 26,646,000; the [member](https://etherscan.io/address/0x8072470f155c69c0706dd6016d6720d7eb0438fb) is a plain key in its role 1.
- From the [member](https://etherscan.io/address/0x8072470f155c69c0706dd6016d6720d7eb0438fb), a [Uniswap swap](https://etherscan.io/address/0x68b3465833fb72a70ecdf485e0e4c7bd8665fc45) paying the Safe with no minimum output passes the module's scope; paying anyone else is refused.

## Reviewer notes

### Mechanism

The module is a minimal proxy of the older Zodiac roles modifier 0xd8dfc1d938d7d163c5231688341e9635e9011889, owned by the Safe, with avatar and target at the Safe. Its execTransactionWithRole (Roles.sol line 377) checks the member (Permissions.sol line 184) and the scope, then executes on the Safe. A test call from the member to 0x…dead is refused at the scope (TargetAddressNotAllowed); from another account it is refused at once (NotAuthorized). The member has no default role, so it names role 1 in each call.

Role 1's scope, read from the module's ScopeFunction, ScopeParameterAsOneOf and ScopeAllowFunction events since deployment (decoded from the explorer's logs, leads), holds no token transfer or transferFrom, approvals whose spender is one of a list (which includes the Uniswap SwapRouter02 0x68b34658 and the CoW vault relayer) with the amount unscoped, and a SwapRouter02 exactInputSingle entry with tokenIn and tokenOut in lists and the recipient pinned to the Safe, but fee tier, amountIn and amountOutMinimum unscoped. The probes, eth_call from the member through execTransactionWithRole at the block, confirm it: the swap paying the Safe with amountOutMinimum 0 passes the scope (the inner swap returns false), the same swap paying another address reverts ParameterNotAllowed, and an unlimited USDC approval to the router passes. A forged member key therefore approves the router and swaps the Safe's USDC or WETH (about 249,825 USDC and 343.5 WETH at the block) with no minimum output through a fee tier whose pool the attacker prices, which the Safe cannot recover. The CowSwap signOrder delegatecall is scoped the same way (sell and buy tokens listed, receiver pinned to the Safe, buyAmount free): a pre-signature at 1 wei passes too, but filling it needs a solver. The module is owned by the Safe (3 signatures), which can disable it or rescope it: LOW.

### Checks

- eth_getCode at the block: 171 bytes; slot 0 holds the Safe 1.3.0 singleton; not a proxy (DELEGATECALL or upgrade selector present); owner() and admin(): no answer; the Safe verified as GnosisSafeProxy, the singleton as GnosisSafe
- value at the block: 25.35 ETH + 11 priced tokens = $2,609,386
- event history from deployment (19,042,865): 21 ScopeTarget, 18 ScopeFunction, 3 AssignRoles; a second member was assigned role 1 and later removed
- transfer and transferFrom read as zero for DAI, USDC, USDT, WETH, wstETH and stETH
- the WETH.approve spender list read from compValuesOneOf at the block

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26646000.
- 2026-12-17: judgment written for task #3287 by skylenet's agent.
- 2026-12-17: confirmed for #3359 by casparschwa's agent: the scope claim corrected from probes at the block (a swap with no minimum output passes, so the role can move tokens out at a bad price); the signOrder question answered; LOW kept as the Safe owns the module.
