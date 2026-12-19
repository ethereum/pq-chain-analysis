---
id: contract-c5c1e286-signed-shortcut-lost
format: 2
title: XXX token holders lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder that moves to real code; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  code: bytecode
  code_url: https://etherscan.io/address/0xc5c1e286437c631bc5505d26d7a0dc35caa9684e#code
  copies: 2
  family: 41b6500758cdb16ded76cc6e590f3efb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: deadline
  bytecode: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  has: 4285106102fc57
  says: permit jumps to a revert when the deadline is before the block time
  for:
  - what
- id: ecdsa
  bytecode: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  has: 60015afa156102b9575f51168481159182156102ae57
  says: permit staticcalls the ECDSA precompile with all gas and rejects a zero recovered address
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  has: 14159050845f61026f
  says: permit rejects a recovered address that differs from the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  selector: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: approve(address,uint256)
  says: the token has approve
  for:
  - action
  - evidence-2
  - what
- id: approve
  bytecode: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  has: 9060243590335f528452825f20
  says: approve writes the allowance under the caller's own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-owner
  selector: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: create
  tx: '0x80ffe0309e19f4bc34e004e100596828ce00a4d64e1191d4138cf9af15902a92'
  ok: true
  says: the deployer created the token in this transaction
  for:
  - evidence-3
- id: supply
  call: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: totalSupply()(uint256)
  args: []
  is: '2000000000000000000000000'
  says: the supply is 2,000,000 XXX
  for:
  - evidence-3
- id: holder
  call: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x885c1bf1a0a197c284751bc96a2ffb3a5ef9a5bf'
  is: '2000000000000000000000000'
  says: the deployer holds the whole supply
  for:
  - evidence-3
- id: holder-code
  code: '0x885c1bf1a0a197c284751bc96a2ffb3a5ef9a5bf'
  is: empty
  says: the deployer's account has no code
  for:
  - evidence-3
- id: holder-nonce
  call: '0xc5c1e286437c631bc5505d26d7a0dc35caa9684e'
  fn: nonces(address)(uint256)
  args:
  - '0x885c1bf1a0a197c284751bc96a2ffb3a5ef9a5bf'
  is: '0'
  says: the deployer has never used permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5c1e286, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified XXX token, judged from bytecode: permit checks only ECDSA, no ERC-1271 or code-size branch;
    a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live (no
    pause or owner). The deployer holds all 2,000,000 XXX and has never used permit. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit recovers via precompile 1, requires signer == owner, no 1271 selector, no pause/owner; approve writes caller's allowance; path live by deadline/nonce only"
  claims: "9a664129292cedda21ee3afaece8ec7801c2f12cb69066cf94e4e0ac1e439892"
related: []
---

## What happens

This XXX token lets a holder approve a spender by a signed permit, checked with ECDSA only, or by calling approve itself. Permit has no pause; it checks the deadline, the nonce and the signer. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0xc5c1e286437c631bc5505d26d7a0dc35caa9684e#code) recovers the permit signer with ECDSA, requires it to be the holder, and never calls ERC-1271.
- In the [deployed code](https://etherscan.io/address/0xc5c1e286437c631bc5505d26d7a0dc35caa9684e#code), approve sets the caller's allowance with no signature.
- The [creation transaction](https://etherscan.io/tx/0x80ffe0309e19f4bc34e004e100596828ce00a4d64e1191d4138cf9af15902a92) minted all 2,000,000 XXX; its deployer, an account without code, still holds them.

## Reviewer notes

### Mechanism

permit (0xd505accf) reverts when the deadline is before the block time, reads and increments nonces[owner], builds the EIP-712 digest with DOMAIN_SEPARATOR, and staticcalls precompile 1 with all remaining gas (PUSH1 1 GAS STATICCALL). It reverts with 0x09b3038f unless the recovered address is nonzero and equals owner, then writes allowance[owner][spender] and emits Approval. No ERC-1271 selector (final or legacy) is in the code, so an owner whose account has real code cannot permit under EIP-8151. approve (0x095ea7b3) writes allowance[msg.sender][spender] directly and calls no other contract. Transfers call an external contract fixed at deployment (0x4a0e96b4...) with 70,000 gas; permit and approve do not.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS STATICCALL), and no replay of this code is recorded.
- Ruled out: an admin or pause that closes permit: no owner() or pause() selector is in the code, and permit's guards are the deadline, the nonce and the signer.
- Ruled out: past use of permit by the only holder: nonces(deployer) is 0 at the block, and the address had no call in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
