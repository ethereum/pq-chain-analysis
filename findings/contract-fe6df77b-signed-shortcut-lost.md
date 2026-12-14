---
id: contract-fe6df77b-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the signed approval; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe6df77b7505b0503c12dee6d435e0ff95221cf7#code
  copies: 2
  family: 8128be02520893fff01d0ab9b0f22cf4
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops for accounts with real code, and to approve directly from such accounts.
evidence_level: bytecode
checks:
- id: code
  code: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  is: contract
  bytes: 9355
  says: the address holds the 9,355-byte runtime code read here
  for:
  - evidence-1
- id: sel-permit
  selector: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: sel-approve
  selector: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  fn: approve(address,uint256)
  says: the token has a direct approve function
  for:
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  has: 805f60015afa93853d510361050757
  says: permit calls the ecrecover precompile with all gas and jumps to the revert unless the recovered address
    equals the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  has: 5b63ddafbaef5f526004601cfd
  says: that branch reverts with InvalidPermit()
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  has: 2c4d74fc
  absent: true
  says: nor the ERC-1271 selector shifted one bit, as some compilers store it
  for:
  - what
- id: approve-body
  bytecode: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  has: 6e22d473030f116ddee9f6b43ac78ba31882191517156105e057602052637f5e9f20600c52335f52806034600c2055
  says: approve writes the allowance of the caller (CALLER) for the spender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: domain
  call: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xf213bf9a8d4e13b626724db06559ffab07cff994595299cb15d908b790578a90'
  says: the permit domain is the one the code builds for this address on mainnet, so permit can run here
  for:
  - what
- id: supply
  call: '0xfe6df77b7505b0503c12dee6d435e0ff95221cf7'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token was set up at this address: its supply is 1,000,000,000 tokens of 18 decimals'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe6df77b, the row's refuter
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
    code lose permit; approve still works. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile and reverts InvalidPermit unless signer is holder (recover, bad-sig), no 1271 selector; approve writes CALLER's allowance (approve-body); no other card"
  claims: "a9fdd1aecfcaf7e2b51552e4eee3fd7eee7024adc8be0369df4fbf45838aec8d"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Permit needs the signature to recover to the holder and never asks the holder's account. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- The [runtime code](https://etherscan.io/address/0xfe6df77b7505b0503c12dee6d435e0ff95221cf7#code) recovers the permit signer, reverts unless it is the holder, and has no ERC-1271 call.
- In the same [code](https://etherscan.io/address/0xfe6df77b7505b0503c12dee6d435e0ff95221cf7#code), approve writes the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code (Solidity 0.8.26 metadata), read from bytecode. permit (selector d505accf, entry 0x34f): refuses the Permit2 spender unless the value is the maximum (0x3a7), reverts PermitExpired when the block time is past the deadline (0x3d3-0x3da, 0x514), builds the EIP-712 digest with the holder's stored nonce, calls the precompile at address 1 with all gas (0x4bb-0x4c0), and reverts InvalidPermit unless the returned address equals the holder (0x4c1-0x4c9, 0x507). It then increments the nonce and writes the allowance slot (seed 0x7f5e9f20, the same slot approve writes) and logs Approval (0x4ca-0x506). approve (selector 095ea7b3, entry 0x16a7) applies the same Permit2 rule and writes the caller's allowance (0x16cf-0x16fd). No pause flag, window or role is read on either path; the only per-call guards are the deadline and the holder's nonce, so the path is live while the code stands. The code has no DELEGATECALL or SELFDESTRUCT opcode, so it cannot change. DOMAIN_SEPARATOR at the block equals the domain the code builds for this address on mainnet, so permit runs here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 1626ba7e and its one-bit shift 2c4d74fc are absent from the runtime code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (all remaining gas).
- Ruled out: a pause or global switch on permit: the path from entry 0x34f to the Approval log reads only the name-hash branch, the holder's nonce and the block time.
- Ruled out: an implementation used only through proxies: the code has no initializer and no DELEGATECALL, and the token has its own supply of 1,000,000,000 at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
