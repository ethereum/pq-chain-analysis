---
id: wolfversewolfette-993c084d-rotate-signer-before-migrating
format: 2
title: Wolfversewolfette whitelist mint stops if its owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist signer is the owner key; it can be handed over, and the whitelist sale is off now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  name: Wolfversewolfette
  code: verified
  code_url: https://etherscan.io/address/0x993c084df737e85462065932da6a9968cd0c4d5a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe01857c3e353699ad052f48189611a14ef7d7ed9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Hand ownership to a key that stays plain with transferOwnership before moving the owner account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  file: Wolfversewolfette.sol
  line: 1045
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  file: Wolfversewolfette.sol
  line: 1005
  has: require(verify(owner(),msg.sender,signature) == true, "User is not whitelisted");
  says: a whitelist mint needs a signature that recovers to owner()
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  file: Wolfversewolfette.sol
  line: 295
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: the owner can hand ownership, and so the signer, to a new address
  for:
  - action
  - justification
- id: private-toggle
  source: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  file: Wolfversewolfette.sol
  line: 1079
  has: function setPrivateSaleStatus() external onlyOwner
  says: the owner switches the whitelist sale on and off
  for:
  - notes
- id: public-path
  source: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  file: Wolfversewolfette.sol
  line: 1011
  has: require(publicSaleIsActive == true, "Public Sale is not Started");
  says: outside the whitelist sale a mint needs no signature, only an active public sale
  for:
  - what
- id: pay-owner
  source: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  file: Wolfversewolfette.sol
  line: 1019
  has: '(bool success,) = owner().call{value: msg.value}("");'
  says: mint payments are sent on to the owner
  for:
  - notes
- id: owner
  call: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  fn: owner()(address)
  is: '0xe01857c3e353699ad052f48189611a14ef7d7ed9'
  says: the owner, whose key signs whitelist entries, is this address
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xe01857c3e353699ad052f48189611a14ef7d7ed9'
  min: 1
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
- id: private-off
  call: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  fn: privateSaleIsActive()(bool)
  is: false
  says: the whitelist sale is off at the block
  for:
  - justification
  - what
- id: public-on
  call: '0x993c084df737e85462065932da6a9968cd0c4d5a'
  fn: publicSaleIsActive()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x993c084df737e85462065932da6a9968cd0c4d5a'
  is: 0
  says: the contract holds no ETH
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
- who: r-993c084d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wolfversewolfette whitelist mint stops if its owner key moves to real code. Wolfversewolfette''s
    whitelist mint needs a signature from the owner key, checked with ECDSA. An owner whose account takes real code
    stops counting; an EIP-7702 delegation keeps working. The whitelist sale is off and the public sale is on, so
    no mint asks for it now. Hand ownership to a key that stays plain with transferOwnership before moving the owner
    account to real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Wolfversewolfette's whitelist mint needs a signature from the owner key, checked with ECDSA. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. The whitelist sale is off and the public sale is on, so no mint asks for it now.

## Evidence

- [mintByUser](https://etherscan.io/address/0x993c084df737e85462065932da6a9968cd0c4d5a#code) accepts a whitelist mint only if the recovered address equals owner().

## Reviewer notes

### Mechanism

mintByUser (lines 1003-1030) in the private-sale branch requires verify(owner(), msg.sender, signature). verify (line 1068) recovers the signer of the hash of the buyer with ecrecover (line 1045) and compares it with owner(). If the owner's account takes real code, ecrecover returns nothing and the comparison fails, so whitelist mints revert. Owner functions are checked by msg.sender, not by signature, so they keep working. transferOwnership (line 295) replaces the owner, and with it the signer; it also redirects mint payments (line 1019). The owner can switch the private sale on and off with setPrivateSaleStatus (line 1079). At the block: private sale off, public sale on, 247 minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify has none (lines 1068-1073).
- Ruled out: a direct path without a signature: the public-sale branch of mintByUser and freeMinting need none, so mints continue while the whitelist sale is off; the whitelist branch has none.
- Ruled out: the signed path closed for good: the owner is a plain account with transactions, and setPrivateSaleStatus can turn the whitelist sale back on, so the card states the dormancy and stays a notice.
- Ruled out: a different owner or unset key: owner() returns an account with no code at the block.
- Ruled out: no ETH or tokens are held by the contract, so no holdings are at stake; mint payments go straight to the owner (line 1019).
- Ruled out: no rated issue beside it: no gas amount is fixed and no replay or recovery in the dossier reaches this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
