---
id: stakingupgradablev2-21d956ea-rotate-signer-before-migrating
format: 2
title: Staked Seed NFT withdrawals stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21d956eaecce336b714150b8cc8ce36905306bda'
  name: StakingUpgradableV2
  label: 'deployed by TODAY: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x6d0741a0a2b83be64df796b9426cca7ff1f55e58#code
  proxy_of: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  copies: 2
  family: 5d083b741907a1cb6bb0ea0c5627d0ab
  upgradeable: 'yes'
  admin: '0x252e0fde44c2c5c444aa8d73ca344e4dc2ee2e0d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Call setSigner with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  file: contracts/StakingUpgradableV2.sol
  line: 200
  has: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature_);
  says: the withdrawal request's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  file: contracts/StakingUpgradableV2.sol
  line: 201
  has: require(recoveredSigner == signer, "Unauthorized withdraw");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-out
  source: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  file: contracts/StakingUpgradableV2.sol
  lines:
  - 121
  - 128
  has: ancientSeed.transferFrom(address(this), msg.sender, tokenId);
  says: withdraw, gated by whenAuthorized, returns the staked NFTs to the caller
  for:
  - what
  - whose
- id: stake-in
  source: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  file: contracts/StakingUpgradableV2.sol
  lines:
  - 83
  - 84
  has: ancientSeed.transferFrom(owner, address(this), tokenId);
  says: stake moves the users' own NFTs into the contract
  for:
  - whose
- id: setter
  source: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  file: contracts/StakingUpgradableV2.sol
  lines:
  - 148
  - 150
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x21d956eaecce336b714150b8cc8ce36905306bda'
  fn: signer()(address)
  is: '0x9ca1ca95aac76265a33f2298c64b9af4894bf45b'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x9ca1ca95aac76265a33f2298c64b9af4894bf45b'
  is: empty
  says: the signer has no code today, so it signs
  for:
  - evidence-2
- id: owner
  call: '0x21d956eaecce336b714150b8cc8ce36905306bda'
  fn: owner()(address)
  is: '0xe0df109467001715658df05c95b10438e96b3616'
  says: the owner who can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xe0df109467001715658df05c95b10438e96b3616'
  min: 107
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: unpaused
  call: '0x21d956eaecce336b714150b8cc8ce36905306bda'
  fn: paused()(bool)
  is: 'false'
  says: withdrawals are not paused at the block
  for:
  - what
- id: bal-ancient
  call: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21d956eaecce336b714150b8cc8ce36905306bda'
  is: '561'
  says: the contract holds 561 Ancient Seed NFTs
  for:
  - what
- id: bal-mythic
  call: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21d956eaecce336b714150b8cc8ce36905306bda'
  is: '3349'
  says: the contract holds 3,349 Mythic Seed NFTs
  for:
  - what
- id: tx
  tx: '0xa9c9728780b332aab7a497a2492c38e1896f79595675f54bfe3f5151fca905be'
  to: '0x21d956eaecce336b714150b8cc8ce36905306bda'
  ok: true
  says: a signed withdrawal to this address succeeded
  for:
  - evidence-2
- id: impl
  storage: '0x21d956eaecce336b714150b8cc8ce36905306bda'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006d0741a0a2b83be64df796b9426cca7ff1f55e58'
  says: the proxy runs the verified StakingUpgradableV2 implementation
  for:
  - notes
- id: no1271
  bytecode: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no1271oz
  bytecode: '0x6d0741a0a2b83be64df796b9426cca7ff1f55e58'
  has: 0b135d3f
  absent: true
  says: nor the shifted form OpenZeppelin 5.6 compiles
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21d956ea, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakingUpgradableV2 proxy (implementation verified): withdraw, the only exit for staked Seed
    NFTs, requires plain ecrecover to return the stored signer (no code). No ERC-1271 selector in either form; no
    gas amount fixed in code. The owner (no code, 107 transactions) can replace the signer with setSigner. Not paused;
    holds 561 Ancient and 3,349 Mythic Seeds. Nothing breaks unless the signer moves its account to code, and an
    unused withdrawal signature is voided without loss. Migration notice under PQ-17, INFORMATIONAL (re-rated from
    the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: StakingUpgradableV2.sol 200-201 requires ECDSA recover == signer for withdraw, the only exit; setSigner onlyOwner, owner nonce 107; unpaused, 561+3,349 NFTs held; signer same at tx block"
  claims: "81606d1ea72a9addb43ac3dce27b6a461b387f983e66ab0a5c696da0ec32a449"
related: []
---

## What happens

This staking contract holds users' staked Ancient Seed and Mythic Seed NFTs and returns them on withdrawal when a stored signer key signs the request. If that signer's account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x6d0741a0a2b83be64df796b9426cca7ff1f55e58#code) recovers the request's signature with ECDSA and requires it to match the stored signer; setSigner lets the owner replace it.
- A [withdrawal](https://etherscan.io/tx/0xa9c9728780b332aab7a497a2492c38e1896f79595675f54bfe3f5151fca905be) signed by the current signer succeeded.

## Reviewer notes

### Mechanism

The proxy runs StakingUpgradableV2 (implementation slot). stake (lines 76-119) pulls Seed NFTs from their owners into the contract. withdraw (lines 121-146) runs the whenAuthorized modifier (lines 190-204): it checks the caller's nonce, builds the EIP-712 digest of the WithdrawRequest, recovers it with ECDSAUpgradeable.recover and requires the result to equal the stored signer, then returns the NFTs to msg.sender. setSigner (lines 148-150) is onlyOwner; the owner at the block is an EOA with nonce 107. The signer at the block is an EOA with no code and nonce 0. The contract is not paused and holds 561 Ancient Seed and 3,349 Mythic Seed NFTs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation code contains neither 1626ba7e nor 0b135d3f, and whenAuthorized only compares the recovered address.
- Ruled out: unused implementation: this address is the proxy in use; its implementation slot points to 0x6d0741a0, and it is not paused.
- Ruled out: a failure with nobody migrating: the dossier lists no replay for this code, and the recovery goes through OpenZeppelin ECDSA (a staticcall forwarding all gas), so no gas amount is fixed.
- Ruled out: a direct path: no function returns staked NFTs without the signer's signature; only a proxy upgrade by the admin could.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
