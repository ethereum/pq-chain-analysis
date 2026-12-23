---
id: claimvault-ec9b5ac1-rotate-signer-before-migrating
format: 2
title: Bean claim vault stops paying claims if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  name: ClaimVault
  code: verified
  code_url: https://etherscan.io/address/0xec9b5ac158a3d63c15be1b5b5b731eca45c47504#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8e26f2e07c45da36a7f8a929cac36622d133d7fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignatureManager before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  file: contracts/ClaimVault.sol
  line: 70
  has: require(signatureManager == message.toEthSignedMessageHash().recover(_signature), "invalid signature");
  says: claim recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  file: contracts/ClaimVault.sol
  line: 91
  has: IERC20(bean).transfer(msg.sender, _claimAmount);
  says: a valid claim transfers Bean from the vault to the claimer
  for:
  - what
- id: bean
  storage: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  slot: 2
  is: '0x0000000000000000000000008189afbe7b0e81dae735ef027cd31371b3974feb'
  says: the token the vault pays is Bean Token at 0x8189…4feb
  for:
  - what
- id: signer
  call: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  fn: signatureManager()(address)
  is: '0x706ddc29b3fc5ce86b78bf9aafd2b155c1772a4d'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x706ddc29b3fc5ce86b78bf9aafd2b155c1772a4d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: setter
  source: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  file: contracts/ClaimVault.sol
  lines:
  - 109
  - 111
  has: function setSignatureManager(address _signatureManager) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  fn: owner()(address)
  is: '0x8e26f2e07c45da36a7f8a929cac36622d133d7fc'
  says: the owner is set, not zero
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  nonce: '0x8e26f2e07c45da36a7f8a929cac36622d133d7fc'
  is: 10
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - justification
- id: paused
  call: '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: bal
  call: '0x8189afbe7b0e81dae735ef027cd31371b3974feb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  is: 0
  says: the vault holds no Bean
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xec9b5ac158a3d63c15be1b5b5b731eca45c47504'
  is: 0
  says: the vault holds no ETH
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
- who: r-ec9b5ac1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ClaimVault: claim pays only when its ECDSA signature comes from one stored signer (signatureManager),
    with no ERC-1271 path; the owner, a live account without code, can replace it with setSignatureManager. Not
    paused but holds no Bean and no ETH at the block, so a claim pays nothing until refilled (dormant). PQ-17 migration
    notice, re-rated from LOW to INFORMATIONAL; not a rechecked-voucher issue, since vouchers expire and the owner
    can pause, replace the signer or withdraw. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires recover == signatureManager (ClaimVault.sol:70), owner-only setSignatureManager (109-111); signer and owner codeless, not paused, 0 Bean and 0 ETH at the block"
  claims: "e904d2fbc486e1d6772b11a80c08f9a9de8439c7c2537a40335155bb3c89add0"
related: []
---

## What happens

This vault pays Bean tokens to NFT holders who claim with an ECDSA signature from one stored signer key. If that key's account takes real code, claims stop; an EIP-7702 delegation keeps working. It is not paused, but holds no Bean, so a claim pays nothing until someone refills it.

## Evidence

- [claim](https://etherscan.io/address/0xec9b5ac158a3d63c15be1b5b5b731eca45c47504#code) requires the recovered address to equal the stored signatureManager.
- [setSignatureManager](https://etherscan.io/address/0xec9b5ac158a3d63c15be1b5b5b731eca45c47504#code) lets the owner replace the signer key.

## Reviewer notes

### Mechanism

claim (ClaimVault.sol lines 45-92) hashes the sender, NFT contracts, token ids, amount and end time, recovers the signer with OpenZeppelin ECDSA (line 70) and requires it to equal signatureManager (slot 3, an account without code at the block). It then checks NFT ownership and transfers Bean (slot 2) from the vault (line 91). setSignatureManager (lines 109-111) is onlyOwner; the owner is an account without code with nonce 10. The vault holds 0 Bean and 0 ETH at the block and is not paused, so claims revert on the token transfer until it is refilled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim compares the ECDSA result only (line 70).
- Ruled out: a rated rechecked-voucher issue: vouchers carry an end time, the owner can pause, replace the signer or withdraw, and the vault holds no Bean, so no holder relies on an outstanding voucher being paid.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: a direct path without a signature: none pays claims; the owner's withdraw moves the vault's whole balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
