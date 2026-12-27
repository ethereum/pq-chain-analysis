---
id: depositvaultfactory-57d756bd-signed-shortcut-lost
format: 2
title: Relayed vault sweeps stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops, and only if the owner moves to real code; its direct call still sweeps.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  name: DepositVaultFactory
  code: verified
  code_url: https://etherscan.io/address/0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x47f724eb0dc1288a3e1ba852a8f067ad8705d113'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sweep with deployAndSweep directly, or hand ownership to an ECDSA key, before moving the owner's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  file: contracts/DepositVaultFactory.sol
  line: 82
  has: address signer = hash.toEthSignedMessageHash().recover(signature);
  says: the relayed sweep recovers its signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  file: contracts/DepositVaultFactory.sol
  line: 83
  has: if (signer != owner) revert InvalidSignature();
  says: the recovered signer must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  file: contracts/DepositVaultFactory.sol
  lines:
  - 64
  - 65
  has: if (msg.sender != owner) revert NotOwner();
  says: deployAndSweep runs the same sweep when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  file: contracts/DepositVaultFactory.sol
  lines:
  - 113
  - 117
  has: owner = newOwner;
  says: the owner can replace the owner address by a direct call
  for:
  - action
- id: merchant
  source: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  file: contracts/DepositVaultFactory.sol
  line: 102
  has: DepositVault(payable(vault)).sweep(token, merchant, netAmount);
  says: a sweep sends the vault's tokens to the merchant
  for:
  - what
  - whose
- id: customer
  source: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  file: contracts/DepositVaultFactory.sol
  line: 15
  has: Customer sends ERC20 tokens to that address
  says: the swept tokens are customers' payments to merchants
  for:
  - whose
- id: owner
  call: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  fn: owner()(address)
  is: '0x47f724eb0dc1288a3e1ba852a8f067ad8705d113'
  says: the owner whose signature the relayed path takes
  for:
  - action
- id: ownercode
  code: '0x47f724eb0dc1288a3e1ba852a8f067ad8705d113'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x47f724eb0dc1288a3e1ba852a8f067ad8705d113'
  is: 87
  says: 'the owner key is live: it has sent 87 transactions'
  for:
  - action
- id: nonce
  nonce: '0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5'
  is: 2
  says: the factory has created only its implementation, so no vault clone yet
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
- who: r-57d756bd, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: One refuter agreed: PQ-19, the relayed sweep needs the owner''s signature and the owner can sweep
    directly'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relayed sweep needs the owner's ECDSA signature; the owner does the same sweep by a direct call: PQ-19, INFORMATIONAL."
  claims: "d5a6c54da00f12dd4bb29e1e1c383680de2b8b92e97be124a5eeffbaeb14271e"
related: []
---

## What happens

This factory deploys deposit vaults and sweeps their tokens to a merchant, on a direct call by its owner or on the owner's ECDSA signature sent by anyone. If the owner's account takes real code, the signed path stops; the direct call keeps working. It has deployed no vault yet.

## Evidence

- [deployAndSweepRelayed](https://etherscan.io/address/0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5#code) recovers the signer with ECDSA and requires it to equal the stored owner.
- [deployAndSweep](https://etherscan.io/address/0x57d756bd03a5efa0b2ed96bb0dc61d6f8ab0c7d5#code) does the same sweep when the owner calls it directly, with no signature.

## Reviewer notes

### Mechanism

deployAndSweepRelayed (DepositVaultFactory.sol, lines 78-85) hashes the sweep parameters with the chain id and this address, recovers the signer with OpenZeppelin ECDSA.recover and reverts unless it equals the stored owner. Both it and deployAndSweep (lines 56-66, msg.sender must be owner) call _deployAndSweep, which clones a DepositVault with CREATE2 at the salt's address and has it transfer the token to the merchant and the fee to the platform. transferOwnership (lines 113-118) lets the owner replace the owner address by a direct call. Under EIP-8151 an owner account with real code no longer recovers, so only the relayed path stops; the owner still sends deployAndSweep and transferOwnership itself, and under the amended text its wallet can vouch for a relayed signature. The owner at the block is an account without code that has sent 87 transactions. The factory's nonce is 2: its constructor's CREATE of the implementation only, so no vault had been cloned by the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the recovery is OpenZeppelin ECDSA.recover only (line 82); none, so the relayed path does stop.
- Ruled out: a rotate-signer notice: the owner keeps the same act by a direct call (deployAndSweep), so the signed-shortcut pattern applies rather than the stored-key one.
- Ruled out: a fixed gas amount or a rechecked signature: the recovery is a plain ECDSA.recover in the same call that uses it; nothing fails with nobody migrating.
- Ruled out: an unset or dead owner: owner() is 0x47f724eb0dc1288a3e1ba852a8f067ad8705d113, an account with no code and nonce 87.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
