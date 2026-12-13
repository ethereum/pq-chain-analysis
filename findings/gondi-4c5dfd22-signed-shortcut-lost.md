---
id: gondi-4c5dfd22-signed-shortcut-lost
format: 2
title: Gondi offerers whose accounts take real code need ERC-1271 to keep signed orders
status: confirmed
severity: INFORMATIONAL
justification: Works until an offerer moves to real code without ERC-1271; it can still list orders by calling validate
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  name: Gondi
  project: gondi
  code: verified
  code_url: https://etherscan.io/address/0x4c5dfd2260d1b033494b70b92be417ea60000000#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell offerers to give new account code ERC-1271 isValidSignature, or to list orders with validate from the
  account, before moving.
evidence_level: source
checks:
- id: team
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/Gondi.sol
  line: 9
  has: '@notice Gondi trade contract. This contract is a fork of the Seaport contract.'
  says: the verified source names the contract Gondi's trade contract, a fork of Seaport
  for:
  - project
  - what
- id: name
  call: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  fn: name()(string)
  is: GONDI
  says: the contract names itself GONDI on chain
  for:
  - project
  - what
- id: code
  code: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  is: contract
  bytes: 24113
  says: the address holds 24113 bytes of contract code
  for:
  - what
- id: ecr
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/SignatureVerification.sol
  lines:
  - 146
  - 155
  has: Ecrecover_precompile, // Call ecrecover precompile.
  says: the order signature goes to the ecrecover precompile with all remaining gas
  for:
  - notes
- id: ecdsa
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/SignatureVerification.sol
  line: 177
  has: success := and(eq(signer, recoveredSigner), gt(signer, 0))
  says: an ECDSA signature counts only if the recovered address is the offerer and not zero
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: fallback
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/SignatureVerification.sol
  line: 181
  has: if iszero(success) {
  says: when ECDSA does not match, the code tries ERC-1271
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/SignatureVerification.sol
  lines:
  - 211
  - 233
  has: mstore(selectorPtr, EIP1271_isValidSignature_selector)
  says: the offerer is called with isValidSignature and the full signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/Verifiers.sol
  lines:
  - 98
  - 104
  has: offererIsCaller := eq(offerer, caller())
  says: no signature is checked when the offerer itself is the caller
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: validate
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/OrderValidator.sol
  lines:
  - 856
  - 860
  has: orderStatus.isValidated = true;
  says: validate checks the offerer's signature, or its call, and marks the order validated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fill-basic
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/OrderValidator.sol
  lines:
  - 116
  - 117
  has: if (!orderStatus.isValidated) {
  says: a basic fill checks the signature only for an order not yet validated
  for:
  - evidence-2
  - what
- id: fill
  source: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  file: src/lib/OrderValidator.sol
  lines:
  - 269
  - 271
  has: if (!orderStatus.isValidated) {
  says: the other fills check the signature only for an order not yet validated
  for:
  - evidence-2
  - what
- id: validate-fn
  selector: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  fn: validate(((address,address,(uint8,address,uint256,uint256,uint256)[],(uint8,address,uint256,uint256,uint256,address)[],uint8,uint256,uint256,bytes32,uint256,bytes32,uint256),bytes)[])
  says: the contract exposes validate
  for:
  - action
  - evidence-2
  - what
- id: no-owner
  call: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner() function
  for:
  - what
- id: no-pause
  selector: '0x4c5dfd2260d1b033494b70b92be417ea60000000'
  fn: pause()
  absent: true
  says: the contract has no pause() function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4c5dfd22, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gondi trade contract, a Seaport fork: an order signature is tried with ECDSA first and with ERC-1271
    only after that fails (SignatureVerification 177, 181-233). An offerer whose new account code does not answer
    ERC-1271 loses signed orders, but can still list by calling validate itself (Verifiers 98-104). No owner, pause
    or upgrade, so the path is live. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: The brief's verified source and pinned-block checks establish the live signed-order path, ERC-1271 fallback and direct validate alternative; no duplicate is filed."
  claims: "bd94549b5cd773b78ac4481d6a0ead0cfa5d92c0614b4b84f10288de13a72788"
related: []
---

## What happens

Gondi's trade contract fills orders an offerer signs: it tries ECDSA, then asks the offerer through ERC-1271. An offerer whose account takes real code that does not answer ERC-1271 loses signed orders; validate, called from its account, still lists them. The path is live: no owner or pause.

## Evidence

- [_assertValidSignature](https://etherscan.io/address/0x4c5dfd2260d1b033494b70b92be417ea60000000#code) tries ECDSA for the offerer, then asks the offerer through ERC-1271.
- [validate](https://etherscan.io/address/0x4c5dfd2260d1b033494b70b92be417ea60000000#code) marks an order valid without a signature when the offerer itself calls it; fills then skip the check.

## Reviewer notes

### Mechanism

The basic fill path (_validateBasicOrder) and the other fills (_validateOrder) check an order not yet validated with Verifiers._verifySignature (OrderValidator lines 116-117 and 269-271); validate does the same (lines 856-860). _verifySignature returns at once when the offerer is the caller (lines 98-104). Otherwise it derives the EIP-712 digest and calls SignatureVerification._assertValidSignature. For a 64- or 65-byte signature that calls the ecrecover precompile with all remaining gas (lines 146-155) and succeeds when the recovered address equals the offerer and is not zero (line 177). If not, it calls isValidSignature (ERC-1271) on the offerer with the full signature and the original digest (lines 181-233) and accepts the magic value. Under EIP-8151 ecrecover returns nothing for an offerer whose account has real code, so the order counts only if that code answers ERC-1271; an EIP-7702 delegation still recovers. validate called by the offerer marks the order validated with no signature, and fills then skip the signature check. The contract has no owner (owner() reverts) and no pause function; the guards on the path are per order (status, counter, time window).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the precompile and isValidSignature both get all remaining gas, so nothing fails with nobody migrating.
- Ruled out: a second ECDSA-only path: every signature check goes through _assertValidSignature, which falls back to ERC-1271.
- Ruled out: a proxy, upgrade or owner: no EIP-1967 slots, owner() reverts and there is no pause() function.
- Ruled out: contract orders need no signature from the offerer and are not affected.
- Ruled out: a scan, replay or copy lead: the dossier has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
