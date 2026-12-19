---
id: contract-894f994f-rotate-signer-before-migrating
format: 2
title: Token claim signer must hand over the admin role before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until the admin account takes real code; the admin can first hand the role to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  code: bytecode
  code_url: https://etherscan.io/address/0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the admin account takes real code, call setAdm to hand the role to a key that keeps signing as a
  plain account.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed message prefix
  for:
  - evidence-1
  - what
- id: cmpclaim
  bytecode: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  has: 5b600054604080516020601f880181900481028201810190925286815292
  says: claimTokens loads slot 0, the admin, before recovering the signature and comparing the two
  for:
  - evidence-1
  - justification
  - what
- id: cmprefund
  bytecode: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  has: 5b600054604080516020601f890181900481028201810190925287815292
  says: refund loads slot 0, the admin, before recovering the signature and comparing the two
  for:
  - what
- id: wrongsig
  bytecode: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  has: 6e77726f6e67207369676e6174757265
  says: a mismatch reverts with 'wrong signature'
  for:
  - evidence-1
  - what
- id: setadm
  bytecode: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  has: 600080546001600160a01b0319166001600160a01b03929092169190911790
  says: setAdm writes the new address into slot 0, the admin
  for:
  - action
  - evidence-2
  - justification
- id: onlyadmin
  bytecode: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  has: 5b6000546001600160a01b03163314
  says: the admin functions, setAdm among them, require the caller to be the address in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: selsetadm
  selector: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  fn: setAdm(address)
  says: the contract has setAdm
  for:
  - evidence-2
- id: admin
  call: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  fn: admin()(address)
  is: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
  says: the admin, the signing key, at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
  - what
- id: adminnonce
  nonce: '0x6bee425fc279d18bb6c988c27b748e9a18aacda9'
  is: 65
  says: the admin account has sent 65 transactions
  for:
  - notes
- id: token
  call: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  fn: idoToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the claim token is USDT
  for:
  - what
- id: refundtoken
  call: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  fn: refundToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the refund token is USDT
  for:
  - what
- id: refundopen
  call: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  fn: checkRefund()(bool)
  is: 'true'
  says: refunds are open at the block
  for:
  - notes
- id: claimstart
  call: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  fn: claimStartAt()(uint256)
  is: '1'
  says: claims started long before the block
  for:
  - notes
- id: claimtx
  tx: '0x35f19a3c36ca8e83b8c0c2d1fafdc2619cef9aa8f4ba17a8c1a6b5d72e756e59'
  to: '0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549'
  ok: true
  says: a signed claim to this contract succeeded in block 15,313,714
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-894f994f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token-claim contract: claims and refunds need the stored admin''s ECDSA signature
    (slot 0); the live admin can replace itself with setAdm (not setConfig, as the old note said). PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode. Refuter agrees; nothing locked (emergencyWithdraw).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show claim/refund recover a prefixed signature compared to slot 0 (admin, codeless EOA), and admin-only setAdm rewrites slot 0, so rotation before migrating fixes it"
  claims: "4acd3716bcac156fae3c12bc77410412ce1b2a628602574720883d9f6f563d6d"
related: []
---

## What happens

This contract pays USDT claims and refunds to a caller who presents a signature from its admin, a plain account. If that account takes real code, its signatures stop counting and claims and refunds stop; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549#code) recovers a signed message and rejects it with "wrong signature" unless the signer is the stored admin.
- [admin()](https://etherscan.io/address/0x894f994fc3d831a473a3cbdf0cefdb1dbc83f549#readContract) is an account without code; setAdm, which only the admin can call, replaces it.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. claimTokens (0xc2c2a26b) hashes the caller, its arguments and the contract address, applies the Ethereum signed message prefix, recovers the signer with the ecrecover precompile (all gas forwarded), and requires it to equal storage slot 0, the admin; otherwise it reverts with 'wrong signature'. It then checks the USDT balance, the claim round (slot 6), the claim start (slot 12, set to 1) and the claimed and refunded flags before paying. refund (0x22ab1334) does the same with the caller, the amount and the contract address, and also requires block.number below slot 11 (refundBlockNumber). setAdm (0x4a0af68d) requires the caller to be the admin and writes a non-zero address into slot 0. setConfig, setCurrentRound and emergencyWithdraw carry the same admin check. At the block, admin() is an account with no code and 65 sent transactions; checkRefund() is true and claimStartAt() is 1, so both paths are open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for an admin with code: the only external call besides token balance reads and transfers is the ecrecover precompile, and the result is compared directly with slot 0.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the higher recovery price does not break it by itself.
- Ruled out: a path closed for good: checkRefund() is true and claimStartAt() is 1 at the block, and the admin is a live account (65 transactions) that can also change both through setConfig.
- Ruled out: a direct path for claimants without a signature: no function pays a claimant without the admin's signature; emergencyWithdraw lets the admin move the tokens out, so nothing is locked if the admin migrates.
- Ruled out: a rechecked signature that a third party relies on: the voucher is the admin's own and the admin can withdraw the funds without migrating, so this is a notice, not a rated finding.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
