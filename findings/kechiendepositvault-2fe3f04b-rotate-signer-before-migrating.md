---
id: kechiendepositvault-2fe3f04b-rotate-signer-before-migrating
format: 2
title: Deposit vault stops taking deposits if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  name: KechienDepositVault
  code: bytecode
  code_url: https://etherscan.io/address/0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 157
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account takes real code.
evidence_level: executed
checks:
- id: recover
  bytecode: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: role
  bytecode: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7082610f83565b611ff057604051638baa579f60e01b815260040160405180910390fd
  says: after recovery the code checks hasRole(SIGNER_ROLE, signer) and reverts with InvalidSignature() when it
    fails
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: signer
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x6a7a22116621e786b3a4b73309b1c637a363f59d'
  is: true
  says: the key recovered in real deposits holds the signer role
  for:
  - evidence-2
- id: replay-code
  replay: '0x6cb4ff3f2fe09bbc277f23d850bf7177ad9737524a5a953ffa47ef71e4501ac3'
  run: eip8151_signer_code
  ok: false
  says: the deposit reverts under EIP-8151 with real code at the signer
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0x6cb4ff3f2fe09bbc277f23d850bf7177ad9737524a5a953ffa47ef71e4501ac3'
  run: eip8151
  ok: true
  says: the deposit succeeds under EIP-8151 when nobody migrates
  for:
  - evidence-2
  - justification
- id: replay-delegated
  replay: '0x6cb4ff3f2fe09bbc277f23d850bf7177ad9737524a5a953ffa47ef71e4501ac3'
  run: eip8151_signer_delegated
  ok: true
  says: the deposit succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
- id: deposit-log
  logs: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  topic: '0xd52fc08162d44683b0395a2870056b7ee0b13ebb5fd2ed58c485e1f458616283'
  from: 26382632
  to: 26382632
  count: 1
  has: 96069227c93c91c917b536375cb23e6182c97db7
  says: the vault logs the deposit of the user who sent the replayed transaction
  for:
  - what
  - whose
- id: roleadmin
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
- id: admin
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: true
  says: 0x48a2…df4b holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: grant
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: 0x
  says: the admin can grant the signer role to another key (grantRole succeeds from it)
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: revoke
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  data: '0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f700000000000000000000000006a7a22116621e786b3a4b73309b1c637a363f59d'
  from: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: 0x
  says: the admin can revoke the current signer (revokeRole succeeds from it)
  for:
  - action
  - evidence-3
- id: name
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - KechienDepositVault
  - '3'
  - 1
  - '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract names itself KechienDepositVault in its EIP-712 domain
  for:
  - name
- id: custodian
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  fn: custodian()(address)
  is: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  says: the vault's fixed custodian is the same address that holds DEFAULT_ADMIN_ROLE
  for:
  - admin
- id: badsig-a
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  data: '0x10231e7b111111111111111111111111111111111111111111111111111111111111111100000000000000000000000096069227c93c91c917b536375cb23e6182c97db7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000003635c9adc5dea000004fa66222d6ee1b839fe91696c62f101f0461b3ac3120c7fa7f6c6ab8af0dfc8c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004121faf9857b27618e8a759e83b5d028dca9ac7469509e0626fd627b480dc7625514c6ab719ea0c71186d1894de79b3a86a5031a99dc69116e7b7fdeef75af62df1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x96069227c93c91c917b536375cb23e6182c97db7'
  reverts_with: '0x8baa579f'
  says: 'deposit function 0x10231e7b, given the real deposit''s quote with a new id and deadline, reverts with InvalidSignature:
    it checks the signer'
  for:
  - what
