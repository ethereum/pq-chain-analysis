---
id: contract-7b269a70-rotate-signer-before-migrating
format: 2
title: Deal contract must name a new admin before its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Registration stops if the admin key moves to real code; the owner can name another admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b269a70207f38c70ec096603fdb3470b8168d7a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 14
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a new admin with setAdmin before the owner's account, today an admin, moves to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  has: 60011515600260008373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1615151461133957600080fd
  says: right after the ecrecover call, the recovered address must be true in the admins mapping (slot 2), else
    the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: bind
  bytecode: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  has: '600060023033876040516020018084'
  says: the signed message is built from this contract, the caller and the deadline argument
  for:
  - what
- id: regsel
  selector: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  fn: regUser(uint256,uint8,bytes32,bytes32)
  says: the registration function is in the runtime code
  for:
  - evidence-1
- id: setadmin
  bytecode: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  has: 5b6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610feb57600080fd5b80600260008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060006101000a81548160ff021916908315150217905550505056
  says: setAdmin requires the caller to be the owner (slot 0) and sets or clears an address in the admins mapping
  for:
  - action
  - justification
  - what
- id: owner
  storage: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  slot: '0x0'
  is: '0x0000000000000000000000006a6658b46ee4e31367c154891b650f74bf63146a'
  says: the owner is 0x6a6658b46ee4e31367c154891b650f74bf63146a
  for:
  - action
  - justification
  - what
- id: isadmin
  storage: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  slot: '0x77285f6336b4e7cc377a6d566440735a333045c5b5e4733c437c0790dc7d57a7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner's address is an admin
  for:
  - action
  - what
- id: eoa
  code: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
  is: empty
  says: the owner's account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x6a6658b46ee4e31367c154891b650f74bf63146a'
  is: 28
  says: the owner's account has sent transactions
  for:
  - notes
- id: final
  call: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  fn: isFinalized()(bool)
  is: true
  says: the deal is finalized
  for:
  - what
- id: profit
  bytecode: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  has: 5b600360019054906101000a900460ff16610bf257600080fd
  says: withdrawUserProfit first requires the finalized flag
  for:
  - what
- id: profitreg
  bytecode: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  has: 5b600660003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060000160009054906101000a900460ff168015610c9b5750600660003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060000160019054906101000a900460ff16155b610ca457600080fd
  says: withdrawUserProfit then requires the caller to be registered and not yet paid
  for:
  - what
- id: no1271
  selector: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 entry point in the code
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  is: 14401908
  says: the contract holds 14.40 USDC
  for:
  - notes
- id: tx
  tx: '0xe4af3030ade89e6f6c266e283ac4f170f3bf21374bf43434825b7e62f40198b6'
  to: '0x7b269a70207f38c70ec096603fdb3470b8168d7a'
  ok: true
  says: a regUser call to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b269a70, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified contract whose regUser registers a caller only when the signer recovered from its
    signature is in the admins list; no ERC-1271 path and no branch on whether the signer has code. The owner (an
    admin, an account with no code) names admins with the owner-only setAdmin. Registration is still open at the
    block (not finalized; 4 of 1,000 places taken), though unused since 2020; registered users are paid from the
    14.40 USDC it holds, which the owner can also sweep. Re-rated LOW to INFORMATIONAL (PQ-17): nothing breaks unless
    an admin''s account takes real code. Bytecode evidence, so the card stays a candidate; other admins and whose
    the USDC is stay open. Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: regUser (0x1046) checks slot 7 < 1000 (4 at the block), origin, unregistered caller and deadline, then admins[ecrecover] (rec); owner-only setAdmin and a live owner admin read as stated"
  claims: "e3c70113ee2f737cb364bf17ce3c68e48b26d76cc88cdba9b5b31eb7b5df84dc"
related: []
---

## What happens

This finalized deal registers a caller, who can then claim a profit share, on an ECDSA signature from an admin. The owner is an admin. If its account moves to real code, its signatures stop counting until the owner names another admin; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x7b269a70207f38c70ec096603fdb3470b8168d7a#code) recovers the signer of each registration and reverts unless that address is an admin.
- A [registration](https://etherscan.io/tx/0xe4af3030ade89e6f6c266e283ac4f170f3bf21374bf43434825b7e62f40198b6) that called this contract with a signature succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. regUser (selector 0x55c5fd39, body at 0x1046) requires fewer than 1,000 registrations (slot 7, now 4), tx.origin == msg.sender, the caller not yet registered and a deadline argument above block.timestamp. It hashes (this, caller, deadline), recovers the signer with ecrecover (precompile called with all gas) and requires admins[signer] (mapping at slot 2) to be true, then marks the caller registered. There is no deal-open or finalized guard on this path. setAdmin (0x4b0bddd2, body at 0x0f92) is owner-only (slot 0) and writes admins[addr]. The owner (slot 0) is 0x6a6658b46ee4e31367c154891b650f74bf63146a, an account with no code and nonce 28; admins[owner] is true. withdrawUserProfit (body at 0x0bd9) requires isFinalized, a registered caller that has not withdrawn, and then pays through the dfFinance contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: the selector 0x1626ba7e is absent and the recovery result goes straight to the admins lookup.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the change does not break it by itself.
- Ruled out: a closed path: regUser has no open or finalized guard, 4 of 1,000 places are used, and the owner is a live account that can call setAdmin.
- Ruled out: an owner sweep exists: withdrawAll (0x6568a279, body at 0x13fb) is owner-only; the contract holds 14.40 USDC.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
