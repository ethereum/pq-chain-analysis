---
id: chibitek-f8a36bcb-rotate-signer-before-migrating
format: 2
title: Chibitek presale passes stop working if the owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale passes fail once the owner's account takes real code; the owner can hand ownership to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  name: Chibitek
  code: verified
  code_url: https://etherscan.io/address/0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd81cb2272ab1f0093e50b98b4e612234f9e04374'
value:
  usd: 812
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Transfer ownership to a new key before moving the owner account to real code, if the presale may reopen.
evidence_level: source
checks:
- id: sig
  source: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  file: contracts/Chibitek.sol
  lines:
  - 60
  - 63
  has: require(signer_address == owner(), "Not in whitelist.");
  says: the recovered pass signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  file: contracts/Chibitek.sol
  lines:
  - 71
  - 75
  has: onlyWhitelisted(to, signature)
  says: mintPresale requires the owner's pass
  for:
  - what
- id: rotate
  source: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 61
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and so the pass key, to a new address
  for:
  - action
  - justification
- id: owner
  call: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  fn: owner()(address)
  is: '0xd81cb2272ab1f0093e50b98b4e612234f9e04374'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0xd81cb2272ab1f0093e50b98b4e612234f9e04374'
  is: empty
  says: the owner has no code yet
  for:
  - notes
- id: closed
  call: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  fn: isPresale()(bool)
  is: 'false'
  says: the presale is closed at the block
  for:
  - what
- id: launched
  call: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  fn: isLaunched()(bool)
  is: 'true'
  says: the public sale is open at the block
  for:
  - what
- id: reopen
  source: '0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146'
  file: contracts/Chibitek.sol
  lines:
  - 123
  - 138
  has: function stop() external onlyOwner {
  says: the owner can stop the sale and set the presale again
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f8a36bcb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chibitek (verified): the presale pass is an ECDSA signature that must recover owner(); no ERC-1271.
    The owner, a key account, can move the role with transferOwnership before migrating; the presale is closed at
    the block but the owner can reopen it. Impact liveness: withdraw pays with a 2,300-gas transfer, but ownership
    moves by direct call. Re-rated from LOW to INFORMATIONAL PQ-17; the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: mintPresale's owner-signed pass (lines 60-63), the presale closed but reopenable by the owner, and ownership transferable. INFORMATIONAL PQ-17 with liveness impact follows the migration-notice rules, since transferOwnership gives the owner an exit that needs no signature."
  claims: "98816373f86d0bf00c1c66114db2469a7a126277fbdca56464eeac2cf98694be"
related: []
---

## What happens

Chibitek's presale mint accepts a buyer only with a pass signed by the contract owner, recovered with ECDSA. The presale is closed and the public sale open, but the owner can reopen the presale. If the owner's account takes real code, its passes stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [onlyWhitelisted](https://etherscan.io/address/0xf8a36bcb5ba1a3ca63207cbc9f998dbec6e0e146#code) recovers the pass signer and requires it to be the owner.

## Reviewer notes

### Mechanism

mintPresale (lines 71-90) runs the onlyWhitelisted modifier (lines 56-65): it hashes (contract, buyer), recovers the signer with OpenZeppelin ECDSA and requires owner(). The signer is the Ownable owner, which transferOwnership (Ownable line 61) replaces. At the block isPresale is false and isLaunched true; stop() (lines 135-138) clears both and setPresale() (lines 123-127) reopens the presale. The owner is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the modifier has no contract-signer path (lines 56-65).
- Ruled out: Fixed gas: the recovery goes through the ecrecover builtin with all gas.
- Ruled out: withdraw() pays the owner with a 2,300-gas transfer (line 44), but the owner can still call transferOwnership directly, so the ETH is not locked by the signature path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
