---
id: contract-c92da6f2-rotate-signer-before-migrating
format: 2
title: Voucher-signed dividend updates stop if the signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  code: bytecode
  code_url: https://etherscan.io/address/0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Have the default admin grant a new signer key and revoke the old one before the signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: 60015afa
  says: the code's one ecrecover site calls the precompile at address 1 by STATICCALL with all remaining gas
  for:
  - evidence-1
  - what
- id: sigerr
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: 638baa579f
  says: the code pushes the InvalidSignature error selector and reverts where the recovery gives no address
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 isValidSignature selector is absent, so an account with real code gets no signature fallback
  for:
  - what
- id: no1271legacy
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - notes
- id: domain
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: 8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f
  says: the EIP-712 domain type hash is in the code
  for:
  - what
- id: selfaddr
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: 000000000000000000000000c92da6f229d1ebf1f3ec250ea77464b8daadcbc7
  says: the code pins the EIP-712 domain's verifying contract to this address
  for:
  - what
- id: domainname
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: 5257414469766964656e644469737472696275746f72
  says: the domain name string RWADividendDistributor is in the code
  for:
  - what
- id: signerrole
  bytecode: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  has: e2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the signer-role constant is in the code, next to the recovery and the InvalidSignature revert
  for:
  - what
- id: membercount
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: the signer role has exactly one member at the block
  for:
  - evidence-2
- id: member
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0xf3b54e6937e586c9f3f85c1968718e86e67bea59'
  says: the signer role's one member
  for:
  - evidence-2
- id: hasrole
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xf3b54e6937e586c9f3f85c1968718e86e67bea59'
  is: true
  says: hasRole is true for the signer-role member
  for:
  - what
- id: membercode
  code: '0xf3b54e6937e586c9f3f85c1968718e86e67bea59'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - evidence-2
- id: membernonce
  nonce: '0xf3b54e6937e586c9f3f85c1968718e86e67bea59'
  is: 0
  says: the signer key's account has never sent a transaction
  for:
  - evidence-2
- id: roleadmin
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is the default admin role
  for:
  - action
  - justification
- id: adminmember
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x5f55fd9f910976f4905cbc897e36f6b53b1e815b'
  says: the default admin role's one member, who can grant and revoke the signer role
  for:
  - action
  - justification
- id: adminnonce
  nonce: '0x5f55fd9f910976f4905cbc897e36f6b53b1e815b'
  min: 1
  says: the admin account has sent transactions (81)
  for:
  - action
  - justification
- id: grant
  selector: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: grantRole(bytes32,address)
  says: grantRole is in the code
  for:
  - action
  - justification
- id: revoke
  selector: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the code
  for:
  - action
  - justification
- id: expiredcall
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  data: '0xc9604cfb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee8050000000000000000000000000000000000000000000000000000000000000041aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x0819bdcd'
  says: a call to the signed function with a past timestamp reverts SignatureExpired, so the path is live and deadline-gated
  for:
  - evidence-3
- id: opgate
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  data: '0xdb1986337bd3a37c104832bc2ab4747155cc242795a4962b2b1a979ddde199bd5ab4a62556f03489edc81a3e90183b8e5c11df1fff7ea5e538d265a8767e04e252662f3200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000060000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee805000000000000000000000000ec5838915365e89b8ea4c8f1882c7b7d4b9ee80500000000000000000000000000000000000000000000000000038d7ea4c68000'
  reverts_with: '0xe2517d3f'
  says: the operator's bookkeeping call replayed from an address without the role reverts AccessControlUnauthorizedAccount
  for:
  - evidence-3
- id: usetx
  tx: '0x1154cac00f45db230f8090e98b86d24ad001af3d9662de51759d1775d04b9ec1'
  to: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  ok: true
  says: a real bookkeeping call to this address succeeded at block 26,433,777, inside the study's 90-day window
  for:
  - evidence-3
  - what
