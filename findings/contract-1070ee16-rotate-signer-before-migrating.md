---
id: contract-1070ee16-rotate-signer-before-migrating
format: 2
title: "Account accepts only a signer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A signer key fixed in code validates operations; if that account takes real code, signatures stop and the account locks."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1070ee167b3b0bfb461b458cbb9c51b806621ff5"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/6dc222e4937dcbadb44f2a521b65f8628cfbc3b8f0de83b94af8e2a168e8e1a5.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x1eecb804b4307a269df1e5066a20794f93dc7b81"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: no-vouch
action: "Deploy a replacement with a new owner key before the owner's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x1070ee167b3b0bfb461b458cbb9c51b806621ff5"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0x1070ee167b3b0bfb461b458cbb9c51b806621ff5"
  has: "1eecb804b4307a269df1e5066a20794f93dc7b81"
  says: "the runtime code carries the signer address 1eecb804b4307a269df1e5066a20794f93dc7b81"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x1070ee167b3b0bfb461b458cbb9c51b806621ff5"
  data: "0x8da5cb5b"
  is: "0x0000000000000000000000001eecb804b4307a269df1e5066a20794f93dc7b81"
  says: "owner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x1eecb804b4307a269df1e5066a20794f93dc7b81"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: dispatch
  bytecode: "0x1070ee167b3b0bfb461b458cbb9c51b806621ff5"
  has: "6319822f7c1461008457"
  says: "the dispatcher sends selector 0x19822f7c (validateUserOp) to offset 0x84"
  for: [notes]
- id: ecrecover-call
  bytecode: "0x1070ee167b3b0bfb461b458cbb9c51b806621ff5"
  has: "8201525f8080529060809060015afa"
  says: "a STATICCALL to the ecrecover precompile (address 1) ends at offset 0x4af"
  for: [notes]
- id: no-execute
  selector: "0x1070ee167b3b0bfb461b458cbb9c51b806621ff5"
  fn: "execute(address,uint256,bytes)"
  absent: true
  says: "the account has no execute function, so its owner has no direct way to act for it"
  for: [notes]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x19822f7c dispatches to 0x84; recovery STATICCALL to address 1 at 0x4af; key fixed in code, owner has no execute; owner key recovered, no-vouch pending #3673"
  claims: "2c18726e1009713ff9f802f39be5b7aec31f805dc8fafa6f5a2288a675495ca1"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key fixed in its code. If that owner's account takes real code, its signatures stop counting and the account can no longer move what it holds.

## Evidence

- [validateUserOp](code/6dc222e4937dcbadb44f2a521b65f8628cfbc3b8f0de83b94af8e2a168e8e1a5.sol) recovers the signature with ecrecover and compares it with the owner key fixed in the runtime code.
- owner() returns the fixed key [0x1eecb804b4307a269df1e5066a20794f93dc7b81](https://etherscan.io/address/0x1eecb804b4307a269df1e5066a20794f93dc7b81) at the block.
- [The owner account](https://etherscan.io/address/0x1eecb804b4307a269df1e5066a20794f93dc7b81) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with the owner key 0x1eecb804b4307a269df1e5066a20794f93dc7b81 embedded in the runtime code; owner() returns the same address. The code has no function that replaces this key. Under EIP-8151 the recovery returns no address once the owner's account has real code, so validation fails and the account cannot move what it holds. The signer is not the sender of the user operation, so a vouch from its account does not cover the check. In the bytecode, the dispatcher sends 0x19822f7c to offset 0x84, and the recovery is the STATICCALL to address 1 at offset 0x4af. The account has no execute function; the other functions it answers do nothing but return, so its owner has no direct call that acts for it.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and owner() returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-19: confirmed by a second reader (#3777); named the dispatch and recovery offsets; added that the account has no direct path for its owner.
