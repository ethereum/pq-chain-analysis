---
id: nexuswealthpresale-eca1795f-rotate-signer-before-migrating
format: 2
title: Presale's price signer stops counting if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a future signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  name: NexusWealthPresale
  code: verified
  code_url: https://etherscan.io/address/0xeca1795fafc23e7077da9f6654573844bb8dc43e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2d96401e982190b4cd524d05a2712643928b51b4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Choose a backend signer that will not take real code, or replace it with setBackendSigner before its account
  moves to real code.
evidence_level: source
checks:
- id: entry
  source: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  file: NexusWealthPresale.sol
  lines:
  - 1286
  - 1290
  has: function buyTokenWithEthPrice(
  says: ETH purchases take a price, a timestamp and a backend signature
  for:
  - what
- id: gate
  source: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  file: NexusWealthPresale.sol
  lines:
  - 1318
  - 1320
  has: verifyBackendSignature(_ethUsdPrice, _backendTimestamp, _backendSignature)
  says: the ETH purchase can require the backend signature check
  for:
  - what
- id: ecdsa
  source: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  file: NexusWealthPresale.sol
  line: 770
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover, with no ERC-1271 alternative
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  file: NexusWealthPresale.sol
  line: 723
  has: if (recoveredSigner != backendSigner) {
  says: the recovered address must equal the stored backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  file: NexusWealthPresale.sol
  lines:
  - 676
  - 678
  has: function setBackendSigner(address _backendSigner) external onlyOwner {
  says: the owner sets or replaces the backend signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sale
  call: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  fn: saleStatus()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
- id: owner
  call: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  fn: owner()(address)
  is: '0x2d96401e982190b4cd524d05a2712643928b51b4'
  says: the owner that can set the signer
  for:
  - evidence-2
- id: ownercode
  code: '0x2d96401e982190b4cd524d05a2712643928b51b4'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x2d96401e982190b4cd524d05a2712643928b51b4'
  is: 360
  says: the owner has sent 360 transactions
  for:
  - evidence-2
- id: setcall
  call: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  data: '0x36f956700000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2d96401e982190b4cd524d05a2712643928b51b4'
  is: 0x
  says: setBackendSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: setother
  call: '0xeca1795fafc23e7077da9f6654573844bb8dc43e'
  data: '0x36f956700000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: the same call from another address reverts as unauthorized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-eca1795f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 / key-state: at the block no backend signer is set (zero address) and signature verification
    is switched off; the card must state this dormancy and that the owner could set a signer and enable it, instead
    of speaking of ''the key'' as held.'
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: NexusWealthPresale ETH-purchase price signatures are checked with plain ecrecover
    against a backend signer the live owner sets with setBackendSigner. LOW -> INFORMATIONAL. The refuter asked
    for the signer''s current state on the card; per the lead''s confidentiality ruling the card leaves it out,
    and the rest holds.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "482e23d6c293f8e2703f91aaa37304130924480283e2d84f29ade8598a2ab30d"
related: []
---

## What happens

The presale can require ETH buyers to bring a price signed by one backend key that the owner stores and can replace. At this block the sale is open. An account with real code that holds the key stops counting, while an EIP-7702 delegation keeps working.

## Evidence

- [verifyBackendSignature](https://etherscan.io/address/0xeca1795fafc23e7077da9f6654573844bb8dc43e#code) recovers the signer with ecrecover and compares it with the stored backendSigner.
- [setBackendSigner](https://etherscan.io/address/0xeca1795fafc23e7077da9f6654573844bb8dc43e#code) lets the owner, an account in use, set or replace the key at this block.

## Reviewer notes

### Mechanism

buyTokenWithEthPrice (lines 1286-1377) runs under saleEnabled and nonReentrant and can require verifyBackendSignature (lines 698-742), which recovers the signer with ecrecover over an EIP-191 hash of price, timestamp, contract and chain id (lines 706-720, 770) and compares it with the stored backendSigner (line 723), then marks the signature used. The key is set by the owner with setBackendSigner (lines 676-680, onlyOwner). At block 26,438,999 saleStatus is true; the owner is an account with an EIP-7702 delegation and nonce 360, and a call of setBackendSigner from it succeeds while the same call from another address reverts with OwnableUnauthorizedAccount. buyToken (ERC-20 payments) checks no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recoverSigner and verifyBackendSignature have none (lines 698-771).
- Ruled out: path closed for good: the owner is live (nonce 360) and its call of setBackendSigner succeeds at the block, so it can install a key.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all remaining gas (line 770).
- Ruled out: a signature another party holds and the contract checks later: the price signature is checked in the same purchase call and marked used (lines 727-739).
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
