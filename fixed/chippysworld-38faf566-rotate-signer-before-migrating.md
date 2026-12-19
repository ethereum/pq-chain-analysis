---
id: chippysworld-38faf566-rotate-signer-before-migrating
format: 2
title: ChippysWorld owner must hand over its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Public mint needs the owner's ECDSA signature; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  name: ChippysWorld
  code: verified
  code_url: https://etherscan.io/address/0x38faf56633c27ff06298bb15b40c9c22970a2d6a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce9f467348d32513bb1c128a0a519beb6bcd533f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that keeps signing before moving the owner account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  file: contracts/ChippysWorld.sol
  lines:
  - 170
  - 173
  has: return signedHash.recover(signature) == owner();
  says: the signature is recovered with ECDSA and must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: publicmint
  source: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  file: contracts/ChippysWorld.sol
  lines:
  - 143
  - 157
  has: isValid(quantity, nonce, signature);
  says: publicMint checks the owner's signature before minting
  for:
  - what
- id: flip
  source: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  file: contracts/ChippysWorld.sol
  lines:
  - 183
  - 189
  has: function flipPhase2() public onlyOwner {
  says: the owner turns the mint phases on and off
  for:
  - what
- id: rotate
  source: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 62
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and with it the signing role, to a new address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  fn: owner()(address)
  args: []
  is: '0xce9f467348d32513bb1c128a0a519beb6bcd533f'
  says: the owner is set
  for:
  - action
- id: ownernonce
  nonce: '0xce9f467348d32513bb1c128a0a519beb6bcd533f'
  is: 40
  says: the owner account has sent transactions
  for:
  - action
- id: ownercode
  code: '0xce9f467348d32513bb1c128a0a519beb6bcd533f'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: supply
  call: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: nothing has been minted
  for:
  - what
- id: phase1
  call: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  fn: phase1()(bool)
  args: []
  is: 'false'
  says: the allow-list phase is off
  for:
  - what
- id: phase2
  call: '0x38faf56633c27ff06298bb15b40c9c22970a2d6a'
  fn: phase2()(bool)
  args: []
  is: 'false'
  says: the public mint is off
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
- who: r-38faf566, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChippysWorld: publicMint accepts a buyer only on an ECDSA voucher that recovers to owner() (lines
    170-173), with no ERC-1271 path; the owner, a live account without code, can hand that role to a new key with
    transferOwnership. A migration notice: LOW re-rated INFORMATIONAL, impact liveness. The mint is dormant (nothing
    minted, both phases off) and the owner can turn it back on; the card says so. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: publicMint (ChippysWorld.sol:143-157) needs a signature recovering to owner() (170-173); transferOwnership rotates it; phase2 false, supply 0 and live owner (nonce 40, no code) are stated and checked."
  claims: "c633cf9f22c24e3449f7c63bf1d2148359a13a1c02045a99a6d48a7a59c3ecf7"
related: []
---

## What happens

ChippysWorld's public mint accepts a buyer only with a signature that recovers to the contract owner. If the owner's account takes real code, those signatures stop working; an EIP-7702 delegation keeps working. Nothing is minted yet and both mint phases are off; the owner can turn them on.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x38faf56633c27ff06298bb15b40c9c22970a2d6a#code) recovers the signer with ECDSA and compares it with owner().
- [transferOwnership](https://etherscan.io/address/0x38faf56633c27ff06298bb15b40c9c22970a2d6a#code) lets the owner hand the signing role to a new address.

## Reviewer notes

### Mechanism

publicMint (lines 143-157) requires phase2, the price and a per-wallet cap of 3, then calls isValid (lines 175-181), which hashes msg.sender, nonce and quantity and requires isValidSignature (lines 170-173): an eth-signed-message hash recovered with OpenZeppelin ECDSA and compared with owner(). The owner is the signer; Ownable.transferOwnership (lines 62-65) replaces it. At the block totalSupply is 0, phase1 and phase2 are false, and the owner is an account with no code and nonce 40, so it can flip phase2 (lines 187-189) and reopen the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature compares only the ECDSA recovery with owner() (lines 170-173).
- Ruled out: closed for good: phase2 is false and nothing is minted, but flipPhase2 is owner-only and the owner is a live account with no code.
- Ruled out: a direct path: claim and allowListMint (lines 115-141) take a Merkle proof instead of a signature, so allow-listed buyers can mint without it while phase1 is on; public buyers cannot.
- Ruled out: a gas limit on the recovery: ECDSA.recover calls the precompile through staticcall with all gas, no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
