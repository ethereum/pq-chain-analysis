---
id: swapratematch-09a439c5-entry-by-own-signature-only
format: 2
title: 'Opium matcher: makers whose accounts take real code cannot sign orders'
status: confirmed
severity: INFORMATIONAL
justification: A maker that moves to real code can no longer have orders filled here; it can still cancel them by
  a direct call.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  name: SwaprateMatch
  project: opium
  code: verified
  code_url: https://etherscan.io/address/0x09a439c50465e447cb1a662da536f23a7e39374e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers that an account with real code cannot sign orders on this matcher; an EIP-7702 delegation still
  works.
evidence_level: source
checks:
- id: guard-init
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 445
  - 449
  has: _guardCounter = 1;
  says: the reentrancy counter starts at 1 when the contract is deployed
  for:
  - what
- id: guard-inc
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 458
  - 463
  has: _guardCounter += 1;
  says: every nonReentrant call that completes raises the counter by one
  for:
  - what
- id: create-guarded
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  line: 3647
  has: Derivative memory _derivative) public nonReentrant {
  says: create runs under the reentrancy counter
  for:
  - what
- id: guard-slot
  storage: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  slot: 2
  is: '1'
  says: 'the reentrancy counter (slot 2, after the domain separator and the registry) is still 1: no create or fee
    withdrawal has completed here'
  for:
  - what
- id: registry-slot
  storage: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  slot: 1
  is: '0x7f5f4087006ba4f4985b32f9d1079ee2f8594af8'
  says: slot 1 holds the registry, which places the reentrancy counter in slot 2
  for:
  - what
- id: registry
  call: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  fn: getRegistry()(address)
  is: '0x7f5f4087006ba4f4985b32f9d1079ee2f8594af8'
  says: the matcher uses this Opium registry
  for:
  - evidence-2
- id: spender
  call: '0x7f5f4087006ba4f4985b32f9d1079ee2f8594af8'
  fn: getTokenSpender()(address)
  is: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  says: the registry's token spender
  for:
  - evidence-2
- id: core
  call: '0x7f5f4087006ba4f4985b32f9d1079ee2f8594af8'
  fn: getCore()(address)
  is: '0xd60f0a53c7e97f78fe4ac9013f5749920c601494'
  says: the registry's core
  for:
  - evidence-2
- id: whitelist
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: getWhitelist()(address[])
  is:
  - '0xd60f0a53c7e97f78fe4ac9013f5749920c601494'
  - '0x09a439c50465e447cb1a662da536f23a7e39374e'
  says: the token spender whitelists the registry's core and this matcher
  for:
  - action
  - evidence-2
  - what
- id: no-proposal
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: proposalTime()(uint256)
  is: '0'
  says: no whitelist proposal is pending
  for:
  - notes
- id: refuses-others
  call: '0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af'
  fn: claimTokens(address,address,address,uint256)()
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  - '0x09a439c50465e447cb1a662da536f23a7e39374e'
  - '0x09a439c50465e447cb1a662da536f23a7e39374e'
  - 0
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only whitelisted allowed
  says: the token spender refuses a caller that is not on its whitelist
  for:
  - notes
- id: only-whitelisted
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 2384
  - 2396
  has: if (whitelist[i] == msg.sender) {
  says: the token spender moves tokens only for callers on its whitelist
  for:
  - what
- id: take-fees
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  line: 3591
  has: tokenSpender.claimTokens(feeToken, _order.makerAddress, address(this), fees);
  says: the matcher moves order fees through the registry's token spender
  for:
  - notes
- id: margin-claim
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  line: 3824
  has: tokenSpender.claimTokens(marginToken, _leftOrder.makerAddress, address(this), margins[0].mul(_fillable));
  says: create takes the makers' margin through the token spender
  for:
  - notes
- id: core-call
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  line: 3693
  has: Core(registry.getCore()).create(_derivative, fillable, [_leftOrder.makerAddress, _rightOrder.makerAddress]);
  says: create then has the registry's core open the positions for both makers
  for:
  - what
- id: core-direct
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 2843
  - 2846
  has: vars.tokenSpender.claimTokens(vars.marginToken, msg.sender, address(this), margins[0].add(margins[1]).mul(_quantity));
  says: the bundled Core's create takes both margins from its own caller
  for:
  - notes
- id: ecdsa
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  line: 3452
  has: return ecrecover(_hash, v, r, s);
  says: the order signature is recovered with ecrecover directly, no signature library
  for:
  - action
  - what
- id: compare
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 3415
  - 3421
  has: return _address == recovered;
  says: verifySignature requires a 65-byte signature whose recovered address equals the given address
  for:
  - action
  - evidence-1
  - what
- id: validate
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 3548
  - 3558
  has: bool result = verifySignature(orderHash, _order.signature, _order.makerAddress);
  says: an order not yet verified passes only if its signature recovers to its maker; otherwise the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: create-sigs
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 3666
  - 3672
  has: validateSignature(orderHashes[1], _rightOrder);
  says: create checks the signatures of both orders, whoever sends it
  for:
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  lines:
  - 3501
  - 3502
  has: require(msg.sender == _order.makerAddress, ERROR_MATCH_CANCELLATION_NOT_ALLOWED);
  says: a maker cancels its own order by a direct call, without a signature
  for:
  - justification
- id: no-1271
  bytecode: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: project
  source: '0x09a439c50465e447cb1a662da536f23a7e39374e'
  file: SwaprateMatch.sol
  line: 3631
  has: /// @title Opium.Matching.SwaprateMatch
  says: the verified source names this contract Opium's SwaprateMatch
  for:
  - project
  - what
- id: other-registry
  call: '0x2124e2f1460422c247f195cabe6909304c4e6230'
  fn: getRegistry()(address)
  is: '0x0800c19ecec5712040a77e19f27d1c44c47ee174'
  says: the other Opium matcher uses registry 0x0800
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-09a439c5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Opium SwaprateMatch 0x09a4: create opens a swap only after both orders pass validateSignature, which
    recovers each 65-byte signature with a plain ecrecover and requires it to equal the order''s maker. It has no
    ERC-1271 selector. A direct call does not do the same act (cancel only cancels; the core''s own create takes
    both margins from its caller), so this is entry-by-own-signature-only (PQ-21), INFORMATIONAL, rather than signed-shortcut-lost.
    Live at block 26,438,999: the token spender 0x8bd7 whitelists exactly this matcher and its core 0xd60f (registry
    0x7f5f), with no whitelist proposal pending. The reentrancy counter in slot 2 is still 1, so no create or fee
    withdrawal has ever completed here. whose is null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms maker ECDSA signatures with no equivalent direct entry or ERC-1271; pinned whitelist and counter reads establish an enabled, unused matcher, with no duplicate."
  claims: "feb86f1c4b3404965c86ef3c6cefb47343e9b1d0252bbba7f7c9a25b91df51b8"
related: []
---

## What happens

This Opium matcher opens a swap only if both makers signed their orders with ECDSA. A maker whose account takes real code can no longer place orders here; an EIP-7702 delegation still works. Opium's token spender whitelists it, but no swap has been opened here yet.

## Evidence

- [create](https://etherscan.io/address/0x09a439c50465e447cb1a662da536f23a7e39374e#code) requires each order's ECDSA signer to equal its maker; there is no ERC-1271 path.
- The [token spender](https://etherscan.io/address/0x8bd75f96efa089aecf6ac4cd0b671e2428f4b2af#readContract) whitelists this matcher and its registry's core.

## Reviewer notes

### Mechanism

create (lines 3647-3694) runs under nonReentrant and checks both orders with validateSignature (3548-3558): an order not yet verified must carry a 65-byte signature that verifySignature (3415-3421) recovers with a plain ecrecover (3452) and compares with the order's makerAddress; otherwise create reverts, and verified[] is set only after a valid signature. Under EIP-8151 a maker whose account has real code recovers to zero, so its orders fail; neither ERC-1271 selector is in the code. Fees (3591) and margin (3824, 3833) move from the makers through the registry's TokenSpender, whose claimTokens is onlyWhitelisted (2384-2396); then the registry's core opens the positions for both makers (3693). At block 26,438,999 the matcher's registry is 0x7f5f…, its token spender 0x8bd7…, its core 0xd60f…; the spender's whitelist is exactly 0xd60f… and this matcher, no whitelist proposal is pending, and a caller off the list is refused. The reentrancy counter in slot 2 is still 1, so no create or fee withdrawal has completed here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the same act: create checks both orders' signatures whoever sends it (lines 3666-3672); cancel is direct but does not place an order.
- Ruled out: the core's own create, in the Core source bundled with this matcher (lines 2843-2846): it takes both margins from its caller, which is not a match of two makers' orders.
- Ruled out: an ERC-1271 path: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the ecrecover is a Solidity 0.5.16 call that forwards all gas.
- Ruled out: a rechecked signature: each order's signature is checked in the same call that fills it, and later fills skip it.
- Ruled out: the path closed: the spender whitelists this matcher and its core at the block, with no proposal pending.
- Ruled out: this card covering 0x2124…: that Opium matcher uses registry 0x0800… and is not on the spender's whitelist; it has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
