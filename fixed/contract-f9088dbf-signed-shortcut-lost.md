---
id: contract-f9088dbf-signed-shortcut-lost
format: 2
title: Owners whose accounts take real code lose its signature check, not direct calls
status: candidate
severity: INFORMATIONAL
justification: An owner that moves to real code loses its signatures here but keeps its direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  code: bytecode
  code_url: https://etherscan.io/address/0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1#code
  copies: 2
  family: 01f6bebf8a174f94b7f6fede9e13edb4
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Act through the owner-only direct call, or sign with the other owner key, for any owner whose account will
  take real code.
evidence_level: bytecode
checks:
- id: owners
  bytecode: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  has: 60007f0000000000000000000000003e4798b0e268bb73c04e29afe0bc7fdcf37b67c173ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16148061085857507f0000000000000000000000005dd10b2c9333a8aadf3bc58a966ae4524dea011d73ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614
  says: the owner test compares an address with the constants 0x3e4798b0… and 0x5dd10b2c…
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: isv
  bytecode: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  has: 5b60006101f8610127858585610b2e565b610222577fffffffff00000000000000000000000000000000000000000000000000000000610244565b7f
  says: isValidSignature recovers the signer, runs the owner test and returns 0x1626ba7e only when it passes, else
    0xffffffff
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  has: 848152600080526020600060808360015afa
  says: the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sel
  bytecode: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  has: 80631f3177ba1461010657
  says: selector 0x1f3177ba is dispatched to the direct-call function
  for:
  - evidence-2
- id: direct-gate
  bytecode: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  has: 5b610659336107b1565b61068f57
  says: the direct-call function runs the owner test on msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  bytecode: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  has: 9061073791906110b6565b60405161074592919061111b565b6000604051808303816000865af1
  says: the direct-call function CALLs each target with its data and zero value
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner1
  call: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  data: '0x73688914'
  is: '0x0000000000000000000000003e4798b0e268bb73c04e29afe0bc7fdcf37b67c1'
  says: getter 0x73688914 returns owner 0x3e4798b0…
  for:
  - whose
- id: owner2
  call: '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  data: '0x52709725'
  is: '0x0000000000000000000000005dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  says: getter 0x52709725 returns owner 0x5dd10b2c…
  for:
  - whose
- id: o1-eoa
  code: '0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1'
  is: empty
  says: owner 0x3e4798b0… has no code at the block
  for:
  - whose
- id: o2-eoa
  code: '0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  is: empty
  says: owner 0x5dd10b2c… has no code at the block
  for:
  - whose
- id: o1-live
  nonce: '0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1'
  min: 2782
  says: owner 0x3e4798b0… has sent transactions
  for:
  - whose
- id: o2-live
  nonce: '0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  min: 116
  says: owner 0x5dd10b2c… has sent transactions
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1'
  is: '0'
  says: the contract holds no ETH
  for:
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
- who: r-f9088dbf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified: its signature check accepts only two owner keys fixed in its code (both live, no code),
    and arbitraryCalls (0x1f3177ba) lets an owner act directly. Moved signer-upgrade-only MEDIUM -> signed-shortcut-lost
    INFORMATIONAL PQ-19. Holds no ETH, no calls in 90 days. Candidate on bytecode evidence. Refuter agreed; no correction
    by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature checks only two PUSH32 owners (owners, isv, recover checks); 0x1f3177ba keeps owner-only direct calls (direct-gate, direct-call): PQ-19 fits"
  claims: "e5fdd6623f42dc6d9c5816ddc49e131fca60153edfddfe748cc962dd25acd242"
related: []
---

## What happens

The contract answers ERC-1271 checks: it recovers the signer with ECDSA and accepts only two owner addresses fixed in its code. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. Owners can still make any call through it directly. It holds no ETH.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1#code) recovers the signer with the ECDSA precompile and accepts it only if it equals one of two owner constants.
- [Selector 0x1f3177ba](https://etherscan.io/address/0xf9088dbf7dea22f0219afbbedfd49328a73fdbe1#code) lets either owner, as the caller, send arbitrary calls from the contract.

## Reviewer notes

### Mechanism

Unverified bytecode. isValidSignature (0x1626ba7e) takes a 65- or 64-byte signature, calls the ecrecover precompile with all gas, and returns the magic value only when an internal check (pc 0x7b1) says the recovered address equals PUSH32 constant 0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1 or 0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d; both are also returned by getters 0x73688914 and 0x52709725 and are externally owned accounts at the block. No storage holds a signer (one SLOAD, none on this path) and there is no setter or delegatecall. Function 0x1f3177ba checks the same owner test on msg.sender, requires equal array lengths and does a CALL with zero value to each target with its data, reverting on failure; 0xe53b2017 and 0xd824d791 send token balances to the owner caller, 0x7e5465ba approves a spender. Function 0x1944799f is callable only by the constant 0xac322546fea4b6858ffc5ea51771cdcd7f715fdb (a contract) and then checks an owner argument. PUSH20/PUSH32 address constants: 0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1, 0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d, 0xac322546fea4b6858ffc5ea51771cdcd7f715fdb; the other PUSH20/PUSH32 values are masks and selectors.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a key replaceable by a setter: the owners are code constants, no SSTORE exists and the one SLOAD is not on the signature path.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path for owners with code: the recovered address is compared directly with the constants.

### Questions

- Who uses this contract's ERC-1271 answers (which orders or protocols rely on it) is not shown; it holds no ETH and the dossier saw no calls in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
