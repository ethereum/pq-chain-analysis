---
id: contract-215e278c-rotate-signer-before-migrating
format: 2
title: 'Referral Claim: grant the signer role to a new key before real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the admin can grant the signer role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  code: decompiled
  code_url: code/0xa02bba1c55b12c90867f9e369396ab4d06996d5faf9ad5afb5ffe880c5b943ff.sol
  proxy_of: '0x1a1423ec086f0097fa322247c5c136cfd0a54355'
  copies: 2
  family: 804b95e3b9f8855cac1af231544b59b1
  upgradeable: 'yes'
value:
  usd: 104238
  whose: operator
  basis: held
activity:
  txs_90d: 3387
impact: liveness
action: Grant SIGNER_ROLE to a new key from the admin account and revoke the old one before the signer's account
  moves to real code.
evidence_level: executed
checks:
- id: impl
  storage: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001a1423ec086f0097fa322247c5c136cfd0a54355'
  says: the proxy runs implementation 0x1a1423ec
  for:
  - evidence-1
- id: name
  bytecode: '0x1a1423ec086f0097fa322247c5c136cfd0a54355'
  has: 526566657272616c20436c61696d
  says: the code's EIP-712 domain name is Referral Claim
  for:
  - what
- id: rec
  bytecode: '0x1a1423ec086f0097fa322247c5c136cfd0a54355'
  has: 60015afa1561115e57
  says: the signature is recovered by a static call to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: role
  bytecode: '0x1a1423ec086f0097fa322247c5c136cfd0a54355'
  has: 6001600160a01b031660009081527fed82e8858f919528fd86c81da277f0812ef4876fae8bc5251645af9640d3f49f60205260409020546117de9060ff16611ca456
  says: the recovered address is looked up among the SIGNER_ROLE members and must be one
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x1a1423ec086f0097fa322247c5c136cfd0a54355'
  has: 6d24b73b30b634b21039b4b3b732b960911b
  says: a non-member reverts with Invalid signer
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x1a1423ec086f0097fa322247c5c136cfd0a54355'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x1a1423ec086f0097fa322247c5c136cfd0a54355'
  has: 20c13b0b
  absent: true
  says: the implementation never asks the legacy isValidSignature
  for:
  - notes
- id: sr
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: the signer role id
  for:
  - what
- id: srcount
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '1'
  says: the signer role has one member
  for:
  - what
- id: srmember
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0'
  is: '0x403bbcd597cb3e55251fcd8cbb7eec6490af063c'
  says: the one signer key is 0x403bbcd5
  for:
  - evidence-2
  - what
- id: sg-code
  code: '0x403bbcd597cb3e55251fcd8cbb7eec6490af063c'
  is: empty
  says: the signer key is a plain account today
  for:
  - notes
- id: sg-nonce
  nonce: '0x403bbcd597cb3e55251fcd8cbb7eec6490af063c'
  is: 0
  says: the signer key has nonce 0; it signs off chain
  for:
  - notes
- id: roleadmin
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-3
- id: admcount
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the default admin role has one member
  for:
  - evidence-3
- id: adm
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  says: the default admin is 0x7a4a50b2
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: adm-code
  code: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  is: empty
  says: the admin is a plain account
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: adm-nonce
  nonce: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  is: 3
  says: the admin has nonce 3
  for:
  - action
  - evidence-3
- id: grant
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  is: 0x
  says: the admin can grant the signer role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000403bbcd597cb3e55251fcd8cbb7eec6490af063c'
  from: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  is: 0x
  says: the admin can revoke the signer role from the current key at the block
  for:
  - action
  - evidence-3
  - justification
- id: grant-other
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000'
  says: an account without the admin role cannot grant it
  for:
  - action
  - evidence-3
- id: paused
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused at the block
  for:
  - notes
- id: ew-eth
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  data: '0x6ff1c9bc0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  is: 0x
  says: the admin can withdraw the contract's ETH to itself without a signature
  for:
  - whose
- id: ew-usdc
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  data: '0x6ff1c9bc000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  is: 0x
  says: the admin can withdraw the contract's USDC to itself without a signature
  for:
  - whose
- id: ew-usdt
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  data: '0x6ff1c9bc000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  from: '0x7a4a50b24435de698ca3d432c019c906c1e010c3'
  reverts: true
  says: the admin's emergencyWithdraw reverts for USDT at the block
  for:
  - notes
- id: ew-other
  call: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  data: '0x6ff1c9bc0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x403bbcd597cb3e55251fcd8cbb7eec6490af063c'
  reverts_with: '0xe2517d3f000000000000000000000000403bbcd597cb3e55251fcd8cbb7eec6490af063c0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer key itself cannot withdraw
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  is: '35711337450000000072'
  says: the contract holds 35.71 ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  is: '20647092206'
  says: the contract holds 20,647.09 USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  is: '19004966628'
  says: the contract holds 19,004.96 USDC
  for:
  - what
