---
id: contract-0de14ef7-rotate-signer-before-migrating
format: 2
title: Vault refuses its signers' approvals once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer key moves to real code, and the vault's admins can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  code: bytecode
  code_url: https://etherscan.io/address/0x0de14ef787d5af1016a1936ab150eef735a4865f#code
  proxy_of: '0xefb6c460dc0f27ca8cd3fcea0774de177b539552'
  copies: 4
  family: 8052c8d23c96eca81f6313deb2e18ad3
  upgradeable: 'yes'
value:
  usd: 29
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer key with grantRole and revokeRole before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: signers
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is:
  - '0x0217b6bd1b6d031b94aebc2ebeb9d65f794ebd56'
  - '0x31446ab4476c988dc869874d4acab4ed5ca83498'
  - '0x694f07848c94ced426395cae8e532ec90ddbb9b3'
  says: three keys hold the role keccak256('SIGNER')
  for:
  - justification
  - what
- id: rolebytes
  bytecode: '0xefb6c460dc0f27ca8cd3fcea0774de177b539552'
  has: 7f2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40
  says: the code uses the SIGNER role id
  for:
  - what
- id: ecdsa
  bytecode: '0xefb6c460dc0f27ca8cd3fcea0774de177b539552'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xefb6c460dc0f27ca8cd3fcea0774de177b539552'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xefb6c460dc0f27ca8cd3fcea0774de177b539552'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: reject
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  from: '0xb7fb397c3046b2662ac36ede32fa8744e3d4d279'
  data: '0xe78099b400000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd855c4f4000000000000000000000000dc9808f7bda6a0ac01cf874bb620d72940367ec1'
  says: withdraw from an approved caller, signed by a key outside the signer set, reverts naming the recovered address
  for:
  - evidence-1
  - what
- id: caller
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x39ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc'
  - '0xb7fb397c3046b2662ac36ede32fa8744e3d4d279'
  is: true
  says: the caller used in the withdraw read holds the caller role
  for:
  - what
- id: callers
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x39ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc'
  is: 46
  says: 46 addresses hold the caller role
  for:
  - what
- id: nocaller
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xe78099b400000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000beef39ba2c7e84b6d94350b0167bb3d872a8c3c981ee0b9746fbaa23ef1d87c8e2fc'
  says: withdraw from an address without the caller role reverts on the role check
  for:
  - what
- id: admins
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  is:
  - '0xc1dc95d9f8094bce7169da7bd5638f994c915c20'
  - '0x0217b6bd1b6d031b94aebc2ebeb9d65f794ebd56'
  - '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  - '0x69dd7d445f14cb22be42ba268479723770d4c660'
  says: four keys hold the role keccak256('ADMIN')
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  data: '0xd547741f2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca4000000000000000000000000031446ab4476c988dc869874d4acab4ed5ca83498'
  is: 0x
  says: an admin key can remove a signer
  for:
  - action
  - evidence-2
  - justification
- id: grant
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  data: '0x2f2ff15d2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40000000000000000000000000000000000000000000000000000000000000beef'
  is: 0x
  says: an admin key can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: norevoke
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xd547741f2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca4000000000000000000000000031446ab4476c988dc869874d4acab4ed5ca83498'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000beefdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  says: removing a signer needs the ADMIN role
  for:
  - evidence-2
- id: ew
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  from: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  data: '0x551512de000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: an admin key can move tokens out without a signature
  for:
  - evidence-2
- id: sigcode1
  code: '0x0217b6bd1b6d031b94aebc2ebeb9d65f794ebd56'
  is: empty
  says: this signer has no code at the block
  for:
  - justification
- id: sigcode2
  code: '0x31446ab4476c988dc869874d4acab4ed5ca83498'
  is: empty
  says: this signer has no code at the block
  for:
  - justification
- id: sigcode3
  code: '0x694f07848c94ced426395cae8e532ec90ddbb9b3'
  is: empty
  says: this signer has no code at the block
  for:
  - justification
- id: paused
  call: '0x0de14ef787d5af1016a1936ab150eef735a4865f'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0de14ef7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault (EIP-712 name binance alpha vault): withdrawals and withdraw-and-swap pay out
    only with an ECDSA signature (OpenZeppelin 5.x errors, all gas, no ERC-1271) from one of three stored SIGNER
    keys, all without code; any of the four ADMIN keys can replace a signer with grantRole/revokeRole and can move
    tokens out with emergencyWithdraw. LOW -> INFORMATIONAL PQ-17, candidate on bytecode evidence; idle but not
    paused. Holds 29.5 USDT. Project and whose left empty. The refuter agrees; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the single ECDSA check against the signer role, the three signers without code, the admins able to grant and revoke the role. PQ-17 INFORMATIONAL fits; the card stays a candidate on bytecode evidence."
  claims: "696f04237c979d378a8d908f70620cfd973238b7a7ba334a29bc2418ebabde12"
related: []
---

## What happens

This vault, not paused, pays out withdrawals on an ECDSA signature from one of three signer keys, sent by one of 46 approved callers. It has no other signature check, so a signer whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xefb6c460dc0f27ca8cd3fcea0774de177b539552#code) refuses a signature from any key outside the signer set, and the code has no ERC-1271 check.
- [Four admin keys](https://etherscan.io/address/0x0de14ef787d5af1016a1936ab150eef735a4865f#readProxyContract) can add and remove signers, and can move tokens out with emergencyWithdraw.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code at 0xefb6c460. withdraw (selector 0xe78099b4) and a swap function (0x8f9fa5db) are gated to holders of role 0x39ba2c7e (46 members, including 0xb7fb397c), check a deadline and a nonce bitmap, build an EIP-712 digest (domain name 'binance alpha vault', version 0.2.0), recover the signer with OpenZeppelin ECDSA (5.x custom errors ECDSAInvalidSignature and ECDSAInvalidSignatureLength; the precompile is called with all gas), and require the recovered address to hold role keccak256('SIGNER') (0x2aeb38be); otherwise they revert with error 0xd855c4f4 naming the recovered address. Both functions reach the same role lookup (code offsets 0x1664 and 0x1d44). grantRole and revokeRole require role keccak256('ADMIN'), held by four EOAs; emergencyWithdraw has the same gate and moves tokens without any signature. The vault is not paused. Nobody called it in the 90 days to the block; the last recoveries in the study's table are in June 2025 (block 22,679,749), and any approved caller can use the signed paths again with a fresh signer approval. The three signers hold no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation; recovery is OpenZeppelin ECDSA only, not SignatureChecker.
- Ruled out: a fixed gas amount for the recovery: the precompile is called with GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the signers being contracts already: all three have empty code at the block.
- Ruled out: a locked-funds impact: emergencyWithdraw by an ADMIN key moves tokens without a signature (simulated from 0xee7b429e at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
