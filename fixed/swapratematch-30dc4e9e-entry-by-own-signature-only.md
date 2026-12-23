---
id: swapratematch-30dc4e9e-entry-by-own-signature-only
format: 2
title: Opium swap-rate makers whose accounts take real code cannot sign orders
status: candidate
severity: INFORMATIONAL
justification: A maker that moves to real code can no longer place orders; nothing it holds is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  name: SwaprateMatch
  project: opium
  code: verified
  code_url: https://etherscan.io/address/0x30dc4e9e26f24acefa8067e71e1cd4363a05001e#code
  copies: 2
  family: 5f3206dbffeb77e0be83f2af5c84f5a0
  upgradeable: 'no'
value:
  usd: 21
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that accounts with real code cannot sign orders here before whitelisting this matcher again.
evidence_level: source
checks:
- id: ecdsa
  source: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  file: SwaprateMatch.sol
  line: 3404
  has: return ecrecover(_hash, v, r, s);
  says: the order signature is recovered with ecrecover directly, no signature library
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  file: SwaprateMatch.sol
  lines:
  - 3367
  - 3373
  has: return _address == recovered;
  says: verifySignature requires a 65-byte signature whose recovered address equals the given address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: both-sigs
  source: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  file: SwaprateMatch.sol
  lines:
  - 3498
  - 3510
  has: bool result = verifySignature(orderHash, _order.signature, _order.makerAddress);
  says: validateSignature compares the signer with the order's maker and marks the order verified only after a valid
    signature
  for:
  - evidence-1
  - justification
  - what
- id: core-create
  source: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  file: SwaprateMatch.sol
  lines:
  - 3620
  - 3648
  has: Core(registry.getCore()).create(_derivative, fillable, [_leftOrder.makerAddress, _rightOrder.makerAddress]);
  says: create validates both orders' signatures and then opens the derivative for the two makers through the core
  for:
  - what
- id: no-1271
  selector: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - action
  - evidence-1
  - what
