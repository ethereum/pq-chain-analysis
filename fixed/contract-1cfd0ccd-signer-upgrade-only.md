---
id: contract-1cfd0ccd-signer-upgrade-only
format: 2
title: A two-owner wallet locks its ETH if an owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; the owners can move the ETH out before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cfd0ccd30e85eea9f7844897d5c187f793ad088'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cfd0ccd30e85eea9f7844897d5c187f793ad088#code
  proxy_of: '0x12194a21bca6ec9504a85ed0a27c736b27980fff'
  copies: 55
  family: efcfa5df0053480c83526db20725be96
value:
  usd: 1009
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the ETH out with a signed execute before either owner's account takes real code.
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0x1cfd0ccd30e85eea9f7844897d5c187f793ad088'
  has: 6001600160a01b03600054163660008037600080366000845af4
  says: the proxy delegates every call to the address in slot 0 and has no other code
  for:
  - proxy_of
  - what
- id: slot0
  storage: '0x1cfd0ccd30e85eea9f7844897d5c187f793ad088'
  slot: '0x0'
  is: '0x00000000000000000000000012194a21bca6ec9504a85ed0a27c736b27980fff'
  says: slot 0 points at the wallet implementation
  for:
  - proxy_of
  - what
- id: dispatch
  bytecode: '0x12194a21bca6ec9504a85ed0a27c736b27980fff'
  has: 6358cb5e5a
  says: the signed function 0x58cb5e5a (an execute taking address, value, data, operation and signatures) is in
    the dispatcher
  for:
  - evidence-2
  - what
- id: execsel
  selector: '0x12194a21bca6ec9504a85ed0a27c736b27980fff'
  fn: getOwners()
  says: getOwners lists the owners
  for:
  - action
- id: setup
  bytecode: '0x12194a21bca6ec9504a85ed0a27c736b27980fff'
  has: 436f6e747261637420686173206265656e20736574207570206265666f7265
  says: setup reverts once run, so the owner set is written once
  for:
  - evidence-2
  - justification
  - what
- id: order
  bytecode: '0x12194a21bca6ec9504a85ed0a27c736b27980fff'
  has: 5369676e657273206e6f7420696e20616c7068616e756d65726963206f726465
  says: signers must be given in ascending order and matched to owners
  for:
  - what
- id: ecrec
  bytecode: '0x12194a21bca6ec9504a85ed0a27c736b27980fff'
  has: 6020604051602081039080840390855afa
  says: signatures are recovered by a staticcall that forwards all gas
  for:
  - justification
  - what
- id: dcall
  bytecode: '0x12194a21bca6ec9504a85ed0a27c736b27980fff'
  has: 6578656375746544656c656761746543616c6c206661696c6564
  says: a signed execute can run a delegate call in the wallet's storage
  for:
  - action
  - justification
- id: own0
  storage: '0x1cfd0ccd30e85eea9f7844897d5c187f793ad088'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5ace'
  is: '0x0000000000000000000000004379feebe7546f00b2d445712ff2c34ac961b4c1'
  says: first owner
  for:
  - what
  - whose
- id: own1
  storage: '0x1cfd0ccd30e85eea9f7844897d5c187f793ad088'
  slot: '0x405787fa12a823e0f2b7631cc41b3ba8828b3321ca811111fa75cd3aa3bb5acf'
  is: '0x000000000000000000000000f3f722f6ca6026fb7cc9b63523bbc6a73d3aad39'
  says: second owner
  for:
  - what
  - whose
- id: n0
  code: '0x4379feebe7546f00b2d445712ff2c34ac961b4c1'
  is: empty
  says: the first owner is a plain account
  for:
  - notes
- id: n1
  nonce: '0xf3f722f6ca6026fb7cc9b63523bbc6a73d3aad39'
  is: 71
  says: the second owner is a live account
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cfd0ccd30e85eea9f7844897d5c187f793ad088'
  is: '559302813291286721'
  says: the wallet holds 0.559 ETH
  for:
  - what
  - whose
- id: tx
  tx: '0x019320d5629a61f5e3421dbe93abbc2d37bfd1848472ec2bccb4e88f1eb6a5f5'
  to: '0x1cfd0ccd30e85eea9f7844897d5c187f793ad088'
  ok: true
  says: a signed execute succeeded
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1cfd0ccd, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified two-owner wallet (0.559 ETH): execute needs both owners'' ECDSA signatures (2-of-2,
    read by the refuter from the disassembly); neither owner approves by calling; owners fixed. Locks once either
    owner takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose if one migrates; an owner sends execute itself (no caller gate: the implementation has no CALLER opcode, per the card's bytecode reading) and calls the migrated owner's wallet first to vouch for its signature, which execute recovers with all gas (card checks dispatch, order, ecrec) and matches against the stored owners; no 2,300-gas exit is involved."
related: []
---

## What happens

This wallet holds 0.559 ETH and runs a fixed two-owner code that recovers each signature with ECDSA and checks it against its stored owners. No function replaces the owners. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [A signed execute](https://etherscan.io/tx/0x019320d5629a61f5e3421dbe93abbc2d37bfd1848472ec2bccb4e88f1eb6a5f5) recovered both owners and succeeded.
- [The wallet's code](https://etherscan.io/address/0x12194a21bca6ec9504a85ed0a27c736b27980fff#code) has a once-only setup, a signed execute, getOwners and a hash view, and no owner setter.

## Reviewer notes

### Mechanism

The address is a 102-byte proxy that delegates every call to the address in storage slot 0 (0x12194a21…), and has no code to change that slot. The implementation exposes setup(address[]) (reverts 'Contract has been set up before' once run), execute(address,uint256,bytes,uint8,bytes[]), getOwners() and getTransactionHash(). execute recovers each signature by a staticcall to the precompile with all gas, requires the signers in ascending order and matched against the owner array at slot 2 (two EOAs). The uint8 operation lets a signed execute run a delegate call ('executeDelegateCall failed'), which could rewrite slot 0 or the owner array: the only way to replace a signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 55 addresses run this code.
- Ruled out: a direct-call path for owners: the implementation has no CALLER opcode outside its metadata, so only signatures count.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS.

### Questions

- How many of the two owners must sign an execute (all owners, or a threshold)? The bytecode loops over the owner array at slot 2; no threshold slot was found, so it is presumed both, which would lock the ETH when either owner takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
