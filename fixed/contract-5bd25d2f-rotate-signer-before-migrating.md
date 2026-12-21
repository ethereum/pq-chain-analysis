---
id: contract-5bd25d2f-rotate-signer-before-migrating
format: 2
title: Campaign claim signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the signer's account takes real code; a setter lets the key be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  code: bytecode
  code_url: https://etherscan.io/address/0x5bd25d2f4f26bc82a34de016d34612a28a0cd492#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 19573
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the manager replace the signer with updateGalaxySigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  has: 600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) to recover a signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: claim
  selector: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  fn: claim(uint256,address,uint256,uint256,bytes)
  says: the code has a claim function that takes a signature
  for:
  - what
- id: setter
  selector: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  fn: updateGalaxySigner(address)
  says: the code has a function that replaces the signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  fn: galaxy_signer()(address)
  is: '0xdAB6e377F66dD82FfDFC614BC2578779f8880332'
  says: the stored signer is 0xdAB6e377F66dD82FfDFC614BC2578779f8880332
  for:
  - action
  - justification
  - what
- id: slot
  storage: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  slot: '0x0'
  is: '0x0000000000000000000000dab6e377f66dd82ffdfc614bc2578779f888033200'
  says: slot 0 holds the signer address in its upper 20 bytes, next to the pause flag (0)
  for:
  - what
- id: signer-eoa
  code: '0xdab6e377f66dd82ffdfc614bc2578779f8880332'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: signer-nonce
  nonce: '0xdab6e377f66dd82ffdfc614bc2578779f8880332'
  is: 0
  says: the signer has never sent a transaction
  for:
  - what
- id: paused
  call: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: setter-gate
  bytecode: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  has: 6002546001600160a01b0316331461194857
  says: a function guard reads slot 2 and requires msg.sender to equal it
  for:
  - action
  - what
- id: manager
  call: '0x5bd25d2f4f26bc82a34de016d34612a28a0cd492'
  fn: manager()(address)
  is: '0x9d0E011738ff026Ae687C37D427e4d6869Cb1b9f'
  says: slot 2, the account allowed to replace the signer
  for:
  - action
  - what
- id: manager-eoa
  code: '0x9d0e011738ff026ae687c37d427e4d6869cb1b9f'
  is: empty
  says: the manager is a plain account
  for:
  - what
- id: manager-live
  nonce: '0x9d0e011738ff026ae687c37d427e4d6869cb1b9f'
  min: 392
  says: the manager has sent at least 392 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5bd25d2f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/action: the card omits that the contract is dormant (label Deprecated, 0 transactions
    in 90 days, last traced recovery at block 20,201,962 by the older signer 0x111a...) while the setter is callable
    by a live manager; a dormant restartable contract must state the dormancy; action: say that only the manager
    (0x9d0e...) can call updateGalaxySigner (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Galaxy claim contract (bytecode and decompile): recovers with all gas and compares to
    the stored signer, no ERC-1271 selector; signer is a plain account that never sent a transaction. The refuter
    objected that the card named neither who can replace the signer nor the dormancy: I added the manager checks
    (slot 2 holds a plain account with 392+ transactions, updateGalaxySigner is gated on it) to What happens and
    the action; the dormancy (0 calls in 90 days, last traced recovery at block 20,201,962 by the older signer)
    is in the header''s activity line and the reviewer notes, since no re-runnable check backs a sentence about
    it. Candidate INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all 12 checks ok: ecrecover with all gas, no 1271 selector, claim and updateGalaxySigner present, signer and manager plain accounts"
  claims: "b4296fef48c7ac9a2e9d908a8c45bff1e9ed5a9b4443f33d706869694b461a5e"
related: []
---

## What happens

This unverified contract accepts campaign claims signed with ECDSA by one stored signer. That signer is a plain account that never sent a transaction; a plain-account manager can replace it. If the signer takes real code, claims fail until it is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0x5bd25d2f4f26bc82a34de016d34612a28a0cd492#code) calls ecrecover with all its gas and has no ERC-1271 function.

## Reviewer notes

### Mechanism

claim, claimBatch and forge hash their arguments, recover the signer with the ecrecover precompile (static call forwarding all gas) and require it equals the address stored in the upper 20 bytes of slot 0 (galaxy_signer). updateGalaxySigner replaces that address; by the decompiler's reading only the manager may call it, which is not backed by a check here. The code never asks the signer through ERC-1271. Activity: 0 calls in the 90 days before the block, and the last traced recovery (block 20,201,962) recovered the older signer in slot 1, so the contract has been idle for a long time while a live manager (nonce above 392) can still change the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for ecrecover: the call forwards all gas (GAS opcode before the static call), so no fixed-gas issue.
- Ruled out: the 10.7 ETH held: the code forwards claim fees to the treasury manager and has no withdraw function, so it is not at stake here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