- id: cancel
  source: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  file: SwaprateMatch.sol
  line: 3454
  has: require(msg.sender == _order.makerAddress
  says: a maker cancels its order by a direct call, without a signature
  for:
  - justification
- id: withdraw
  source: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  file: SwaprateMatch.sol
  lines:
  - 3464
  - 3467
  has: _token.safeTransfer(msg.sender, balance);
  says: fee balances are paid to their recipient by a direct call, without a signature
  for:
  - justification
- id: team
  source: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  file: SwaprateMatch.sol
  line: 3
  has: Source code of Opium Protocol
  says: the verified source names Opium Protocol
  for:
  - project
- id: registry
  call: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  fn: getRegistry()(address)
  is: '0xc955f3c0d5a87710996d13b1f9aa3a77552d7a7e'
  says: the matcher uses this Opium registry
  for:
  - notes
- id: spender
  call: '0xc955f3c0d5a87710996d13b1f9aa3a77552d7a7e'
  fn: getTokenSpender()(address)
  is: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  says: the registry's token spender
  for:
  - evidence-2
- id: core
  call: '0xc955f3c0d5a87710996d13b1f9aa3a77552d7a7e'
  fn: getCore()(address)
  is: '0xafda317cb15967c2fd379885de227ca236e59cd3'
  says: the registry's core
  for:
  - evidence-2
- id: whitelist
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: getWhitelist()(address[])
  is:
  - '0xd60f0a53c7e97f78fe4ac9013f5749920c601494'
  - '0x09a439c50465e447cb1a662da536f23a7e39374e'
  says: the token spender whitelists two other addresses, not this matcher nor its core
  for:
  - action
  - evidence-2
  - what
- id: spender-refuses-match
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: claimTokens(address,address,address,uint256)()
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  - '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  - 0
  from: '0x30dc4e9e26f24acefa8067e71e1cd4363a05001e'
  reverts_with: Only whitelisted allowed
  says: the token spender refuses to move tokens for this matcher
  for:
  - action
  - evidence-2
  - what
- id: spender-refuses-core
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: claimTokens(address,address,address,uint256)()
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - '0xafda317cb15967c2fd379885de227ca236e59cd3'
  - '0xafda317cb15967c2fd379885de227ca236e59cd3'
  - 0
  from: '0xafda317cb15967c2fd379885de227ca236e59cd3'
  reverts_with: Only whitelisted allowed
  says: the token spender refuses to move tokens for the registry's core
  for:
  - evidence-2
  - what
- id: governor
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: governor()(address)
  is: '0xdbc2f7f3bccccf54f1bda43c57e8ab526e379df1'
  says: the governor that can propose and commit a new whitelist
  for:
  - what
- id: gov-owners
  call: '0xdbc2f7f3bccccf54f1bda43c57e8ab526e379df1'
  fn: getOwners()(address[])
  is:
  - '0x9db0eff35a33c4c3bb1be8fbfcc3b2f2880919b0'
  says: the governor is a Safe with a single owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30dc4e9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Opium SwaprateMatch: create opens a derivative only if both makers'' orders ecrecover to the makers,
    no ERC-1271 and no direct way to place an order, so PQ-19 step 3 gives entry-by-own-signature-only (PQ-21),
    INFORMATIONAL, candidate. Dormant: the token spender refuses the matcher and its core until its governor (a
    1-of-1 Safe, 1-hour timelock) whitelists them. Refuter agrees; verify_card accepted. Open: whose the 20.75 DAI
    are.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create requires each order's ecrecover signer to equal its maker, no ERC-1271 (ecdsa, compare, both-sigs, no-1271); the spender refuses matcher and core (spender-refuses-match, spender-refuses-core)"
  claims: "32e24e2a35c5bfa536718b7ae4ddf6a228b7a9aa2baa1be898be27f9c8506a3f"
related: []
---

## What happens

This Opium matcher opens a derivative only if both makers signed their orders with ECDSA. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation still works. It is dormant: Opium's token spender refuses it and its core until the spender's governor whitelists them.

## Evidence

- [create](https://etherscan.io/address/0x30dc4e9e26f24acefa8067e71e1cd4363a05001e#code) requires each order's ECDSA signer to equal its maker; there is no ERC-1271 path.
- The [token spender](https://etherscan.io/address/0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af#readContract) whitelist names neither this matcher nor its core.

## Reviewer notes

### Mechanism

create (lines 3601-3649) checks both orders with validateSignature (3498-3510), which skips orders already verified and otherwise calls verifySignature (3367-3373): the 65-byte signature is recovered with a hand-written ecrecover call (3404, no library) and must equal the order's makerAddress; only then is verified[orderHash] set. No ERC-1271 call exists. Margin and fees move through the registry's TokenSpender (claimTokens, onlyWhitelisted), and Core.create (registry core) also claims margin from its caller through the same spender. At block 26,438,999 the spender's whitelist holds two other addresses, and claimTokens reverts 'Only whitelisted allowed' when called from this matcher or from its core, so create cannot complete today. The spender's governor (a Safe 1.1.1 whose single owner, threshold 1, is a contract) can propose a new whitelist and commit it after the one-hour timelock, which would reopen the path. cancel (msg.sender == maker) and withdraw (fee balances paid to msg.sender) take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct call that places an order: create checks the signature of both orders whoever sends it, and verified[] is set only after a valid signature (lines 3498-3510), so this is not the signed-shortcut root issue (no direct path for the same act).
- Ruled out: Core.create called directly: it takes both margins from its own caller and mints both sides; it does not match a maker's order against another maker's, and the core is not whitelisted at the spender either.
- Ruled out: an ERC-1271 path: isValidSignature is absent from the code.
- Ruled out: a fixed gas amount: the ecrecover is a Solidity 0.5.16 call that forwards all gas.
- Ruled out: a rechecked signature (PQ-15): each order's signature is checked in the same call that fills it, and later fills skip it.
- Ruled out: the path closed for good: the governor of the token spender can whitelist this matcher and its core again; whether that governor's owner contract can still act was not read.
- Ruled out: the other address with the same code is not covered by this card.

### Questions

- Whose are the 20.75 DAI this address holds? Fee balances are credited to relayers, affiliates or Opium's commission address (balances[opium][DAI] is 0), and reading which recipient is owed them needs the contract's logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
