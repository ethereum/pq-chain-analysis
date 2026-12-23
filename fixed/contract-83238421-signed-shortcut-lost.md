---
id: contract-83238421-signed-shortcut-lost
format: 2
title: Trading contract's key loses its signed path if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key moves to real code, and the key keeps a direct call that does what a signature
  would.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  code: bytecode
  code_url: https://etherscan.io/address/0x832384211e466bf5269de8e17cbaa92e3669d3e2#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the key's account takes real code, act through the key's direct call instead of ERC-1271 signatures.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  fn: isValidSignature(bytes32,bytes)
  says: the contract dispatches the ERC-1271 isValidSignature selector
  for:
  - what
- id: rec1
  bytecode: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  has: 60208660808460015afa
  says: a STATICCALL to the ecrecover precompile (address 1) with all remaining gas, 65-byte path
  for:
  - evidence-1
  - what
- id: rec2
  bytecode: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  has: 60208760808560015afa
  says: a STATICCALL to the ecrecover precompile with all remaining gas, 64-byte path
  for:
  - what
- id: cmp1
  bytecode: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  has: 73ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114
  says: the recovered address is compared with the constant key 0xad71...9b21 (65-byte path)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp2
  bytecode: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  has: 73ad7149152a65e6ec97add7b1b1f917dcafcf9b21875114
  says: the recovered address is compared with the same constant key (64-byte path)
  for:
  - evidence-1
  - what
- id: magic
  bytecode: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  has: 630b135d3f60e11b
  says: on a match it returns 0x0b135d3f shifted left by one, the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: ownercall
  bytecode: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  has: 61010b3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146103d856
  says: the arbitrary delegate-call function requires the caller to be the same constant key
  for:
  - justification
  - what
  - whose
- id: kill
  bytecode: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  has: 6100bd3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146103d8565b33ff
  says: the self-destruct function requires the caller to be the constant key
  for:
  - whose
- id: ownercode
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, not real code, at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
- id: direct-ok
  call: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  data: '0xc89e43610000000000000000000000000000000000000001'
  from: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: 0x
  says: the direct path succeeds when the key holder calls it (here with an empty target), with no signature
  for:
  - action
  - justification
  - what
- id: direct-other
  call: '0x832384211e466bf5269de8e17cbaa92e3669d3e2'
  data: '0xc89e43610000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: the same call from any other account reverts, so the path is the key holder's alone
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-83238421-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading contract whose ERC-1271 isValidSignature accepts only an ECDSA signature from
    the constant key 0xad71..9b21. Moved from signer-upgrade-only to signed-shortcut-lost (PQ-19), INFORMATIONAL
    from MEDIUM: breaks only if the key moves to real code, and the key keeps the direct path 0xc89e4361 (a delegatecall
    only it may make). Reader correction after the lead''s ruling on patterns.md step 3: the first author and refuter
    had PQ-17; the reader added eth_call checks of the direct path and rewrote the text; a second refuter agrees
    with the PQ-19 card. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both recoveries compare with the constant 0xad71..9b21; 0xc89e4361 succeeds from the key and reverts from others, the direct path PQ-19 names"
  claims: "6f31dd5e76ba5dabeccf3866e12810ddc46d0b2c53e0336005be601ee19909c7"
related: []
---

## What happens

This unverified trading contract answers ERC-1271 checks with yes only when an ECDSA signature recovers one key written into its code. If that key's account takes real code, those signatures stop counting; a delegation keeps working. The key still acts by a direct call only it may make.

## Evidence

- The [bytecode](https://etherscan.io/address/0x832384211e466bf5269de8e17cbaa92e3669d3e2#code) compares the recovered address with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 and returns 0x1626ba7e on a match.

## Reviewer notes

### Mechanism

Dispatch sends selector 0x1626ba7e (isValidSignature(bytes32,bytes)) to offset 0x299. For a 65-byte signature it builds (hash, v, r, s), rejects high s, STATICCALLs precompile 1 with all gas, compares the result with the PUSH20 constant 0xad71...9b21 and returns 0x0b135d3f<<1 = 0x1626ba7e on a match; a 64-byte (EIP-2098) signature takes the same path at 0x336. Otherwise it returns the hash, not the magic value. The key is a constant in the code; the contract has no proxy slot. The same constant gates the owner functions by CALLER: 0xc89e4361 (arbitrary DELEGATECALL) and 0x83197ef0 (SELFDESTRUCT to the caller). The key's account holds an EIP-7702 delegation at the block, which still recovers under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: both recoveries forward all gas (GAS before STATICCALL at 0x302 and 0x394).
- Ruled out: an ERC-1271 or code-size branch for the key: the match is a plain equality with the constant.
- Ruled out: a way to replace the key: it is a PUSH20 constant; the owner's arbitrary delegate-call can change storage but not the code.
- Ruled out: funds at stake here: the address holds no ETH at the block; the owner's own functions use CALLER, which keeps working for an account with real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