- id: tx
  tx: '0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8'
  to: '0x215e278c44787dffd33b58311a0e9bb0657c1d8d'
  ok: true
  says: a real batch claim sent to this proxy succeeded
  for:
  - evidence-2
- id: rp-today
  replay: '0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8'
  run: today
  ok: true
  says: the batch claim passes today
  for:
  - evidence-2
- id: rp-8151
  replay: '0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 with nobody migrating
  for:
  - evidence-2
  - justification
- id: rp-code
  replay: '0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8'
  run: eip8151_signer_code
  ok: false
  says: it reverts with real code at the signer 0x403bbcd5
  for:
  - evidence-2
  - justification
  - what
- id: rp-deleg
  replay: '0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8'
  run: eip8151_signer_delegated
  ok: true
  says: it passes with an EIP-7702 delegation at the signer
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-215e278c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ''Referral Claim'' proxy (impl 0x1a14...4355). Both claim functions pay only when
    the ECDSA-recovered address holds SIGNER_ROLE (one member 0x403b...063c, no code); no caller check, no ERC-1271.
    The one default admin 0x7a4a...10c3 (live) can grant/revoke the role (simulated) and pause; pending claims can
    be re-signed, so PQ-17 not PQ-15. Replay passes under EIP-8151, fails with code at the signer, passes with a
    7702 delegation. Holds 35.71 ETH, 20,647.09 USDT, 19,004.96 USDC; whose operator. Re-rated LOW -> INFORMATIONAL
    PQ-17, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

This Referral Claim contract pays claims when its one SIGNER_ROLE key signs them with ECDSA. It holds 35.71 ETH, 20,647 USDT and 19,004 USDC. If that key's account takes real code, claims stop until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [Runtime code](https://etherscan.io/address/0x1a1423ec086f0097fa322247c5c136cfd0a54355#code) recovers the claim signer with ECDSA and reverts "Invalid signer" unless it holds SIGNER_ROLE.
- [A real batch claim](https://etherscan.io/tx/0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8) passes replayed under EIP-8151, reverts with real code at the signer and passes with a delegation.
- [The admin](https://etherscan.io/address/0x7a4a50b24435de698ca3d432c019c906c1e010c3), a plain account with nonce 3, can grant and revoke SIGNER_ROLE at the block.

## Reviewer notes

### Mechanism

Unverified; read from bytecode with the decompiler as a lead. The address is an ERC-1967 proxy of 0x1a1423ec086f0097fa322247c5c136cfd0a54355 (UUPS, upgradeToAndCall needs the default admin role). The EIP-712 domain name in the code is "Referral Claim". The claim functions 0x23f03c26 (one token) and 0xf92970eb (a batch) require not paused, non-zero user id, claim id, recipient and amount, a deadline in the future and an unused claim id, then rebuild the EIP-712 hash, recover the signer with OpenZeppelin ECDSA (static call to precompile 1 with all gas, pc 0x25e9), look the recovered address up in the members mapping of SIGNER_ROLE (slot 0xed82e885..., keccak of the role and the AccessControl storage base) and revert "Invalid signer" if it is not a member; then they pay the recipient from the contract's balance. SIGNER_ROLE has one member, 0x403bbcd597cb3e55251fcd8cbb7eec6490af063c, a plain account with nonce 0 that signs off chain. Its role admin is the default admin role, held by one plain account, 0x7a4a50b24435de698ca3d432c019c906c1e010c3, which can grantRole and revokeRole at the block. emergencyWithdraw (default admin only) sends the contract's ETH or a token balance to the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the implementation holds neither 0x1626ba7e nor 0x20c13b0b; the recovered signer is only looked up in the role.
- Ruled out: rechecked-later: claimants hold signed claims with a deadline, but the admin can revoke the signer role or withdraw the ETH and USDC without migrating, so migrating adds nothing; a migration notice.
- Ruled out: direct-path: no claim is paid without the signer's signature; emergencyWithdraw pays the admin, not a claimant; at the block it moves ETH and USDC but reverts for USDT.
- Ruled out: breaks-by-itself: the recovery gives the precompile all gas, and the replayed batch claim passes under EIP-8151 with nobody migrating.
- Ruled out: replay scope: the replayed transaction calls this proxy directly with the batch claim, whose only signature check is the signer's.
- Ruled out: key-state: the one SIGNER_ROLE member is the address the window's 267 recoveries returned; it is a plain account.
- Ruled out: copies: the row covers 2 addresses with this code; the dossier names no other copy and the family's value is all at this address. The implementation 0x1a1423ec086f0097fa322247c5c136cfd0a54355 is used through this proxy.
- Ruled out: old card rated LOW; a signer that must move its own account to real code is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