- id: badsig-b
  call: '0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c'
  data: '0x50779e6a111111111111111111111111111111111111111111111111111111111111111100000000000000000000000096069227c93c91c917b536375cb23e6182c97db7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000003635c9adc5dea000004fa66222d6ee1b839fe91696c62f101f0461b3ac3120c7fa7f6c6ab8af0dfc8c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000004121faf9857b27618e8a759e83b5d028dca9ac7469509e0626fd627b480dc7625514c6ab719ea0c71186d1894de79b3a86a5031a99dc69116e7b7fdeef75af62df1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x96069227c93c91c917b536375cb23e6182c97db7'
  reverts_with: '0x8baa579f'
  says: 'deposit function 0x50779e6a, given the real deposit''s quote with a new id and deadline, reverts with InvalidSignature:
    it checks the signer'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fe3f04b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: at least three entry points (0x10231e7b, 0x50779e6a and 0x33ab7a31) take a quote checked
    against the signer role; the card should not say ''Two'' but ''the vault''s signed-quote deposit functions''
    (the card was edited after this answer)'
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KechienDepositVault: deposits need a quote signed by the SIGNER_ROLE key; live admin can rotate it,
    so INFORMATIONAL PQ-17. Refuter objected that at least three deposit functions, not two, check the quote (0x33ab7a31
    too); reader reworded what-1 to ''the vault''s signed-quote deposit functions'' without a count; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers and checks hasRole(SIGNER_ROLE) with InvalidSignature revert; replay reverts with code at the signer; live admin 0x48a2 holds DEFAULT_ADMIN_ROLE and can grant/revoke"
  claims: "673757949363ad7935a8bd0ca83507daec5c26166d35f567e4782952a5981a39"
related: []
---

## What happens

The vault's signed-quote deposit functions take a quote signed by a key that holds its signer role, checked with ECDSA. If that key's account takes real code, these deposits revert until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x2fe3f04b0f2a0d0243b1d770e955c97307c91b0c#code) recovers the quote's signer with ECDSA and reverts with InvalidSignature unless it holds the signer role.
- A [real deposit](https://etherscan.io/tx/0x6cb4ff3f2fe09bbc277f23d850bf7177ad9737524a5a953ffa47ef71e4501ac3) reverts when replayed with real code at its signer, and succeeds under the change alone.
- The [admin](https://etherscan.io/address/0x48a2a023e10e921dc833c78bb1ab896b4e02df4b) holds the role that can grant and revoke the signer role.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from the runtime bytecode. Deposit functions 0x10231e7b (the replayed one) and 0x50779e6a build an EIP-712 digest, recover the signer with OpenZeppelin-style ECDSA (a STATICCALL to precompile 0x01 that forwards all gas, pc 0x2522-0x2538), then call hasRole(SIGNER_ROLE, signer) (pc 0x1faa-0x1fef) and revert with InvalidSignature() (0x8baa579f) when it is false. SIGNER_ROLE is keccak256("SIGNER_ROLE"); its admin role is DEFAULT_ADMIN_ROLE, held at the block by the EOA 0x48a2a023e10e921dc833c78bb1ab896b4e02df4b (nonce 1), which can grantRole and revokeRole (both simulated from it at the block without revert). In the replayed deposit the user pays 1,000 USDT to the treasury 0xd8afef8a…a566 and receives 1,000 KCN minted by 0x2e363d7e…fd14; the vault itself holds nothing. A third function, 0x1ed2937b, reverted with error 0xe1114971 before any signature check in every simulation tried, so the card does not speak of it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a break by the change alone: the eip8151 replay of the deposit succeeds; the recovery forwards all gas, so no fixed gas amount.
- Ruled out: a paused or closed path: paused() is false at the block and the signer 0x6a7a2211…f59d holds SIGNER_ROLE with no code.
- Ruled out: a renounced admin: the deployer 0x88f2d303…88b8 renounced DEFAULT_ADMIN_ROLE at block 26,147,186 after granting it to 0x48a2…df4b (logs of this address, blocks 26,147,139 to 26,147,186), which still holds it at the block.
- Ruled out: a rated signature finding: the quote is signed for a deposit the user is about to make, and nobody has acted on it before the check; a failing quote loses nobody's funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
