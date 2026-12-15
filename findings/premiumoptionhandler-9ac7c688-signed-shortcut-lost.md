---
id: premiumoptionhandler-9ac7c688-signed-shortcut-lost
format: 2
title: Signed option orders stop for counterparties whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A counterparty loses the signed order only by moving its account to real code; the two-step order
  stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ac7c688a7f091e241055dda7221f1bfb10b4399'
  name: PremiumOptionHandler
  code: verified
  code_url: https://etherscan.io/address/0x039624563e6f3ea10fb307b65595edc8b3905cb3#code
  proxy_of: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use createOrder and let the counterparty call executeOrder for counterparties whose accounts take real code.
evidence_level: source
checks:
- id: guard
  source: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  file: contracts/PremiumOptionHandler.sol
  lines:
  - 239
  - 252
  has: external onlyOptionHandler nonReentrant returns(uint256)
  says: createAndExecuteOrderWithSignature is open only to the option handler role or governor, and checks the deadline
  for:
  - what
- id: recover
  source: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  file: contracts/PremiumOptionHandler.sol
  line: 363
  has: address signer = ECDSA.recover(digest, _v, _r, _s);
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  file: contracts/PremiumOptionHandler.sol
  lines:
  - 365
  - 367
  has: if (signer != _counterparty) {
  says: the call reverts unless the recovered address is the counterparty
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: create
  source: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  file: contracts/PremiumOptionHandler.sol
  lines:
  - 93
  - 100
  has: external onlyOptionHandler returns (uint256)
  says: createOrder lets the option handler store an order for a named counterparty without a signature
  for:
  - action
  - justification
  - what
- id: execute
  source: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  file: contracts/PremiumOptionHandler.sol
  lines:
  - 156
  - 162
  has: if (msg.sender != order.counterparty) {
  says: executeOrder runs a stored order when the counterparty calls it, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: counter
  call: '0x9ac7c688a7f091e241055dda7221f1bfb10b4399'
  fn: orderIdCounter()(uint256)
  is: '0'
  says: no order has been created or executed through this proxy at the block
  for:
  - what
- id: authority
  call: '0x9ac7c688a7f091e241055dda7221f1bfb10b4399'
  fn: authority()(address)
  is: '0x1e7fe17d624424b29ab56f51c529f02e9cb0f2a0'
  says: the proxy is initialized with this authority
  for:
  - notes
- id: gov
  call: '0x1e7fe17d624424b29ab56f51c529f02e9cb0f2a0'
  fn: governor()(address)
  is: '0x88a8a923451276de0d6ab32199e6691d9acf1886'
  says: the authority's governor
  for:
  - notes
- id: gov-handler
  call: '0x1e7fe17d624424b29ab56f51c529f02e9cb0f2a0'
  fn: optionHandler(address)(bool)
  args:
  - '0x88a8a923451276de0d6ab32199e6691d9acf1886'
  is: 'true'
  says: the governor holds the option handler role, so createOrder can be called
  for:
  - action
- id: gov-code
  code: '0x88a8a923451276de0d6ab32199e6691d9acf1886'
  is: contract
  says: the governor is a contract
  for:
  - notes
- id: no-paused
  selector: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  fn: paused()
  absent: true
  says: the implementation has no paused() selector
  for:
  - notes
- id: no-pause
  selector: '0x039624563e6f3ea10fb307b65595edc8b3905cb3'
  fn: pause()
  absent: true
  says: the implementation has no pause() selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ac7c688, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: premium option handler proxy. createAndExecuteOrderWithSignature accepts a counterparty''s
    ECDSA-signed order (no ERC-1271); the same order still works in two steps (createOrder by the handler role,
    then executeOrder by the counterparty), so PQ-19 INFORMATIONAL. The governor, a 3-of-n Safe, holds the handler
    role; no order made yet, holds no ETH or WETH. Refuter agrees; no corrections.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "d4aba255ed3b11dfffb21db94bcc10fbd4fb3f401a686f97d57f851a16fb8363"
related: []
---

## What happens

The order handler can write or buy back an option in one call with the counterparty's ECDSA-signed order. A counterparty whose account takes real code loses that path; an EIP-7702 delegation keeps working. It can still get a stored order and execute it itself. No order has been made through it yet.

## Evidence

- [createAndExecuteOrderWithSignature](https://etherscan.io/address/0x039624563e6f3ea10fb307b65595edc8b3905cb3#code) requires the recovered signer to be the counterparty; executeOrder needs only the counterparty's own call.

## Reviewer notes

### Mechanism

createAndExecuteOrderWithSignature (PremiumOptionHandler.sol, lines 239-326) is guarded by onlyOptionHandler (the authority's optionHandler role or its governor) and nonReentrant, then checks the deadline, a non-zero amount and price, and calls _verifySignature (lines 331-370): an EIP-712 digest over the order and the counterparty's nonce, ECDSA.recover (OpenZeppelin, which calls ecrecover), and a revert unless the result equals _counterparty. It then writes the option (pulling the premium in the collateral asset from the counterparty) or buys it back. The direct path: createOrder (lines 93-150, onlyOptionHandler) stores the same order for a named counterparty for up to 1,800 seconds, and executeOrder (lines 156-179) runs it when msg.sender is that counterparty, with no signature. The code has no pause and no ERC-1271 branch. At the block the proxy is initialized: authority 0x1e7fe17d624424b29ab56f51c529f02e9cb0f2a0, whose governor 0x88a8a923451276de0d6ab32199e6691d9acf1886 has code and holds the optionHandler role; orderIdCounter is 0, so neither path has been used here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for counterparties with code: _verifySignature has none (lines 331-370).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA, which calls ecrecover as a Solidity builtin forwarding all gas.
- Ruled out: a signature relied on later by another party: the signature is checked in the same call that writes or buys back the option.
- Ruled out: a pause: the implementation has no pause() or paused() selector.
- Ruled out: an unused implementation: this is the proxy users call, initialized with its own authority, protocol and liquidity pool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
