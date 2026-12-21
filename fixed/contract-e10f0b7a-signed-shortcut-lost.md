---
id: contract-e10f0b7a-signed-shortcut-lost
format: 2
title: gwei.fun token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve by a direct call stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  code: bytecode
  code_url: https://etherscan.io/address/0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to use approve by a direct call, not permit, once their accounts take real code; the token
  has no owner to change it.
evidence_level: bytecode
checks:
- id: name
  call: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  fn: name()(string)
  is: gwei.fun
  says: the token's name on chain is gwei.fun
  for:
  - what
- id: permit-ok
  call: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c199a8fd2714b6a03cfb21ba4d3cadc6d1afea89027b06a8eee947b014565411e5b859a6cac8f99f638994975d671a0bc4651aaabf5979c565357878b7c575756'
  is: 0x
  says: permit succeeds at the block for a correct ECDSA signature of the named holder (a public test key)
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c199a8fd2714b6a03cfb21ba4d3cadc6d1afea89027b06a8eee947b014565411e5b859a6cac8f99f638994975d671a0bc4651aaabf5979c565357878b7c575756'
  reverts_with: '0x4b800e46000000000000000000000000f67a87c430f3b1d177ff6c21627952b77d73d502000000000000000000000000000000000000000000000000000000000000dead'
  says: permit reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner named
    in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  has: 60015afa
  says: the code recovers with a STATICCALL to the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  fn: approve(address,uint256)
  says: approve(address,uint256) is in the code, the direct call for the same act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-tx
  tx: '0xc833201167bb9d08cccec7a6d82400a83627a551ecdaf6d9b4a97b348914e850'
  to: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  ok: true
  says: a holder approved a spender by a direct call to approve
  for:
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - what
- id: no-pause
  selector: '0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e10f0b7a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified gwei.fun token, judged from bytecode and calls: permit accepts only an ECDSA signature
    recovering the named holder, no ERC-1271; a holder whose account takes real code loses permit and keeps approve.
    INFORMATIONAL PQ-19 candidate; live (no owner or pause). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-bad eth_calls, absent 1626ba7e/owner/paused selectors and approve tx 0xc833\u2026e850 (input 0x095ea7b3) settle the lost permit, live path and direct approve"
  claims: "8c6a0c8b2f1034c067a60283c6ec8572bedb40f344a28246adaf1c8c08e19fb5"
related: []
---

## What happens

The gwei.fun token's permit lets a holder approve a spender by ECDSA signature, accepted only if it recovers the named holder. It has no owner and no pause, so permit is live. A holder whose account takes real code loses permit (an EIP-7702 delegation keeps it); approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0xe10f0b7ada4ab68a92ca45028ecb06fdf8345b52#code) accepts the named holder's ECDSA signature, reverts when another address is recovered and never asks ERC-1271.
- The deployer [approved a spender by a direct call](https://etherscan.io/tx/0xc833201167bb9d08cccec7a6d82400a83627a551ecdaf6d9b4a97b348914e850).

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler's reading. permit (0xd505accf) checks the deadline, bumps the owner's nonce, builds the EIP-712 digest, recovers the signer with one STATICCALL to the ecrecover precompile forwarding all gas (PUSH1 1, GAS, STATICCALL), and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address is the owner named in the call; the ECDSA library errors (invalid signature, length, high s) are present. An eth_call at the block with a fresh test key's correct signature succeeds, and the same signature with another owner reverts with ERC2612InvalidSigner. approve (0x095ea7b3) sets the allowance for msg.sender directly. Guards on the signed path are per call only (deadline, nonce); no owner, pause or setter selector exists, and the code makes no other call, so nothing can close or reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent and the only external call in the code is the STATICCALL to the precompile.
- Ruled out: an owner or pause that could stop permit: owner() and paused() selectors are absent; the dispatcher has only ERC-20, permit, eip712Domain and metadata getters.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, not a constant.
- Ruled out: a rated issue: no replay is on record for this code and no other party holds a signature it acted on; permit is checked in the call that uses it.
- Ruled out: holdings: ETH and its own token balance are 0 at the block, and Etherscan lists no token received by the address up to the block (a lead only; the card makes no holdings claim).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
