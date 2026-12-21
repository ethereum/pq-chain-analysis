---
id: vspxeightbitme-99ff13e7-rotate-signer-before-migrating
format: 2
title: VSPxEightBitMe mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need the server key's ECDSA signature; the owner can replace that key with setSystemAddress.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  name: VSPxEightBitMe
  code: verified
  code_url: https://etherscan.io/address/0x99ff13e70ad1de4335a636f029ef510749d67b39#code
  copies: 1
  upgradeable: 'no'
  admin: '0x05d50f9dc6f7f09ab77b1fb93a2a20c16c6f965f'
value:
  usd: 126
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Replace the server key with setSystemAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  file: contracts/VSPxEightBitMe.sol
  line: 127
  has: if (!isValidSignature(keccak256(abi.encodePacked(msg.sender, _nonce)), _signature)) revert InvalidSignature();
  says: minting requires a valid server signature
  for:
  - justification
  - what
- id: recover
  source: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  file: contracts/VSPxEightBitMe.sol
  line: 229
  has: return signedHash.recover(signature) == systemAddress;
  says: the signature is recovered with ECDSA and compared with systemAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  file: contracts/VSPxEightBitMe.sol
  lines:
  - 205
  - 206
  has: function setSystemAddress(address _systemAddress) external onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-1
  - justification
- id: comment
  source: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  file: contracts/VSPxEightBitMe.sol
  line: 109
  has: private key signing on the server
  says: the key signs on the team's server
  for:
  - action
- id: enable
  source: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  file: contracts/VSPxEightBitMe.sol
  line: 198
  has: function setMintEnabled(bool _val) external onlyOwner {
  says: the owner can switch minting on
  for:
  - what
- id: signer
  call: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  fn: systemAddress()(address)
  is: '0xc0486f9e26183cf5ac08cfded3f5c6f1ebf4df47'
  says: a server key is set
  for:
  - what
- id: disabled
  call: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  fn: mintEnabled()(bool)
  is: 'false'
  says: minting is off at the block
  for:
  - what
- id: owner
  call: '0x99ff13e70ad1de4335a636f029ef510749d67b39'
  fn: owner()(address)
  is: '0x05d50f9dc6f7f09ab77b1fb93a2a20c16c6f965f'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownerlive
  nonce: '0x05d50f9dc6f7f09ab77b1fb93a2a20c16c6f965f'
  min: 610
  says: the owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99ff13e7-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: mintMyTrophies (lines 124-127) requires mintEnabled and isValidSignature over keccak256(msg.sender,
    nonce). isValidSignature (lines 226-230) recovers the eth-signed hash with OpenZeppelin ECDSA and compares it
    with systemAddress. setSystemAddress (lines 205-207) is onlyOwner; the owner is an EOA with transactions. mintEnabled
    is false at the block; setMintEnabled (line 198) lets the owner turn it on. INFORMATIONAL PQ-17 (was LOW), as
    the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The re-run checks back every claim: mints need an ECDSA signature from systemAddress (a key account with no code), and the live owner EOA can replace it with setSystemAddress. PQ-17, migration-notice, INFORMATIONAL with liveness impact follow the rules."
  claims: "777566f5aba47c6d249049393ed592343ee1b708aeb6b18ee961ae78c02a587c"
related: []
---

## What happens

VSPxEightBitMe mints trophies only with a signature from a stored server key, recovered with ECDSA. If that key's account takes real code, mints fail; an EIP-7702 delegation keeps working. Minting is switched off at this block; the owner can switch it on again.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x99ff13e70ad1de4335a636f029ef510749d67b39#code) compares the recovered signer with systemAddress, which the owner sets.

## Reviewer notes

### Mechanism

mintMyTrophies (lines 124-127) requires mintEnabled and isValidSignature over keccak256(msg.sender, nonce). isValidSignature (lines 226-230) recovers the eth-signed hash with OpenZeppelin ECDSA and compares it with systemAddress. setSystemAddress (lines 205-207) is onlyOwner; the owner is an EOA with transactions. mintEnabled is false at the block; setMintEnabled (line 198) lets the owner turn it on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature (lines 226-230) has none.
- Ruled out: a direct mint without the server signature: mintMyTrophies is the only mint path and always checks it.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: the old note's claim that the signer is the owner: the signer is systemAddress, a separate key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
