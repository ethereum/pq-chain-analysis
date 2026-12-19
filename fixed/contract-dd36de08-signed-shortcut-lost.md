---
id: contract-dd36de08-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Permit stops only for a holder that moves its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  code: bytecode
  code_url: https://etherscan.io/address/0xdd36de08b4499de774b34ce6c340de01a0d34734#code
  copies: 34
  family: 5856a0076424759c394d9103641166f8
  upgradeable: 'no'
  admin: '0x34dc9265501337e298a79baffd72dc1b1cce2100'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  is: contract
  bytes: 7822
  says: the address holds 7,822 bytes of contract code
  for:
  - notes
- id: permit-fn
  selector: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - evidence-2
  - what
- id: no-paused
  selector: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  fn: paused()
  absent: true
  says: the code has no paused getter
  for:
  - evidence-2
  - what
- id: typehash
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 permit typehash
  for:
  - what
- id: expiry
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 834211156106a557
  says: permit compares the deadline with block.timestamp and reverts past it
  for:
  - what
- id: nonce-slot
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 5b5f60085f8373ffffffffffffffffffffffffffffffffffffffff16
  says: the nonce counter is a per-holder mapping at slot 8, read and incremented by permit
  for:
  - what
- id: ecrecover
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 5f6001888888886040515f8152602001604052
  says: the recovery calls the 0x01 precompile with the digest, v, r and s
  for:
  - evidence-1
  - justification
  - what
- id: recover-cmp
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 1461078e57808a6040517f4b800e46
  says: permit requires the recovered address to equal the holder, else reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  fn: owner()(address)
  is: '0x34dc9265501337e298a79baffd72dc1b1cce2100'
  says: the owner at the block is 0x34dc9265501337e298a79baffd72dc1b1cce2100
  for:
  - notes
- id: supply
  call: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  fn: totalSupply()(uint256)
  is: 21000000000000000000000000
  says: the token has a supply of 21e24 base units at this address
  for:
  - notes
- id: mint-fn
  selector: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  fn: mint(address,uint256)
  says: the code has a mint function
  for:
  - notes
- id: mint-owner
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 5b61046a610afc56
  says: mint first runs the owner check (the routine that reverts with OwnableUnauthorizedAccount 0x118cdaa7)
  for:
  - notes
- id: owner-err
  bytecode: '0xdd36de08b4499de774b34ce6c340de01a0d34734'
  has: 7f118cdaa7
  says: the code reverts with OwnableUnauthorizedAccount for a caller that is not the owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd36de08, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Token holders whose accounts take real
    code lose signed permit approvals. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks pass at the block: permit's 0x01 recovery must equal the holder (ERC2612InvalidSigner), no ERC-1271 selector, direct approve present, no pause; no other card for this address"
  claims: "5c92ff30835b1d5867ef24e8755e703412ecee5754d6216cb3216e7c0f76b6f1"
related: []
---

## What happens

This token lets a holder approve a spender directly or by an ECDSA-signed permit, which checks a deadline and the holder's nonce. Permit is live at the block: the code has no pause. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps signing.

## Evidence

- [Runtime code](https://etherscan.io/address/0xdd36de08b4499de774b34ce6c340de01a0d34734#code): permit recovers the signer, requires it to equal the holder, and makes no ERC-1271 call.
- [The same code](https://etherscan.io/address/0xdd36de08b4499de774b34ce6c340de01a0d34734#code) has a direct approve and no pause or paused function.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. permit (0xd505accf, body at 0x0660) reverts with ERC2612ExpiredSignature past the deadline, builds the EIP-712 digest with the permit typehash and the holder's nonce (mapping at slot 8, read and incremented), recovers the signer through the 0x01 precompile with all gas, requires it to equal the holder named in the call (else ERC2612InvalidSigner) and sets the allowance (slot 1). No flag, window or owner setting sits on that path. approve (0x095ea7b3) sets the same allowance by a direct call. The owner, 0x34dc9265501337e298a79baffd72dc1b1cce2100, can mint, transfer or renounce ownership; none of these touches permit. The supply at the block is 21e24 base units, so holders exist who can sign permits.

### Checks

- Header facts: this address alone, at block 26,438,999; 34 addresses run this code.
- Ruled out: an ERC-1271 path: 1626ba7e, its shifted OZ 5.6 form 0b135d3f and legacy 20c13b0b are all absent from the code.
- Ruled out: a guard that could stop permit: no pause() or paused() selector; the only storage permit reads is the holder's nonce.
- Ruled out: a proxy or implementation role: no DELEGATECALL in the code; the dossier lists no proxy pointing here.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to 0x01 forwards GAS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
