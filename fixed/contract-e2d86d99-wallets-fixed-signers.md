---
id: contract-e2d86d99-wallets-fixed-signers
format: 2
title: Wallet with five fixed owners locks 105.7 ETH if three move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; three owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  code: decompiled
  code_url: code/0x0bb2ccffbd3e6c485baafcd3a683c54409aade43fb040f074509c594a346eb72.sol
  copies: 8
  family: 78aa418aaa6b31296f2a9b18842eda95
  upgradeable: 'no'
value:
  usd: 190702
  basis: held
activity:
  txs_90d: 37
impact: funds-locked
action: Before a third owner moves its account to real code, have three owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  has: 60806040526004361061004e5760003560e01c8063025e7c271461005757806342cde4e814610094578063a0ab9653146100bf578063a0e67e2b146100e8578063affed0e01461011357610055565b3661005557005b00
  says: the dispatcher lists exactly five functions (owners, threshold, execute, getOwners, nonce); none sets owners
  for:
  - what
- id: execsel
  selector: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the only paying function
  for:
  - notes
- id: executor
  bytecode: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16148061021357
  says: execute compares msg.sender only with the executor argument
  for:
  - what
- id: ecrec
  bytecode: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  has: 6020604051602081039080840390855afa15801561035057
  says: each signature is recovered by a STATICCALL forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: order
  bytecode: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  has: 8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161180156103e057506003600082
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 3)
  for:
  - evidence-1
  - justification
  - what
- id: thr
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: getOwners()(address[])
  is:
  - '0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87'
  - '0x47b36bd35440bda74304dd6bb6055f64b7e415cc'
  - '0x9d082b0a170a56a7389b60a7ceb7dcd349578fae'
  - '0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8'
  - '0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4'
  says: the wallet has five owners
  for:
  - what
- id: nonce
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: nonce()(uint256)
  is: 8
  says: eight signed payouts have run
  for:
  - evidence-2
- id: payout
  tx: '0xfb264d019fe8c0497222a0713490f7b87539bfb8eabc6c09c4a9f228074e98d4'
  to: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  is: '105678083160000000000'
  says: the wallet holds 105.68 ETH
  for:
  - what
- id: no1271a
  selector: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: s0
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87'
  says: stored signer 0 at the block
  for:
  - action
- id: c0
  code: '0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87'
  is: empty
  says: signer 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n0
  nonce: '0x0659d84ed87a79ac9f9233d8c00e846c24fc8e87'
  is: 0
  says: signer 0 has sent 0 transactions
  for:
  - notes
- id: s1
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0x47b36bd35440bda74304dd6bb6055f64b7e415cc'
  says: stored signer 1 at the block
  for:
  - action
- id: c1
  code: '0x47b36bd35440bda74304dd6bb6055f64b7e415cc'
  is: empty
  says: signer 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n1
  nonce: '0x47b36bd35440bda74304dd6bb6055f64b7e415cc'
  is: 8
  says: signer 1 has sent 8 transactions
  for:
  - notes
- id: s2
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: owners(uint256)(address)
  args:
  - 2
  is: '0x9d082b0a170a56a7389b60a7ceb7dcd349578fae'
  says: stored signer 2 at the block
  for:
  - action
- id: c2
  code: '0x9d082b0a170a56a7389b60a7ceb7dcd349578fae'
  is: empty
  says: signer 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n2
  nonce: '0x9d082b0a170a56a7389b60a7ceb7dcd349578fae'
  is: 0
  says: signer 2 has sent 0 transactions
  for:
  - notes
- id: s3
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: owners(uint256)(address)
  args:
  - 3
  is: '0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8'
  says: stored signer 3 at the block
  for:
  - action
- id: c3
  code: '0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8'
  is: empty
  says: signer 3 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n3
  nonce: '0xef93db8abce8f46ad373d5a2a0f77219d8aa00b8'
  is: 0
  says: signer 3 has sent 0 transactions
  for:
  - notes
- id: s4
  call: '0xe2d86d998a497211648db0a18883e6b9d25d0400'
  fn: owners(uint256)(address)
  args:
  - 4
  is: '0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4'
  says: stored signer 4 at the block
  for:
  - action
- id: c4
  code: '0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4'
  is: empty
  says: signer 4 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n4
  nonce: '0xf2fedf7205dd6980e69bfad19de491b6e3e0e0a4'
  is: 3
  says: signer 4 has sent 3 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e2d86d99, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet: payouts need ECDSA signatures from 3 of 5 owners fixed at deployment (the
    dispatcher lists exactly five functions, none changes owners). The 105.68 ETH locks once three owners have real
    code. Re-rated HIGH to INFORMATIONAL, PQ-17. Candidate (bytecode). Refuter agreed with no objection, threshold
    checked against the code.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays out only when three of its five fixed owners sign with ECDSA; the caller never counts as an owner. An owner whose account takes real code can no longer sign; a delegation still works. Once three owners take real code, the 105.7 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xe2d86d998a497211648db0a18883e6b9d25d0400#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [A signed payout](https://etherscan.io/tx/0xfb264d019fe8c0497222a0713490f7b87539bfb8eabc6c09c4a9f228074e98d4) succeeded; the wallet has made eight, and its five owners hold no code.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout (EIP-712 domain in slot 0, nonce slot 1, threshold slot 2, isOwner mapping slot 3, owners array slot 4); read from the disassembly. The dispatcher has five functions: owners(uint256), threshold(), execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256), getOwners(), nonce(). execute requires the signature arrays to match, requires executor to be msg.sender or zero (a restriction on who sends, not an approval), hashes the MultiSigTransaction typed data with the nonce, then for each of threshold signatures calls precompile 1 by STATICCALL with all gas, and requires the recovered address to be greater than the previous one and flagged in isOwner. No function writes owners or threshold after deployment. Under EIP-8151 an owner whose account has real code recovers to nothing, so fewer than three valid owner signatures remain once three of the five owners have real code, and the ETH cannot leave.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: breaks by itself: the recovery is a STATICCALL to precompile 1 forwarding all remaining gas (5a fa), no fixed gas.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; it never replaces a signature.
- Ruled out: a way to replace owners or upgrade: the dispatcher has five functions and none sets owners or threshold; no delegatecall.
- Ruled out: owners already with code: all five owners are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
