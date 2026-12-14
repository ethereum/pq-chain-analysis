---
id: contract-2b7d6852-rotate-signer-before-migrating
format: 2
title: Vault's signing key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one signer key moves to real code; the default admin can replace that key today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  code: bytecode
  code_url: https://etherscan.io/address/0x2b7d68526fc9b5b11481c73c85670fc00a5c7503#code
  copies: 2
  family: 977d1a48231f11a21ab079e5dacf04de
  upgradeable: 'no'
  admin: '0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer account moves to real code.
evidence_level: bytecode
checks:
- id: valid-sig
  bytecode: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  has: 5b6110167fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f708361184f565b61102d57506001600160e01b03199150610de59050565b50630b135d3f60e11b
  says: the code checks the recovered address against the signer role and returns 0x1626ba7e only when it holds
    the role, else 0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  has: 8790526080810186905260019060a0016020604051602081039080840390855afa
  says: the code calls precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sig-length
  bytecode: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  has: 5b5f805f83516041036123c057
  says: the code branches on a signature length of exactly 65 bytes
  for:
  - what
- id: erc1271-sel
  selector: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - notes
- id: one-signer
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: the signer role has one member
  for:
  - justification
  - what
- id: signer-holds
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x71ee594280e058006a33e9b25b31ce3abf91a7d0'
  says: the signer role's member is 0x71ee594280e058006a33e9b25b31ce3abf91a7d0
  for:
  - what
- id: signer-no-code
  code: '0x71ee594280e058006a33e9b25b31ce3abf91a7d0'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: role-admin
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - evidence-2
- id: admin
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  fn: defaultAdmin()(address)
  is: '0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029'
  says: the default admin is 0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029
  for:
  - action
  - evidence-2
- id: grant-today
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029'
  is: 0x
  says: grantRole of the signer role to a new address succeeds when the default admin calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-today
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7000000000000000000000000071ee594280e058006a33e9b25b31ce3abf91a7d0'
  from: '0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029'
  is: 0x
  says: revokeRole of the signer role from the current signer succeeds when the default admin calls it
  for:
  - action
  - evidence-2
  - justification
- id: grant-refused
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x71ee594280e058006a33e9b25b31ce3abf91a7d0'
  reverts_with: '0xe2517d3f'
  says: grantRole reverts when the signer itself calls it
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  is: 0
  says: the address holds no WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  is: 0
  says: the address holds no USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  is: 0
  says: the address holds no USDT
  for:
  - what
- id: permit2
  call: '0x2b7d68526fc9b5b11481c73c85670fc00a5c7503'
  fn: PERMIT2()(address)
  is: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  says: the vault's PERMIT2() returns 0x000000000022d473030f116ddee9f6b43ac78ba3
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b7d6852, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card does not say whose signature checks the vault answers; it should name Permit2
    0x000000000022d473030f116ddee9f6b43ac78ba3 (the vault''s PERMIT2(), which asks contract signers through ERC-1271),
    so a reader sees that the vault''s Permit2 permits stop if the signer migrates unprepared (the card was edited
    after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: vault isValidSignature accepts one SIGNER_ROLE ECDSA
    key, which the admin can rotate; Permit2 relies on it. Refuter''s one objection (name Permit2) was fixed by
    the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "7a594149f79b4acd847f4e72b72cf6f5b3afc033b21301cceee4fd2fc235fc40"
related: []
---

## What happens

Permit2 0x000000000022d473030f116ddee9f6b43ac78ba3 permits fail if its ECDSA signer migrates. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The signer is set and the default admin can replace it. The vault holds no ETH, WETH, USDC or USDT.

## Evidence

- The [contract's code](https://etherscan.io/address/0x2b7d68526fc9b5b11481c73c85670fc00a5c7503#code) recovers the signer with ECDSA and returns the ERC-1271 answer only if it holds the signer role.
- The default admin [0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029](https://etherscan.io/address/0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029) can grant and revoke the signer role at the block.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (selector 0x1626ba7e, entry 0x0639, body at 0x0fae) calls the ECDSA library's tryRecover (0x2389), which requires a 65-byte signature, rejects high s values and calls precompile 0x01 with all remaining gas (STATICCALL at 0x3438). On a recovery error it returns 0xffffffff; otherwise it calls hasRole(SIGNER_ROLE = 0xe2f4eaae...5f70, signer) at 0x184f (role mapping in slot 0x0f) and returns 0x1626ba7e only when the recovered address holds the role. SIGNER_ROLE has one member, 0x71ee594280e058006a33e9b25b31ce3abf91a7d0, an account without code at the block, so one key is the fewest on the path. Its role admin is DEFAULT_ADMIN_ROLE, held by 0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029 (also owner()), an account without code, with no pending admin transfer. eth_call from that admin of grantRole(SIGNER_ROLE, 0x...dead) and revokeRole(SIGNER_ROLE, signer) both succeed at the block; grantRole from the signer reverts with AccessControlUnauthorizedAccount. MAX_ROLE_MEMBERS is 10, so a new key fits. The selectors and the jump targets were read from a disassembly of the code at the block, whose hash matches the dossier's (0x240b7037...8505).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: tryRecover requires exactly 65 bytes and the result is only matched by hasRole; no call to the signer is made on this path.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 0x01 forwards GAS, not a constant.
- Ruled out: a proxy: the tool reads no proxy and upgradeable no; the code holds the logic itself.
- Ruled out: a signature another party holds and the contract checks later: the vault only answers isValidSignature when asked; what callers do with that answer is in their own contracts, not here.
- Ruled out: the other copy of this code (one more address, per the study's data) is not named in the dossier and was not read; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
