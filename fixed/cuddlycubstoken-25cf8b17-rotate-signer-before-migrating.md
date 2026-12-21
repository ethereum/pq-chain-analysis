---
id: cuddlycubstoken-25cf8b17-rotate-signer-before-migrating
format: 2
title: CuddlyCubs fostering stops if its server key moves to real code first
status: candidate
severity: INFORMATIONAL
justification: Fostering works until the server key's account takes real code; the live owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  name: CuddlyCubsToken
  code: verified
  code_url: https://etherscan.io/address/0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8bffc7415b1f8cea3bf9e1f36ebb2ff15d175cf5'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Replace the server key with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: foster
  source: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  file: contracts/CuddlyCubsToken.sol
  lines:
  - 132
  - 152
  has: _verify(abi.encodePacked(msg.sender, tokenIds[0]), signature, signer)
  says: fosterCubs requires the stored signer's signature, then burns the cubs and mints a lion
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  file: contracts/CuddlyCubsToken.sol
  line: 28
  has: uint16 public cubsToFoster = 5;
  says: fostering takes five cubs by default
  for:
  - what
- id: verify
  source: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  file: contracts/CuddlyCubsToken.sol
  line: 240
  has: return keccak256(data).toEthSignedMessageHash().recover(signature) == account;
  says: the signature is recovered with ECDSA and compared with the given account, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  file: contracts/CuddlyCubsToken.sol
  lines:
  - 170
  - 172
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  fn: signer()(address)
  is: '0xbb81502dC17763B206cf7c1429177955031e5683'
  says: the stored signer at the block
  for:
  - what
- id: signereoa
  code: '0xbb81502dc17763b206cf7c1429177955031e5683'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: owner
  call: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  fn: owner()(address)
  is: '0x8bffc7415B1F8ceA3BF9e1f36EBb2FF15d175CF5'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownereoa
  nonce: '0x8bffc7415b1f8cea3bf9e1f36ebb2ff15d175cf5'
  is: 1480
  says: the owner is an active account, so it can call setSigner
  for:
  - action
  - justification
- id: state
  call: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  fn: contractState()(uint8)
  is: '2'
  says: the contract is in the UTILITY state, in which fosterCubs runs
  for:
  - what
- id: fostered
  call: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  fn: fostered()(uint16)
  is: '18'
  says: 18 fosterings have been done, below the limit of 333
  for:
  - what
- id: lions
  call: '0xfd2043f00450ed34589dffedc85875b9ee9855d9'
  data: '0xff6438c200000000000000000000000000000000000000000000000000000000000000010000000000000000000000008bffc7415b1f8cea3bf9e1f36ebb2ff15d175cf5'
  from: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  is: 0x
  says: the lions token accepts mintUtility from this contract at the block
  for:
  - what
- id: withdraw
  source: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  file: contracts/Payable.sol
  lines:
  - 36
  - 42
  has: 'require(msg.sender == owner() || msg.sender == ADDR2, "Payable: Locked withdraw");'
  says: the ETH held is sale proceeds that the owner or a team address withdraws to team addresses
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - whose
- id: tx
  tx: '0x2ebc21a3be48ebab78674663e6b730523d70afb2fe7adb833b25877449dcc63f'
  to: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  ok: true
  says: a fosterCubs transaction (selector 0x59543f79) to this contract succeeded
  for:
  - evidence-2
- id: setstate
  source: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  file: contracts/CuddlyCubsToken.sol
  lines:
  - 162
  - 164
  has: function setContractState(ContractState contractState_) external onlyOwner {
  says: only the owner can change the state that opens or closes fostering
  for:
  - what
- id: fost17
  call: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  fn: fostered()(uint16)
  at: 14884759
  is: '17'
  says: 17 fosterings were done just before block 14,884,760
  for:
  - what
- id: fost18
  call: '0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f'
  fn: fostered()(uint16)
  at: 14884760
  is: '18'
  says: the 18th foster happened at block 14,884,760; the count is still 18 at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-25cf8b17-b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Cuddly Cubs: fosterCubs needs the stored server key''s ECDSA signature; the live owner can replace
    it with setSigner and alone can close fostering. PQ-17 migration notice, INFORMATIONAL from LOW; project open
    (#797), stays candidate. Refuter agrees after revision.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fosterCubs requires the stored signer's ECDSA signature; setSigner and setContractState are owner-only; count 17 before and 18 at block 14,884,760 and at the block"
  claims: "8f6d357a2e4b09bd25a31f09f96ad9a9a338730dd82a31a09cb676275ad52d01"
related: []
---

## What happens

A holder burns five cubs for a Hawaiian Lion only with an ECDSA signature from one stored server key. Only the owner can close fostering; it is open, but the count has stayed at 18 of 333 since block 14,884,760. If the key's account takes real code, fosters fail; an EIP-7702 delegation still works.

## Evidence

- [fosterCubs](https://etherscan.io/address/0x25cf8b17c0411fbbc4e0926fdefab21aad24b94f#code) requires the stored signer's ECDSA signature; the owner can replace it with setSigner.
- [A foster](https://etherscan.io/tx/0x2ebc21a3be48ebab78674663e6b730523d70afb2fe7adb833b25877449dcc63f) that passed the signature check.

## Reviewer notes

### Mechanism

fosterCubs (CuddlyCubsToken.sol, lines 132-152) needs contractState UTILITY, cubsToFoster (5) cubs owned by the caller, and fostered below 333; it then requires _verify(abi.encodePacked(msg.sender, tokenIds[0]), signature, signer), which recovers the eth-signed hash with OpenZeppelin ECDSA.recover and compares it with the stored signer (line 240). On success it burns the cubs and calls HawaiianLionsToken.mintUtility, whose utilityAddress is this contract, so the mint succeeds today. The signer is an account with no code that has never sent a transaction (an off-chain server key, per the comment 'Server signature'). setSigner (lines 170-172) is onlyOwner; the owner is an account with no code and 1,480 transactions, so live. setContractState (lines 162-164), also onlyOwner, opens or closes fostering. fostered went from 17 to 18 at block 14,884,760 and is 18 at the pinned block. Under EIP-8151 a signer whose account holds real code recovers nothing, so every foster fails until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: _verify uses ECDSA.recover only (line 240).
- Ruled out: a direct path for the same act: no other function burns cubs for a lion; the owner-only functions do not foster for a holder.
- Ruled out: a closed path: the state is UTILITY, fostered is 18 of 333, and the lions token accepts mintUtility from this address at the block.
- Ruled out: fixed gas: the recovery is OpenZeppelin ECDSA.recover, which uses Solidity ecrecover with all gas.
- Ruled out: copies: the dossier lists none.

### Questions

- Which team runs this contract? The verified source names only a website (hawaiianlions.world) and a developer in comments; no checkable line or page names the team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
