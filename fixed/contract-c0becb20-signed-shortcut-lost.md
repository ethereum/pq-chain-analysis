---
id: contract-c0becb20-signed-shortcut-lost
format: 2
title: TXAD holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only signed approvals and delegation, and only by moving to real code; approve and
  delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  code: bytecode
  code_url: https://etherscan.io/address/0xc0becb204ee2fd2f2042446a90202f69abe200b5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  stop working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
- id: dbs-sel
  selector: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegateBySig function
  for:
  - action
  - evidence-1
  - justification
- id: no-1271
  selector: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: no-pause
  selector: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: ec-call
  bytecode: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  has: 600060018787878760405160008152602001604052604051611dd39493929190612fb2565b6020604051602081039080840390855afa
  says: the recover routine calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-err
  bytecode: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: the code carries the ERC20Permit invalid signature error text
  for:
  - evidence-1
- id: permit-ok
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c96f558107f63d59f5d10d0ed6985c1db716bebeed7b504dcf7be18f24d0439b3410aae9c62d9e2354cc8fec4d667251351f7498e245bcf662e084b47490eaeb0'
  is: 0x
  says: a permit signed by the named owner is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  data: '0xd505accf00000000000000000000000022222222222222222222222222222222222222220000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c96f558107f63d59f5d10d0ed6985c1db716bebeed7b504dcf7be18f24d0439b3410aae9c62d9e2354cc8fec4d667251351f7498e245bcf662e084b47490eaeb0'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature under another owner reverts: the recovered address must be the owner'
  for:
  - evidence-2
  - what
- id: dbs-ok
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd07b18645e1c555dfea08391c33c344b1a7acf2c6b15571f49029d5549ccf4e91bb9f485061124a711003bf3fd8ec98c6310e4d26ab3fcbbd45893640df9efee'
  is: 0x
  says: a delegateBySig signed by a holder with nonce 0 is accepted at the block
  for:
  - what
- id: dbs-wrong
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd07b18645e1c555dfea08391c33c344b1a7acf2c6b15571f49029d5549ccf4e91bb9f485061124a711003bf3fd8ec98c6310e4d26ab3fcbbd45893640df9efee'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: changing the signed nonce makes another address recover, whose nonce does not match
  for:
  - what
- id: approve-direct
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: the holder approves the same spender by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  data: '0x5c19a95c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: the holder delegates to the same address by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: name
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: name()(string)
  is: TXAD
  says: the token calls itself TXAD
  for:
  - what
- id: mint-closed
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: mint(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xd0cd08f36b3163d5af37343cf9293acdbcb0031a'
  reverts_with: ALREADY_MINTED
  says: the manager cannot mint again at the block
  for:
  - notes
- id: code
  code: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  is: contract
  bytes: 15342
  says: the address runs 15,342 bytes of its own code
  for:
  - notes
- id: impl-slot
  storage: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  is: '0'
  says: the token holds no ETH at the block
  for:
  - notes
- id: self-bal
  call: '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0becb204ee2fd2f2042446a90202f69abe200b5'
  is: '0'
  says: the token holds none of its own token
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c0becb20, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified TXAD voting token, a copy of 0xf490d4ea''s code differing only in per-deployment values,
    judged from bytecode: permit and delegateBySig accept only ECDSA signatures, no ERC-1271; a holder whose account
    takes real code loses both and keeps approve and delegate. INFORMATIONAL PQ-19 candidate; live (only deadlines
    and nonces guard them). Refuter agreed; Etherscan-based holdings lines were cut before refuting.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/dbs-ok accept and permit-wrong/dbs-wrong revert at the block, no 1271 or pause selector, approve and delegate succeed directly: a live PQ-19 shortcut"
  claims: "e08f5ad17f61b5332b579989fcf3eb92f93517225a664955472987c03451417e"
related: []
---

## What happens

TXAD is a voting token whose permit and delegateBySig trust the address an ECDSA signature recovers; no ERC-1271. Both are live: only deadlines and nonces guard them; no pause. A holder whose account takes real code loses both; approve and delegate remain, and EIP-7702 delegations still sign.

## Evidence

- [The code](https://etherscan.io/address/0xc0becb204ee2fd2f2042446a90202f69abe200b5#code) is unverified; permit and delegateBySig recover the signer with the ecrecover precompile and ask no ERC-1271.
- [At the block](https://etherscan.io/address/0xc0becb204ee2fd2f2042446a90202f69abe200b5#code) a valid permit is accepted and the same signature for another owner reverts.
- [The code](https://etherscan.io/address/0xc0becb204ee2fd2f2042446a90202f69abe200b5#code) lets a holder call approve and delegate directly, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (15,342 bytes, no delegatecall). It is the TXAD token code also at 0xf490d4ea, differing only in immutables (this address, its domain separator, the mint amount). It carries the OpenZeppelin ERC20Permit and ERC20Votes error texts. permit and delegateBySig build EIP-712 digests and pass them to one recover routine that calls the precompile at 0x01 with all remaining gas. permit requires the recovered address to equal the owner argument, else 'ERC20Permit: invalid signature', and sets that owner's allowance; delegateBySig takes the recovered address as delegator and requires its nonce, else 'ERC20Votes: invalid nonce'. Guards are only the deadline and the per-holder nonce; there is no pause selector and no owner gate on either. approve and delegate act for the caller. mint(address) is gated on a constant manager and reverts ALREADY_MINTED at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount: the precompile gets all remaining gas, so nothing fails at activation with nobody migrating; the dossier lists no replay for this address.
- Ruled out: a closed or dormant path: a valid permit and a valid delegateBySig are accepted at the block, and no pause() selector is in the code.
- Ruled out: a missing direct path: approve and delegate from the same address succeed at the block.
- Ruled out: a proxy: the address runs 15,342 bytes of its own code and the EIP-1967 implementation slot is empty.
- Ruled out: a second mint: mint from the manager reverts with ALREADY_MINTED at the block.
- Ruled out: holdings: no ETH and none of its own token at the block.
- Ruled out: another address (0xf490d4ea) runs the same code with its own state; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
