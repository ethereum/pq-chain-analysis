---
id: doodletoadz-c5b21b6f-rotate-signer-before-migrating
format: 2
title: DoodleToadz presale key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the signing key's account takes real code; the owner can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  name: DoodleToadz
  code: verified
  code_url: https://etherscan.io/address/0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44e61f0a1671b6b8e370c98e190e6eeb004a3202'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the whitelist key with setWhiteListSigningAddress before its account takes real code, if presale
  will run again.
evidence_level: source
checks:
- id: presale
  source: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  file: contracts/DoodleToadz.sol
  line: 86
  has: if(state == Status.PRESALE) {
  says: the signature is checked only in presale
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  file: contracts/DoodleToadz.sol
  line: 90
  has: whiteListSigningAddress ==
  says: the stored key is compared with the recovered address
  for:
  - evidence-1
  - what
- id: sig
  source: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  file: contracts/DoodleToadz.sol
  line: 96
  has: ).recover(_signature),
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile and has no contract-signature path
  for:
  - justification
  - what
- id: setter
  source: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  file: contracts/DoodleToadz.sol
  lines:
  - 124
  - 126
  has: function setWhiteListSigningAddress(address _signingAddress) external onlyOwner {
  says: the owner replaces the whitelist key
  for:
  - action
  - evidence-2
  - justification
- id: setstate
  source: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  file: contracts/DoodleToadz.sol
  lines:
  - 129
  - 131
  has: function setSaleState(uint newState) external onlyOwner {
  says: the owner can set any sale state, presale included
  for:
  - what
- id: signer
  call: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  fn: whiteListSigningAddress()(address)
  is: '0x369cEc2431b1dA17b6A16625513F304423CC33cA'
  says: the stored whitelist key at the block
  for:
  - what
- id: state
  call: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  fn: state()(uint8)
  is: '2'
  says: the sale state is SALE (2), not presale
  for:
  - what
- id: owner
  call: '0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc'
  fn: owner()(address)
  is: '0x44e61F0A1671b6B8e370c98e190E6eeB004A3202'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x44e61f0a1671b6b8e370c98e190e6eeb004a3202'
  is: empty
  says: the owner is an account with no code, so it can call the setters
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c5b21b6f, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DoodleToadz presale key must be replaced before its account takes real code. Presale mints need a
    signature from a stored whitelist key over the buyer''s address. The sale is open to all now, so no signature
    is needed today; the owner can reopen presale. If the key''s account takes real code, its signatures stop counting;
    an EIP-7702 delegation still works. Replace the whitelist key with setWhiteListSigningAddress before its account
    takes real code, if presale INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Presale mints need a signature from a stored whitelist key over the buyer's address. The sale is open to all now, so no signature is needed today; the owner can reopen presale. If the key's account takes real code, its signatures stop counting; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc#code) compares the stored key with the address recovered from the signature, in presale only.
- [setWhiteListSigningAddress](https://etherscan.io/address/0xc5b21b6f6f64a634d0dcd2f88a62dca2c6cad2bc#code) lets the owner replace the key; the owner is an account without code.

## Reviewer notes

### Mechanism

mint (DoodleToadz.sol lines 77-114) requires, only when state is PRESALE (line 86), that whiteListSigningAddress equals the address recovered by OpenZeppelin ECDSA.recover from the signature over the sender's address (lines 89-98). ECDSA.tryRecover calls ecrecover (ECDSA.sol line 173); there is no ERC-1271 path. The key sits in storage slot 7 and the owner replaces it with setWhiteListSigningAddress (lines 124-126). setSaleState (lines 129-131) accepts any status, so the owner can return the sale to PRESALE. At the block the sale is in SALE (2) and the key is 0x369c...33ca, an account with no code and no sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: mint has none (lines 86-99).
- Ruled out: the key already has code: it has none at the block (code is empty).
- Ruled out: the path is closed for good: setSaleState lets the live owner (no code) return to presale, so it can reopen.
- Ruled out: a direct path without a signature: SALE mints need none, and airdropTo (line 60) lets the owner mint with no signature; a presale buyer loses only the discounted whitelisted mint.
- Ruled out: the contract holds ETH or tokens: it holds none at the block; withdrawAll sends to a fixed address.
- Ruled out: a fault that fails by itself under the change: the only recovery is in mint's presale branch and no gas amount is fixed.
- Ruled out: recoveries seen in the dossier: 46 recoveries between blocks 14,205,025 and 14,208,116, all returning the key; nothing recovered in the latest two calls (sale open).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
