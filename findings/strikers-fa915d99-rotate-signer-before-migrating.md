---
id: strikers-fa915d99-rotate-signer-before-migrating
format: 2
title: Strikers free mints stop if the mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  name: Strikers
  code: verified
  code_url: https://etherscan.io/address/0xfa915d995a30b84aa0b974c7d3ae5163f76af30e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2acba09c54c3689eded234c1dc14883b8b2f4ada'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setSignerAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: modifier
  source: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  file: contracts/Strikers.sol
  line: 26
  has: require(recoverAddress(msg.sender, maxFreeMints, signature) == _signerAddress, "user cannot mint");
  says: the recovered voucher signer must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: freemint
  source: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  file: contracts/Strikers.sol
  lines:
  - 55
  - 56
  has: external validSignature(maxFreeMints, signature) {
  says: freeMint runs the signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  file: contracts/Strikers.sol
  line: 137
  has: return ECDSA.recover(_hash(account, maxFreeMints), signature);
  says: the signer is recovered with ECDSA only
  for:
  - what
- id: setter
  source: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  file: contracts/Strikers.sol
  lines:
  - 140
  - 142
  has: function setSignerAddress(address signerAddress) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  slot: '0x9'
  is: '0x0000000000000000000000003115fef0931af890bd4e600fd5f19591430663c1'
  says: the stored signer is 0x3115fef0931af890bd4e600fd5f19591430663c1
  for:
  - what
- id: signer-eoa
  code: '0x3115fef0931af890bd4e600fd5f19591430663c1'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  fn: owner()(address)
  is: '0x2acba09c54c3689eded234c1dc14883b8b2f4ada'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x2acba09c54c3689eded234c1dc14883b8b2f4ada'
  is: 12
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: sale
  call: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  fn: isSalesActive()(bool)
  is: true
  says: the sale is active
  for:
  - what
- id: supply
  call: '0xfa915d995a30b84aa0b974c7d3ae5163f76af30e'
  fn: totalSupply()(uint256)
  is: 25
  says: 25 tokens are minted, below the cap of 10,000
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
- who: r-fa915d99, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Strikers'' free mint needs a voucher signed with ECDSA by one stored signer; no ERC-1271 path,
    and the paid mints need no signature. The owner (a live account) replaces the signer with setSignerAddress,
    so it breaks only if the signer migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW). The
    sale is active, 25 of 10,000 minted; it holds 0 ETH. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: freeMint's validSignature (Strikers.sol:26) compares ECDSA.recover to _signerAddress (slot 9, code-less EOA); onlyOwner setSignerAddress (140-142) rotates it; sale active, 25/10000"
  claims: "2ff0e397b15e98a3dc672f5ee802e64e92d129c0e4f04d42a67f9465de33ce4a"
related: []
---

## What happens

Strikers lets allowlisted wallets mint for free with a voucher signed by one stored key, checked with ECDSA. The sale is open at the block. If the signer's account takes real code, every voucher fails; an EIP-7702 delegation keeps working. The owner can set a new signer.

## Evidence

- [freeMint](https://etherscan.io/address/0xfa915d995a30b84aa0b974c7d3ae5163f76af30e#code) requires the recovered voucher signer to equal the stored signer; setSignerAddress lets the owner replace it.

## Reviewer notes

### Mechanism

freeMint (Strikers.sol lines 55-66) runs the validSignature modifier (lines 25-28), which hashes (maxFreeMints, msg.sender) as EIP-712 and calls recoverAddress (lines 136-138), OpenZeppelin ECDSA.recover, a plain ecrecover with all gas (ECDSA.sol line 173). The result must equal _signerAddress (storage slot 9), set in the constructor to 0x3115fef0931af890bd4e600fd5f19591430663c1, an account with no code and nonce 4 at the block. setSignerAddress (lines 140-142) is onlyOwner; owner() is 0x2acba09c54c3689eded234c1dc14883b8b2f4ada, an account with no code and nonce 12. isSalesActive is true and 25 of 10,000 tokens are minted, so the path is open. If the signer account takes real code, ecrecover returns nothing under EIP-8151 and every free-mint voucher reverts with 'user cannot mint' until the owner sets a new signer. Paid mint and mintBundle need no signature and are unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recoverAddress uses ECDSA.recover only (lines 136-138); the library has no isValidSignature call.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin with all gas (ECDSA.sol line 173), so nothing breaks with nobody migrating.
- Ruled out: a voucher checked after others relied on it: a free-mint voucher is used in the same call that checks it, and the holder gave nothing for it, so this is a notice, not a rated finding.
- Ruled out: a closed path: isSalesActive is true and totalSupply 25 is far below maxSupply 10,000 at the block; the stored signer is an account without code.
- Ruled out: a direct path to the same free mint: mint and mintBundle are paid, and no owner mint exists; the owner can only replace the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
