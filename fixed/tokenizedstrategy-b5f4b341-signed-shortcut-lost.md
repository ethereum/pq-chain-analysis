---
id: tokenizedstrategy-b5f4b341-signed-shortcut-lost
format: 2
title: Strategy share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  name: TokenizedStrategy
  code: verified
  code_url: https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code
  proxy_of: '0xd377919fa87120584b21279a491f82d5265a139c'
  copies: 414
  family: 2d0a5794702ae3c69a2c9e307699464e
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d377919fa87120584b21279a491f82d5265a139c'
  says: the address runs the Yearn TokenizedStrategy code at 0xd377919f for its share token
  for:
  - what
- id: ts-address
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: tokenizedStrategyAddress()(address)
  is: '0xd377919fa87120584b21279a491f82d5265a139c'
  says: the strategy names the same TokenizedStrategy code
  for:
  - notes
- id: permit-recover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 3335
  - 3338
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: permit requires the ecrecover result to equal the owner named in the call, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-ecrecover
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  line: 3311
  has: address recoveredAddress = ecrecover(
  says: the recovery is the ecrecover precompile
  for:
  - notes
- id: permit-approve
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  line: 3340
  has: _approve(_strategyStorage(), recoveredAddress, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve-direct
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 3080
  - 3081
  has: _approve(_strategyStorage(), msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xd377919fa87120584b21279a491f82d5265a139c'
  file: TokenizedStrategy.sol
  lines:
  - 2296
  - 2307
  has: _mint(S, receiver, shares);
  says: a deposit takes the depositor's asset and mints shares to the receiver
  for:
  - whose
- id: no-1271-impl
  bytecode: '0xd377919fa87120584b21279a491f82d5265a139c'
  has: 1626ba7e
  absent: true
  says: the TokenizedStrategy code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-own
  bytecode: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  has: 1626ba7e
  absent: true
  says: the strategy's own code has no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-2
  - what
- id: assets
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: totalAssets()(uint256)
  is: '0'
  says: the strategy accounts no assets at the block
  for:
  - evidence-2
  - what
- id: asset
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the strategy's asset is USDC
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  is: '0'
  says: the strategy holds no USDC
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  is: '0'
  says: the strategy holds no ETH
  for:
  - notes
- id: name
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: name()(string)
  is: USD Hub QQQon
  says: the strategy's name at the block
  for:
  - notes
- id: shutdown
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: isShutdown()(bool)
  is: 'false'
  says: the strategy is not shut down
  for:
  - notes
- id: open
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: open()(bool)
  is: 'false'
  says: deposits are not open to everyone at the block
  for:
  - evidence-2
  - what
- id: maxdep-mgmt
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x65543d90d74c4887254b1d878f21f7e82ece69e9'
  is: '0'
  says: its management cannot deposit at the block
  for:
  - what
- id: maxdep-plain
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000001234'
  is: '0'
  says: a plain address cannot deposit at the block
  for:
  - what
- id: management
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  fn: management()(address)
  is: '0x65543d90d74c4887254b1d878f21f7e82ece69e9'
  says: the strategy's management at the block
  for:
  - what
- id: mgmt-code
  code: '0x65543d90d74c4887254b1d878f21f7e82ece69e9'
  is: empty
  says: the management account has no code
  for:
  - notes
- id: mgmt-nonce
  nonce: '0x65543d90d74c4887254b1d878f21f7e82ece69e9'
  min: 17
  says: 'the management account has sent transactions: a live key'
  for:
  - what
- id: setopen-mgmt
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  data: '0x6fdca5e00000000000000000000000000000000000000000000000000000000000000001'
  from: '0x65543d90d74c4887254b1d878f21f7e82ece69e9'
  is: 0x
  says: setOpen(true) succeeds from the management at the block
  for:
  - evidence-2
  - what
- id: setopen-plain
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  data: '0x6fdca5e00000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '!management'
  says: setOpen is the management's alone
  for:
  - evidence-2
  - what
- id: setallowed-mgmt
  call: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  data: '0x4697f05d00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  from: '0x65543d90d74c4887254b1d878f21f7e82ece69e9'
  is: 0x
  says: setAllowed(depositor, true) succeeds from the management at the block
  for:
  - what
- id: last-call
  tx: '0x1e2a096a9be9370d883dc23ba1ffc0c6ad33bec0f42154a7394f3d3570404940'
  to: '0xb5f4b341bd59deb433c009f371e3292fba9ebcfd'
  ok: true
  says: the latest call in the 90 days (block 26,177,989), the management's acceptManagement()
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b5f4b341, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn TokenizedStrategy ''USD Hub QQQon'' (ysUSDC over USDC): permit is ECDSA-only (recovered
    address must equal the owner, no ERC-1271), approve works directly. First proposed as a removal (unused); the
    first refuter objected that the live management EOA 0x6554...69e9 can reopen deposits (setOpen/setAllowed succeed
    from it) and the address had 9 calls in 90 days, so the reader sent it back (redo). Rewritten by the same author
    as an INFORMATIONAL PQ-19 notice that states the dormancy (0 shares, 0 assets, deposits closed) and that management
    can reopen them; second round by the same refuter: agree, no objection (it confirmed the open flag gates maxDeposit,
    together with a fresh QQQon/USD feed). Re-rated LOW -> INFORMATIONAL. Project left empty (strategy and management
    may belong to another team). The copy in use 0x470e...7435 has its own row and card in this batch.'
related: []
---

## What happens

This Yearn strategy token lets a holder approve a spender by ECDSA permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is dormant: no shares, no assets, deposits closed; its management can open them.

## Evidence

- [permit](https://etherscan.io/address/0xd377919fa87120584b21279a491f82d5265a139c#code) requires the ecrecover result to equal the owner; approve sets the caller's allowance with no signature.
- [The strategy](https://etherscan.io/address/0xb5f4b341bd59deb433c009f371e3292fba9ebcfd) has 0 shares and 0 assets at the block and open() is false; its management can call setOpen.

## Reviewer notes

### Mechanism

The address runs its own strategy code and delegates its share token to Yearn's TokenizedStrategy at 0xd377919f (EIP-1967 slot and tokenizedStrategyAddress). permit (TokenizedStrategy.sol lines 3297-3342) hashes the EIP-712 Permit struct with the owner's nonce, calls ecrecover and requires a non-zero result equal to the owner named in the call (lines 3335-3338), then sets the allowance (line 3340). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (lines 3080-3081) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. Deposits (lines 2286-2310) take the depositor's USDC and mint shares to the receiver. At the block the strategy (USD Hub QQQon, ysUSDC) is dormant: totalSupply and totalAssets are 0, it holds no USDC or ETH, open() is false and maxDeposit is 0 for its management and a plain address. Its management 0x65543d90 (no code, nonce 17) can call setOpen(true) and setAllowed (both succeed from it at the block; a plain address gets '!management'); an eth_call with the open flag (byte 1 of slot 0) set shows open() true and maxDeposit unlimited for a plain address. Its latest call in the 90 days is management's acceptManagement at block 26,177,989.

### Checks

- Header facts: this address alone, at block 26,438,999; 414 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ecrecover, and the ERC-1271 selector 0x1626ba7e is in neither the strategy's code nor the TokenizedStrategy code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: removing the row as not in use: it holds nothing, but its live management can open deposits, and it had 9 calls in the 90 days, the latest management's acceptManagement.
- Ruled out: a shutdown that closes deposits for good: isShutdown() is false at the block.
- Ruled out: other addresses running this code are their own rows; this card speaks only of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