- id: notpaused
  call: '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c92da6f2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified voucher contract (bytecode evidence, card stays a candidate): the voucher path (selector
    0xc9604cfb) recovers its EIP-712 signature with the code''s single all-gas ecrecover site, reverts InvalidSignature
    on a zero recovery, and requires the recovered address to hold the SIGNER_ROLE constant (confirmed via the public
    getter, loaded in the same internal block) — correcting the old row''s ''minter role'' story. The role has one
    member (0xf3b54e69, codeless, never-transacting), replaceable by the live default admin (0x5f55fd9f, nonce 81)
    through grantRole/revokeRole. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — the path refuses once
    the signer key''s account takes real code (no ERC-1271 fallback; an EIP-7702 delegation keeps working), until
    the admin rotates the role. What the signed path releases on success is not established (record mappings plus
    one unnameable outside view call; 0 ETH; the 90-day calls were role-gated bookkeeping) — three open questions
    kept on the card. A real tx at block 26,433,777 succeeded (its replay reverts with OPERATOR_ROLE missing, a
    different gate). Author and refuter agree (26 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the code re-read shows one 60015afa ecrecover site, no ERC-1271 selector, one signer key with no code, a live admin with grant/revoke; slot 2 is zero so the one-shot marker is unset, path live."
  claims: "cd221bc0e536fd3a68ec51e7b1bd4d7f529b2d5ac81dcacb0f6e76164114c8cf"
related: []
---

## What happens

The dividend distributor is not paused and holds no ETH. One path takes an EIP-712 voucher and requires its signature to recover to its signer role. If the signer's account takes real code the recovery fails and the path stops until the key is replaced; an EIP-7702 delegation still recovers.

## Evidence

- [The code](https://etherscan.io/address/0xc92da6f229d1ebf1f3ec250ea77464b8daadcbc7#code) calls ecrecover with all gas and reverts InvalidSignature when the recovery gives no address.
- [The role member](https://etherscan.io/address/0xf3b54e6937e586c9f3f85c1968718e86e67bea59) holds the only signer key at the block; the account has no code and has never sent a transaction.
- [A bookkeeping call](https://etherscan.io/tx/0x1154cac00f45db230f8090e98b86d24ad001af3d9662de51759d1775d04b9ec1) succeeded in the study's window; replayed without the role it reverts AccessControlUnauthorizedAccount, and a voucher call past its deadline reverts SignatureExpired.

## Reviewer notes

### Mechanism

Function 0xc9604cfb, the only path that reaches the recovery, decodes a word, an address array and a bytes argument; a timestamp must not be past, else the SignatureExpired error (0x0819bdcd). The flow sets a one-shot marker (slot 2 becomes the constant 0x9b779b17...; a second run reverts 0x3ee5aeb5) and per-user bits at keccak(user,13). It builds the voucher digest: keccak of a struct type hash 0x404022e8... over five calldata words, inside the EIP-712 domain (name hash of 'RWADividendDistributor', version '1', chainId 1, this address). The signature is recovered by a STATICCALL to precompile 1 that forwards all gas; a recovery that returns nothing reverts InvalidSignature (0x8baa579f), and the same function then works with the signer-role constant 0xe2f4eaae... over the recovered address. The signer role's member set is enumerable storage at keccak(role,2): one member, 0xf3b54e69..., no code, no transactions. The role's admin is the default admin role (0x00), whose single member 0x5f55fd9f... has sent 81 transactions. After the role check the flow writes record mappings (slots 7, 8, 10, 11, 14), makes one outside view call and finishes. The functions the operator and the single member of a fourth role called in the study's window are gated by those roles, not by a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed 3,000-gas recovery: the code's single ecrecover site forwards all remaining gas (PUSH1 1; GAS; STATICCALL), so the change does not break the call by itself.
- Ruled out: ERC-1271 fallback: neither the final isValidSignature selector (0x1626ba7e) nor the legacy one (0x20c13b0b) appears in the runtime code.
- Ruled out: A signature gate on the recent calls: replaying 0xdb198633 and 0x8829fd39 from an address without the role reverts AccessControlUnauthorizedAccount; the signed path is a separate function.
- Ruled out: The old row's minter-role story: the code's roles are the signer role, an operator role, a fourth single-member role and the default admin; the signed path checks the signer role.
- Ruled out: A dead address: a real bookkeeping transaction landed at block 26,433,777, and paused() is false at the block.
- Ruled out: Other assets: only the ETH balance is checked (zero); the card makes no claim about tokens.
- Ruled out: An executed replay: the study's record has none for this code family, so the EIP-8151 failure is read from the code.

### Questions

- What the signed path releases on success: the settle helper reads an outside view and writes record mappings; whether funds move through it is not established.
- Earlier use of the signed path: the dossier covers the latest transactions only and shows no recovery by this address; older use needs logs.
- Who holds the signer key: the member account has never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
