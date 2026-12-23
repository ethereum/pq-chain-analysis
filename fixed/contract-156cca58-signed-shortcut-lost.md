---
id: contract-156cca58-signed-shortcut-lost
format: 2
title: Five fixed owner keys stop signing once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if an owner's account takes real code; the owners still act directly through
  arbitraryCalls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x156cca580cb63a24832f581985c1e75e3b98cbc3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep owner accounts free of real code while this contract must accept their signatures, or deploy a new
  contract with new owners first.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  has: 60015afa
  says: the code calls the ECDSA recovery precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owners
  bytecode: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  has: 7f0000000000000000000000003e4798b0e268bb73c04e29afe0bc7fdcf37b67c1
  says: an owner address is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: key1
  call: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  fn: isOwner(address)(bool)
  args:
  - '0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1'
  is: 'true'
  says: the constant address is an owner at the block
  for:
  - whose
- id: reject
  call: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  fn: isOwner(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 'false'
  says: other addresses are not owners
  for:
  - what
- id: callergate
  bytecode: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  has: 33611e6d
  says: the owner test also runs on the caller, so owners call directly
  for:
  - notes
- id: notproxy
  selector: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
- id: arb-sel
  selector: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  fn: arbitraryCalls(address[],bytes[])
  says: the contract has an arbitraryCalls function
  for:
  - what
- id: arb-gate
  bytecode: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  has: 610e4033611e6d565b15610ef657
  says: arbitraryCalls passes CALLER to the owner test at 0x1e6d (the five constant owners) and reverts if it fails
  for:
  - justification
  - what
- id: arb-call
  bytecode: '0x156cca580cb63a24832f581985c1e75e3b98cbc3'
  has: 565b9190828c519384928337810182815203925af1
  says: it then CALLs a target taken from calldata with calldata-supplied data, forwarding all gas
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
- who: r-156cca58, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified, not upgradeable: its ERC-1271 check accepts only five owner addresses fixed in its code
    (none has code), and arbitraryCalls (0x1f3177ba) admits the same five owners as caller and calls any target.
    Moved signer-upgrade-only MEDIUM -> signed-shortcut-lost INFORMATIONAL PQ-19. Candidate on bytecode evidence;
    no calls in 90 days. Refuter agreed with the PQ-17 card; reader added the direct-path checks. Re-filed 2026-12-09
    by the lead''s correction on #776 (patterns.md step 3, raised on #818): the key holder keeps a key-gated direct
    path for the same act, so PQ-19 with checks of that path, not PQ-17 under the earlier bot-row ruling.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the ecrecover result only with the five constant owners (owner test 0x1e6e); arbitraryCalls gates CALLER on the same test and CALLs out"
  claims: "3e8f803eb06d57eb5e3a288a6bef1280787402cdd752209872ed53ff649dacb5"
related: []
---

## What happens

ERC-1271 checks recover the signer with ECDSA and accept only five owner addresses fixed in the code. An owner whose account takes real code no longer signs for it but still acts through arbitraryCalls; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x156cca580cb63a24832f581985c1e75e3b98cbc3#code): isValidSignature recovers with the ECDSA precompile and compares the result with five constant owner addresses.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. isValidSignature (0x1626ba7e) calls the ECDSA precompile (PUSH1 0x01 GAS STATICCALL at 0x10d2), passes the recovered address to the owner test at 0x1e6e, and returns 0x1626ba7e on a match, else 0xffffffff. The owner test compares the address with five PUSH32 constants: 0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1, 0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d, 0x263f925011bfefbc638948ed15af1c131b26bd46, 0x1c1a61b05e29953745c5973159ad13ad644e0a7e and 0x90d40b463eac5d6eed58f5d5b251f636a19b3c0a. isOwner(address) exposes the same test. The same test gates owner-only functions on CALLER (0x428), so owners act directly without a signature. destroy() is open only to the constant 0x11799622f4d98a24514011e8527b969f7488ef47. No storage holds the owners and the code has no DELEGATECALL or upgrade selector. Reader, 2026-12-09: the key holder keeps a direct path for the same act (arbitraryCalls(address[],bytes[]) 0x1f3177ba (dispatch to 0x0dc9): at 0x0e38-0x0e45 it runs the same owner test (0x1e6d, the five constants) on CALLER and reverts otherwise; at 0x0ea9 it CALLs each target with its calldata, so any owner as msg.sender can approve or transfer the same tokens directly.), so the notice is PQ-19 (patterns.md step 3; the lead's correction on #776).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier note's single fixed signer: the owner test accepts five constant addresses, each confirmed by isOwner at the block.
- Ruled out: an upgrade path: not a proxy, no DELEGATECALL and no upgrade selector (tool facts); so the issue is fixed-signer, not signer-upgrade-only.
- Ruled out: an ERC-1271 path for owners with code: the owner test only compares addresses.

### Questions

- Whether any open order or integration still relies on this contract's ERC-1271 answer: no calls to it in the 90 days before the block per the study's tables, and that needs logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
