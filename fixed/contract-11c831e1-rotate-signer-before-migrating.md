---
id: contract-11c831e1-rotate-signer-before-migrating
format: 2
title: Marketplace signing keys must be rotated before their accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: A signing key whose account takes real code stops counting; any role holder can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  code: bytecode
  code_url: https://etherscan.io/address/0x11c831e116b3d9b1b014e64151e29931ece60b10#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each role holder grant the role to a new key and revoke the old key before that account takes real
  code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered with the precompile at address 1 and all remaining gas is forwarded
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  has: 6121b27ff4c08ce52610a799971e5eff0eeca341a482961bcfb939a59f17c33bbaafb446
  says: the createOffer path pushes the owner-marketplace role hash for its role lookup
  for:
  - evidence-1
  - justification
  - what
- id: inc
  bytecode: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  has: 416374696f6e20697320696e636f6e73697374656e742e
  says: the code carries the revert text 'Action is inconsistent.'
  for:
  - what
- id: txok
  tx: '0x7c33e1776315dde966e88ff1d4069ef454700e62dbc2b86c86ca6b35e298cb99'
  to: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  ok: true
  says: a createOffer call with a signature succeeded at block 18,463,897
  for:
  - evidence-2
  - what
- id: no1271a
  selector: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no call of the final ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271b
  selector: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no call of the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: grant
  selector: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - justification
  - what
- id: revoke
  selector: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole
  for:
  - action
  - what
- id: admin
  call: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf4c08ce52610a799971e5eff0eeca341a482961bcfb939a59f17c33bbaafb446'
  is: '0xf4c08ce52610a799971e5eff0eeca341a482961bcfb939a59f17c33bbaafb446'
  says: the admin of the owner-marketplace role is the role itself, so its holders grant and revoke it
  for:
  - action
  - justification
  - what
- id: cnt
  call: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xf4c08ce52610a799971e5eff0eeca341a482961bcfb939a59f17c33bbaafb446'
  is: 3
  says: the role has three holders
  for:
  - evidence-3
  - what
- id: m0
  call: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xf4c08ce52610a799971e5eff0eeca341a482961bcfb939a59f17c33bbaafb446'
  - 0
  is: '0xeaf710595f0bc1e0ce19984eefb8228d0a524771'
  says: the first holder
  for:
  - action
  - evidence-3
  - justification
- id: m1
  call: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xf4c08ce52610a799971e5eff0eeca341a482961bcfb939a59f17c33bbaafb446'
  - 1
  is: '0x5d013344805ea5f48380172fd3b60460a9b2c7c5'
  says: the second holder
  for:
  - evidence-3
- id: m2
  call: '0x11c831e116b3d9b1b014e64151e29931ece60b10'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xf4c08ce52610a799971e5eff0eeca341a482961bcfb939a59f17c33bbaafb446'
  - 2
  is: '0x3528c7b21cd34fe32cdda2806cb2e18a4659e8c1'
  says: the third holder
  for:
  - evidence-3
- id: c0
  code: '0xeaf710595f0bc1e0ce19984eefb8228d0a524771'
  is: empty
  says: the first holder is a plain account
  for:
  - evidence-3
  - justification
  - what
- id: n0
  nonce: '0xeaf710595f0bc1e0ce19984eefb8228d0a524771'
  min: 41
  says: the first holder has sent 41 transactions, so it is live
  for:
  - action
  - justification
- id: c1
  code: '0x3528c7b21cd34fe32cdda2806cb2e18a4659e8c1'
  is: empty
  says: the third holder is a plain account
  for:
  - evidence-3
  - what
- id: c2
  code: '0x5d013344805ea5f48380172fd3b60460a9b2c7c5'
  is: contract
  says: the second holder is a contract
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-11c831e1, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-2: the card does not state that the contract looks dormant (0 calls in 90 days,
    last recovery at block 19,127,070 in January 2024) although the dormancy rule requires it'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Marketplace signing keys must be rotated before their accounts move to real code. createOffer lists
    an NFT when an ECDSA signature recovers to a holder of the owner-marketplace role. The role has three holders,
    and any holder can grant or revoke it. A holder whose account takes real code stops counting; an EIP-7702 delegation
    keeps working. Have each role holder grant the role to a new key and revoke the old key before that account
    takes real INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the
    reader''s notes, none a failing part: what-1/evidence-2: the card does not state that the contract looks dormant
    (0 calls in 90 days, last recovery at block 19,127,070 in January 2024) although the dormancy rule requires
    it.'
related: []
---

## What happens

createOffer lists an NFT when an ECDSA signature recovers to a holder of the owner-marketplace role. The role has three holders, and any holder can grant or revoke it. A holder whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x11c831e116b3d9b1b014e64151e29931ece60b10#code) recovers the signer with ecrecover, has no ERC-1271 call, and looks up the role.
- [A createOffer call](https://etherscan.io/tx/0x7c33e1776315dde966e88ff1d4069ef454700e62dbc2b86c86ca6b35e298cb99) succeeded on this path in October 2023.
- [The role's holders](https://etherscan.io/address/0x11c831e116b3d9b1b014e64151e29931ece60b10#readContract): two plain accounts and one contract.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. createOffer(offer, (v,r,s)) builds an EIP-712 digest (0x1901 prefix, domain separator in slot 5, struct hash), recovers the signer with the ecrecover precompile (address 1, all gas forwarded), then calls the hasRole routine (roles mapping in slot 6) with the OWNER_MARKETPLACE_ROLE hash 0xf4c08ce5...b446; failure reverts with 'Action is inconsistent.'. No ERC-1271 path. grantRole and revokeRole are the standard AccessControl ones: they need the caller to hold the role's admin role, and the admin of this role is the role itself. Holders at the block: 0xEAf7...4771 (plain account, 41 transactions), 0x5D01...c7c5 (contract), 0x3528...e8c1 (plain account, no transaction ever sent). The dossier's table lists 9 recoveries up to block 19,127,070, all of 0x3528; no call in the 90 days to the block; the contract holds 0.0004 ETH. These are leads, not re-run here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selectors of both isValidSignature forms are absent from the bytecode.
- Ruled out: a fixed gas amount for the recovery (a rated PQ-14 issue): the staticcall to address 1 is preceded by GAS, so all gas goes to it.
- Ruled out: an unset or unreachable rotation: the role is its own admin and a plain account that has sent 41 transactions holds it, so a live key can grant and revoke.
- Ruled out: another copy of this code: the dossier lists none.
- Ruled out: a notice beside a rated issue: none seen; no replay or traced window for this address in the dossier.

### Questions

- Does a path other than createOffer create listings without a role holder's signature (a direct call by sellers or owners)? The code is unverified and only the createOffer path was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132 (the rotate-signer pass's "both callers refused" bucket): the mechanical pass's probed role bytes32 did not match the role's own hash, which is why grantRole reverted for every caller it tried; the role is self-administered and a live holder (41 txs) can grant and revoke it, as this card already documents. Holds.
