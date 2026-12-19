---
id: fsushiairdrops-f0043cc3-rotate-signer-before-migrating
format: 2
title: FSushi airdrop signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop once the signer's account takes real code; the owner can set a new signer with updateSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  name: FSushiAirdrops
  code: verified
  code_url: https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code
  copies: 2
  family: d73019e3ac4fd86e21eb4cec38c5fbb3
  upgradeable: 'no'
  admin: '0x612ef87bfcd858687160294b0effaca0cba342e2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with updateSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  file: contracts/FSushiAirdrops.sol
  lines:
  - 70
  - 71
  has: if (_signer != signer) revert InvalidSignature();
  says: claim recovers the signature with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  file: contracts/FSushiAirdrops.sol
  line: 73
  has: IFSushi(fSushi).mint(beneficiary, amount);
  says: a valid claim mints FSushi to the beneficiary
  for:
  - what
- id: minter
  call: '0x8c0486eaa2a7e96da56db2da487a8ec01ba531a8'
  fn: isMinter(address)(bool)
  args:
  - '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  is: 'true'
  says: this contract is a minter of the FSushi token it names
  for:
  - what
- id: rotate
  source: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  file: contracts/FSushiAirdrops.sol
  lines:
  - 33
  - 36
  has: function updateSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with an address that has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  call: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  fn: owner()(address)
  is: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  is: 324
  says: the owner key has sent transactions and is live
  for:
  - action
  - justification
- id: signer
  call: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  fn: signer()(address)
  is: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  says: the stored signer is the owner's address
  for:
  - notes
- id: owner-code
  code: '0x612ef87bfcd858687160294b0effaca0cba342e2'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: no-airdrops
  storage: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the airdrop list is empty at the block
  for:
  - what
- id: index
  source: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  file: contracts/FSushiAirdrops.sol
  line: 61
  has: string memory name = airdrops[id];
  says: claim reads the airdrop list, which reverts for any id while it is empty
  for:
  - what
- id: add
  source: '0xf0043cc3a57c420e7ae9d85999896db6348551a4'
  file: contracts/FSushiAirdrops.sol
  lines:
  - 41
  - 45
  has: function addAirdrop(string memory name) external onlyOwner {
  says: the owner adds airdrops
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
- who: r-f0043cc3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FSushiAirdrops: claim mints FSushi only on an ECDSA signature recovered to one stored signer,
    no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the signer''s account
    takes real code, and the owner (the same live account, 324 transactions) can replace it with updateSigner, which
    refuses addresses with code. Dormant at the block: no airdrop added; the owner can add one. The refuter agreed
    on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via ECDSA and compares to stored signer (FSushiAirdrops.sol:70-71); onlyOwner updateSigner (33-36) rotates it; owner EOA live (nonce 324); list empty, path dormant"
  claims: "f2247a1eb702b82cbf82d4254b2f45ae1912e03276876c0ff1c72072baabc897"
related: []
---

## What happens

It mints FSushi to airdrop claimers whose claim carries an ECDSA signature from one stored signer key. If that key's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working. No airdrop is added yet, so no claim works now; the owner can add one.

## Evidence

- [claim](https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [updateSigner](https://etherscan.io/address/0xf0043cc3a57c420e7ae9d85999896db6348551a4#code) lets the owner replace the signer with an address that has no code.

## Reviewer notes

### Mechanism

claim (FSushiAirdrops.sol, lines 50-76) checks the deadline, reads airdrops[id] (line 61, which reverts while the list is empty), marks the caller as claimed, hashes (chainid, this, id, msg.sender, amount, beneficiary, deadline), recovers it with OpenZeppelin ECDSA.recover over the eth-signed hash (line 70) and reverts with InvalidSignature unless it equals the stored signer (line 71). It then mints amount FSushi to the beneficiary (line 73); this contract is a minter of FSushi at the block and minters are not locked. updateSigner (lines 33-39) is onlyOwner and refuses an address with code. At the block the signer and the owner are the same EOA 0x612e…42e2 (no code, nonce 324). The airdrop list is empty (slot 2, its length, is 0), so the signed path is dormant; addAirdrop (lines 41-48, onlyOwner) can open it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the signer: claim has none (lines 67-71).
- Ruled out: path closed for good: the airdrop list is empty, but addAirdrop is onlyOwner and the owner is a live EOA (nonce 324), so it can be reopened.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover with all gas forwarded; no fixed gas amount is in the source.
- Ruled out: a direct path: no function mints FSushi from this contract without the signer's signature.
- Ruled out: a proxy or implementation: the tool read no proxy slots and no DELEGATECALL; this address is used on its own (FSushi lists it as a minter).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
