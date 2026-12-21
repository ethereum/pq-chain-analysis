---
id: contract-ca3dad26-rotate-signer-before-migrating
format: 2
title: Withdrawals and votes stop if the signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can set a new signer by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca3dad26b05c3afef9a5d8a53b51d7638a51ad3f'
  code: bytecode
  code_url: https://etherscan.io/address/0xca3dad26b05c3afef9a5d8a53b51d7638a51ad3f#code
  proxy_of: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  copies: 2
  family: 7283d4040506aacbac7f967ab0d55426
  upgradeable: 'yes'
  admin: '0x9031d6bad21d4847933fd614230fe9b89ee904c5'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with configSignerAddress before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmpw
  bytecode: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614610c53576040517f8baa579f
  says: withdraw compares the recovered address with the stored signer and reverts with InvalidSignature on a mismatch
  for:
  - evidence-1
  - what
- id: cmpv
  bytecode: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614610fea576040517f8baa579f
  says: placeVote compares the recovered address with the stored signer and reverts with InvalidSignature on a mismatch
  for:
  - evidence-1
  - what
- id: sigslot
  storage: '0xca3dad26b05c3afef9a5d8a53b51d7638a51ad3f'
  slot: '0x495976b1de7e08a382aaeed4d579be4f58b6ca6b75742ede148021ba1112c500'
  is: '0x0000000000000000000000009031d6bad21d4847933fd614230fe9b89ee904c5'
  says: the signer slot holds 0x9031…04c5
  for:
  - evidence-1
  - what
- id: signer
  call: '0xca3dad26b05c3afef9a5d8a53b51d7638a51ad3f'
  fn: signerAddress()(address)
  is: '0x9031d6bad21d4847933fd614230fe9b89ee904c5'
  says: the stored signer is 0x9031…04c5
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xca3dad26b05c3afef9a5d8a53b51d7638a51ad3f'
  fn: owner()(address)
  is: '0x9031d6bad21d4847933fd614230fe9b89ee904c5'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x9031d6bad21d4847933fd614230fe9b89ee904c5'
  is: empty
  says: the signer and owner account has no code
  for:
  - notes
- id: live
  nonce: '0x9031d6bad21d4847933fd614230fe9b89ee904c5'
  is: 83
  says: the signer and owner account has sent 83 transactions
  for:
  - notes
- id: setter
  bytecode: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  has: 5b6112cc61170f565b7f495976b1de7e08a382aaeed4d579be4f58b6ca6b75742ede148021ba1112c500
  says: configSignerAddress runs the owner check, then writes the signer slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: selector
  selector: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  fn: configSignerAddress(address)
  says: the implementation exposes configSignerAddress
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  has: 5b33611718610e7a565b73ffffffffffffffffffffffffffffffffffffffff16146104f5576040517f118cdaa7
  says: the owner check compares the caller with the owner and reverts with OwnableUnauthorizedAccount otherwise
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x2caf1eee39995873c729ddb2b0972ffded5eefec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - notes
- id: paused
  call: '0xca3dad26b05c3afef9a5d8a53b51d7638a51ad3f'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: vote
  tx: '0x7765915be06889b08746557aa76ce4c92a7064eb0dddbcaf62d21a90d6b6391b'
  to: '0xca3dad26b05c3afef9a5d8a53b51d7638a51ad3f'
  ok: true
  says: a placeVote call to this proxy succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca3dad26, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To rotate-signer-before-migrating, INFORMATIONAL PQ-17: the owner (the same account as the signer)
    can replace the signer with configSignerAddress, no upgrade needed. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show withdraw and placeVote revert unless ecrecover equals the stored signer; owner (same EOA) can rotate it via onlyOwner configSignerAddress; no 1271"
  claims: "3b45f6ce2468fe63a44f8a7a508354e77e8829d455c68434f56c5c08f98d8a11"
related: []
---

## What happens

This proxy pays out withdrawals and accepts votes only with an ECDSA signature from one stored signer key. If that key's account takes real code, both stop until the owner, the same account, sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2caf1eee39995873c729ddb2b0972ffded5eefec#code) recovers the signer with ECDSA and reverts unless it equals the stored signer.
- configSignerAddress, callable only by the [owner](https://etherscan.io/address/0x9031d6bad21d4847933fd614230fe9b89ee904c5), replaces the signer; owner and signer are the same account.

## Reviewer notes

### Mechanism

Unverified UUPS implementation 0x2caf…efec behind an ERC-1967 proxy. withdraw (0x7e4d1df6) and placeVote (0xa25ef295) hash their struct, apply the EIP-191 prefix, recover with ECDSA (staticcall to the precompile at address 1 with all remaining gas) and compare the result with the signer kept at the namespaced slot 0x495976…c500; a mismatch reverts with InvalidSignature (0x8baa579f). configSignerAddress (0xb85b018f) passes the onlyOwner check (caller equals the owner at the OpenZeppelin v5 slot 0x9016d0…9300, else OwnableUnauthorizedAccount) and writes that slot. At the block the signer, the owner and the service-fee receiver are the same account 0x9031…04c5, which has no code and a nonce of 83, and the contract is not paused. The owner's check reads the caller, so the owner can still rotate the signer after its own account takes real code. createPool takes no signature; claimServiceFee is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL to address 1), so the higher price does not break it by itself.
- Ruled out: ERC-1271: the selector 0x1626ba7e is absent from the implementation, so a signer with real code is not asked another way.
- Ruled out: signer-upgrade-only (the row's old issue): configSignerAddress replaces the key without an upgrade.
- Ruled out: signature-rechecked: the signer is also the owner and can already void outstanding withdrawal or vote signatures by setting another signer, without migrating, so migrating adds nothing and this is a notice.
- Ruled out: key-state: signerAddress() is set to an account without code; paused() is false.
- Ruled out: unused implementation: the address is the proxy in use; a placeVote call to it succeeded at block 21,863,687 (tx check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
