---
id: govpoe-bf7ee8d4-signed-shortcut-lost
format: 2
title: Vote delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses delegateBySig only; it can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9'
  name: GovPOE
  code: verified
  code_url: https://etherscan.io/address/0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x37a6156e4a6e8b60b2415af040546cf5e91699bd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call delegate from the holder's own account instead of signing a delegation once that account takes real
  code.
evidence_level: source
checks:
- id: sig
  source: '0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9'
  file: POE/GovPOE.sol
  lines:
  - 65
  - 69
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ecrecover, requires it non-zero, and delegates the signatory's
    votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9'
  file: POE/GovPOE.sol
  lines:
  - 48
  - 50
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted or all were burned at the block
  for:
  - what
- id: minter
  source: '0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9'
  file: POE/PoExtended.sol
  lines:
  - 45
  - 47
  has: function addMinter(address _minter) external onlyOwner{
  says: the owner can approve minters
  for:
  - what
- id: mint
  source: '0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9'
  file: POE/PoExtended.sol
  lines:
  - 65
  - 67
  has: function mint(address account) external onlyMinter returns (bool) {
  says: an approved minter can mint a token to an account
  for:
  - what
- id: owner
  call: '0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9'
  fn: owner()(address)
  args: []
  is: '0x37a6156e4a6e8b60b2415af040546cf5e91699bd'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0x37a6156e4a6e8b60b2415af040546cf5e91699bd'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x37a6156e4a6e8b60b2415af040546cf5e91699bd'
  min: 4259
  says: the owner has sent 4,259 transactions and is a live key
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
- who: r-bf7ee8d4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "2b8a99f421ed92a095c718ab06ac8a11e04d86f2bdddb0260b55fd331d3e21a9"
related: []
---

## What happens

This vote token lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working. No token exists at this block; the owner can approve minters who mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xbf7ee8d41fa851fa94d4e908209ad1a97e13edd9#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (GovPOE.sol, lines 61-70) builds an EIP-712 digest, recovers the signatory with ecrecover, requires a non-zero signatory, a matching nonce and an unexpired deadline, then calls _delegate(signatory, delegatee). delegate (lines 48-50) calls _delegate(msg.sender, delegatee) with no signature, so the act stays open by a direct call. There is no pause, role or other guard on either path. Under EIP-8151 ecrecover returns zero for a signer with real code and the require on line 66 reverts. At the block totalSupply() is 0, so no holder has votes to delegate; the owner (an account without code with 4,259 transactions) can add minters (PoExtended.sol lines 45-48) and minters can mint (lines 65-68), so the path can carry votes again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: delegateBySig has none (GovPOE.sol lines 61-70).
- Ruled out: a gas amount fixed in the code: ecrecover is called as a plain Solidity builtin, forwarding all gas.
- Ruled out: a closed path: totalSupply is 0 at the block, but the owner is a live account that can approve minters, who can mint.
- Ruled out: a proxy or unused implementation: the tool read no proxy slots and the code has no DELEGATECALL; this address is the token itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
