---
id: contract-062bcc51-signed-shortcut-lost
format: 2
title: PunkStrategyTest permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit breaks, and only after a holder moves to real code; approve() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x062bcc515f8d40e04aa053ae81fd2d290d669150'
  code: bytecode
  code_url: https://etherscan.io/address/0x062bcc515f8d40e04aa053ae81fd2d290d669150#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64924dddd4bf7ca9659d7d2ceb2ed7618b226dc5'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with approve() instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x062bcc515f8d40e04aa053ae81fd2d290d669150'
  fn: name()(string)
  is: PunkStrategyTest
  says: the token's on-chain name is PunkStrategyTest
  for:
  - what
- id: permit
  selector: '0x062bcc515f8d40e04aa053ae81fd2d290d669150'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - what
- id: approve
  call: '0x062bcc515f8d40e04aa053ae81fd2d290d669150'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x64924dddd4bf7ca9659d7d2ceb2ed7618b226dc5'
  is: true
  says: a holder can set an allowance by calling approve() directly, with no signature
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0x062bcc515f8d40e04aa053ae81fd2d290d669150'
  has: 60015afa90853d5103610708
  says: permit calls the ecrecover precompile with all gas and jumps to the revert unless the recovered address
    equals the holder
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x062bcc515f8d40e04aa053ae81fd2d290d669150'
  has: 5b63ddafbaef
  says: the mismatch branch reverts with InvalidPermit()
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x062bcc515f8d40e04aa053ae81fd2d290d669150'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check for holders with code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-062bcc51, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19), candidate (bytecode only): the PunkStrategyTest token''s
    Solady-style permit reverts InvalidPermit unless ecrecover returns the holder, with no ERC-1271 path; approve
    still works by a direct call. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: permit reverts unless ecrecover returns the holder, with no ERC-1271 path, and approve works by a direct call. PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "4f0a115dbae82ba38bb944648a6c0eea2b26ad8b8793f68cecc977db4077d569"
related: []
---

## What happens

The PunkStrategyTest token lets a holder approve a spender by an ECDSA-signed permit or by calling approve() directly. Permit requires the recovered address to be the holder, so a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- The [unverified code](https://etherscan.io/address/0x062bcc515f8d40e04aa053ae81fd2d290d669150#code) recovers the permit signer and reverts with InvalidPermit unless it is the holder.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) builds the EIP-712 digest from the holder's nonce, the domain separator and the Permit typehash, then at pc 0x6bd calls precompile 1 with all remaining gas (GAS opcode) and compares the returned address with the holder argument (MLOAD, SUB, JUMPI to 0x708). On a mismatch it reverts with InvalidPermit() (0xddafbaef); on a match it increments the nonce, stores the allowance and emits Approval. This is the Solady ERC20 permit layout. approve(address,uint256) sets the same allowance from the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the isValidSignature(bytes32,bytes) selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: proxy or implementation: the address runs its own code (no proxy recorded) and has its own state: name, supply of 1e27 and holders' balances read at the block.
- Ruled out: activity: nobody called the address in the 90 days to the block (dossier lead); the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
