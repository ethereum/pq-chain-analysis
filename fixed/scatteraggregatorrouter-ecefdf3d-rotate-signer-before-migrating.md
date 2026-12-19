---
id: scatteraggregatorrouter-ecefdf3d-rotate-signer-before-migrating
format: 2
title: NFT router's fee signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee signer moves its account to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  name: ScatterAggregatorRouter
  code: verified
  code_url: https://etherscan.io/address/0xecefdf3d3cb0926e7d992208de6656ee2990b3b7#code
  copies: 2
  family: 1b5dc457b7326939e13792c340f18bef
  upgradeable: 'no'
  admin: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the fee authorizer with setFeeAuthorizer before the server key's account moves to real code.
evidence_level: source
checks:
- id: affzero
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: src/ScatterAggregatorRouter.sol
  lines:
  - 611
  - 614
  has: if (affiliate == address(0)) {
  says: with no affiliate the fee authorization returns without a signature
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: src/ScatterAggregatorRouter.sol
  line: 621
  has: if (ECDSA.recover(digest, signature) != feeAuthorizer) revert InvalidFeeAuthorization();
  says: the recovered address must equal the stored feeAuthorizer
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: src/ScatterAggregatorRouter.sol
  lines:
  - 176
  - 178
  has: _validateFeeAuthorization(
  says: buyExternalListing calls the fee authorization check
  for:
  - what
- id: server
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: src/ScatterAggregatorRouter.sol
  line: 93
  has: Server-held signer for affiliate fee authorizations. The owner may rotate it.
  says: the source calls the fee authorizer a server-held signer the owner may rotate
  for:
  - action
- id: setter
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: src/ScatterAggregatorRouter.sol
  lines:
  - 580
  - 584
  has: feeAuthorizer = newFeeAuthorizer;
  says: setFeeAuthorizer stores a new fee authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: src/ScatterAggregatorRouter.sol
  line: 580
  has: function setFeeAuthorizer(address newFeeAuthorizer) external onlyOwner {
  says: setFeeAuthorizer carries onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checkowner
  source: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 64
  has: if (owner() != _msgSender()) {
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
- id: sel
  selector: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  fn: setFeeAuthorizer(address)
  says: the runtime code has setFeeAuthorizer
  for:
  - notes
- id: owner
  call: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  fn: owner()(address)
  is: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
  says: owner() returns 0x62c9de2cc5086c6d52954bd16590ad0145443de9
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
  is: 149
  says: the owner account has sent 149 transactions
  for:
  - action
  - justification
  - what
- id: fa
  call: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  fn: feeAuthorizer()(address)
  is: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  says: feeAuthorizer() returns 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383
  for:
  - what
- id: facode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the fee authorizer account has no code at the block
  for:
  - what
- id: paused
  call: '0xecefdf3d3cb0926e7d992208de6656ee2990b3b7'
  fn: paused()(bool)
  is: 'false'
  says: paused() returns false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ecefdf3d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Scatter aggregator router affiliate purchases need the stored feeAuthorizer''s
    signature; the owner can setFeeAuthorizer; other purchases need none. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "e0ddfb8c0276a63d1cbed55ec9b51a244d30a7fe1369f4b874771375b31c0aba"
related: []
---

## What happens

This router buys Seaport listings; a purchase naming an affiliate needs an ECDSA signature from one stored fee authorizer. If that key's account takes real code, affiliate purchases fail; other purchases and EIP-7702 delegations keep working. It is not paused; its owner can replace the key.

## Evidence

- [_validateFeeAuthorization](https://etherscan.io/address/0xecefdf3d3cb0926e7d992208de6656ee2990b3b7#code) skips the signature when no affiliate is named, else requires ECDSA.recover to return feeAuthorizer.
- [setFeeAuthorizer](https://etherscan.io/address/0xecefdf3d3cb0926e7d992208de6656ee2990b3b7#code) lets the owner store a new fee authorizer.

## Reviewer notes

### Mechanism

buyExternalListing, buyExternalListingERC20, sweepMixed and sweepERC20 (all nonReentrant and whenNotPaused) call _validateFeeAuthorization (ScatterAggregatorRouter.sol 605-622). With affiliate zero it returns at once, and requires an empty signature (611-614). Otherwise it requires block.timestamp <= deadline <= now + 7 days (615-616), builds an EIP-712 digest over buyer (msg.sender), affiliate, ordersHash and deadline, and requires ECDSA.recover(digest, signature) == feeAuthorizer (621). OpenZeppelin ECDSA uses the ecrecover builtin (ECDSA.sol 148), which forwards all gas. feeAuthorizer at the block is 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383, an account with no code and nonce 1; the source comment (93) calls it a server-held signer the owner may rotate. setFeeAuthorizer (580-584, onlyOwner, nonzero) stores a new one. owner() is 0x62c9de2cc5086c6d52954bd16590ad0145443de9, an account with no code and nonce 149; pendingOwner is zero. paused() is false. If the fee authorizer's account takes real code under EIP-8151, recovery fails for it and every affiliate purchase reverts until the owner sets a new key; non-affiliate purchases need no signature. The contract is not a proxy; the tool read no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a fee authorizer with code: _validateFeeAuthorization only calls ECDSA.recover (621).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin (ECDSA.sol 148), which forwards all gas.
- Ruled out: a signature another party already holds and acted on: the authorization is checked once, in the purchase that carries it, so it is not a rechecked signature.
- Ruled out: a paused or closed path: paused() is false at the block and the owner is an account that has sent 149 transactions.
- Ruled out: the dossier records no replay, recovery or activity for this address, so none is cited; whose money passes through it is not established (value 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
