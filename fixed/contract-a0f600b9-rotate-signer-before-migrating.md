---
id: contract-a0f600b9-rotate-signer-before-migrating
format: 2
title: Stablecoin sale stops taking deposits if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Deposits stop only if the signer key moves to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  code: bytecode
  code_url: https://etherscan.io/address/0xa0f600b9f88637678a19ddb803e482048d1ae198#code
  copies: 2
  family: a038ef58a33d3eb935a2f3f5fb7d4179
  upgradeable: 'no'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: zero-revert
  bytecode: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'a recovery that returns the zero address reverts with ''ECDSA: invalid signature'''
  for:
  - what
- id: role-slot
  bytecode: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  has: 7f059f08e7d7ba1c82eddc57afae67f80df851baf38a099607a779825038c3ce5b
  says: the deposit reads the member mapping of SIGNER_ROLE (keccak of the role and slot 0) for the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: sale-revert
  bytecode: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  has: 53616c653a20496e76616c6964207369676e6174757265
  says: 'the deposit reverts with ''Sale: Invalid signature'' when the recovered address lacks the role'
  for:
  - evidence-1
- id: no1271
  bytecode: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer-member
  call: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x3a4d4288f590e487761c7dc910288ffe5df90ff8'
  says: the key that holds the signer role
  for:
  - what
- id: signer-count
  call: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '1'
  says: one key holds the signer role
  for:
  - what
- id: admin-member
  call: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x6471ec553527eaec9b717dd8b6ca3cef6596e2cb'
  says: the holder of the default admin role
  for:
  - action
  - justification
- id: role-admin
  call: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - justification
- id: admin-eoa
  nonce: '0x6471ec553527eaec9b717dd8b6ca3cef6596e2cb'
  min: 1
  says: the admin key has sent transactions
  for:
  - action
- id: grant
  selector: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - justification
- id: revoke
  selector: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole
  for:
  - action
- id: live
  call: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: isLive()(bool)
  is: 'true'
  says: the sale is live at the block
  for:
  - what
- id: participants
  call: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  fn: getParticipantsNumber()(uint256)
  is: '1'
  says: one participant has deposited
  for:
  - what
- id: deposit-tx
  tx: '0xec8995d107fb47e6b68ece06ef78708e61c3cc0219e5788ee2baa4bb264d88c3'
  to: '0xa0f600b9f88637678a19ddb803e482048d1ae198'
  ok: true
  says: a signed deposit to this sale succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a0f600b9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified stablecoin sale: deposits recover the signer with ECDSA and require SIGNER_ROLE,
    held by one key; the admin, a live EOA, can replace it with grantRole/revokeRole. Deposits are open (a fake-signature
    call fails only on the signature): migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Bytecode
    evidence, a candidate; the refuter agreed. verify_card rejected the date ''June 2021'' on the one deposit (its
    block is from 2021-07-05): the reader removed the date from evidence-2 and the deposit-tx check and resubmitted
    (accepted).'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has ecrecover, SIGNER_ROLE member slot and 'Sale: Invalid signature', no 1271; one signer, live EOA admin with grant/revokeRole; cited tx is a successful 0xb8a015c2 deposit"
  claims: "f226751ee1bc579c9a237de874709246f9398f638d446f7d29f68ac352021dec"
related: []
---

## What happens

This stablecoin sale takes a deposit only with an ECDSA signature from a key holding its signer role; one key holds it. If that key's account moves to real code, deposits fail; an EIP-7702 delegation keeps working. The sale is live and has one participant.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa0f600b9f88637678a19ddb803e482048d1ae198#code): the deposit recovers the signer with ECDSA and reverts "Sale: Invalid signature" unless it holds the signer role.
- [The one deposit](https://etherscan.io/tx/0xec8995d107fb47e6b68ece06ef78708e61c3cc0219e5788ee2baa4bb264d88c3) went through with a signature the sale accepted.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xb8a015c2 (participant, token, amount, deadline, nonce, v, r, s) checks isLive ('Sale is not active'), participant == caller ('Incorrect participant'), a supported stablecoin, amount > 0, an unused nonce and the deadline, hashes an EIP-712 message, recovers it through an OpenZeppelin-style ECDSA.recover (staticcall to precompile 1 with all gas; a zero result reverts 'ECDSA: invalid signature'), then reads _roles[SIGNER_ROLE].members[recovered] (slot 0x059f08e7..., = keccak(SIGNER_ROLE, 0)) and reverts 'Sale: Invalid signature' if unset, then pulls the stablecoin with transferFrom. SIGNER_ROLE has one member, 0x3a4d4288..., which has never sent a transaction (nonce 0) and has no code. Its role admin is DEFAULT_ADMIN_ROLE, held by one EOA 0x6471ec55... (nonce 230), also the beneficiary, which can grantRole and revokeRole.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector constant.
- Ruled out: a deposit without a signature: no other selector of the code records a participant; the deposit path always goes through the role check.
- Ruled out: a closed path: isLive() is true at the block and the admin is a live EOA.
- Ruled out: a break by itself: the recovery forwards all gas, so the higher price breaks nothing with nobody migrating; no replays are listed.
- Ruled out: the second address running this code is a copy with its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
