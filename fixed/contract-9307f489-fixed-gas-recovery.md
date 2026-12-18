---
id: contract-9307f489-fixed-gas-recovery
format: 2
title: A cosigner wallet's signed transfers use a fixed 3,000-gas ecrecover
status: candidate
severity: LOW
justification: Signed sends and cosigner changes stop for good; three cosigners can still disband without a signature.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  code: decompiled
  code_url: code/0x6b218f64fcfbb57741525ecf77960be14a23e8094aa0689d8b6418a19fe39003.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: sendsel
  bytecode: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  has: 6391f34dbd14
  says: the signed send function 0x91f34dbd is in the dispatcher
  for:
  - what
- id: setsel
  bytecode: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  has: 63a0175b9614
  says: the signed cosigner-replacement function 0xa0175b96 is in the dispatcher
  for:
  - what
- id: owner
  storage: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  slot: '0x2'
  is: '0x0000000000000000000000004a1d6f9bb9a1ad869b9f60873897e524820951c9'
  says: slot 2, the owner that disbandTo requires as caller, is 0x4a1d...51c9
  for:
  - notes
- id: ownercode
  code: '0x4a1d6f9bb9a1ad869b9f60873897e524820951c9'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: cosigners
  storage: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the cosigner array holds 8 accounts
  for:
  - justification
  - what
- id: approvals
  storage: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no disband approval is recorded at the block
  for:
  - what
- id: c0code
  code: '0xa893ac1487b04d2f8baf875d06cd6f5c0b4e87af'
  is: empty
  says: cosigner 0 has no code
  for:
  - notes
- id: c1code
  code: '0xe577752ce6c1af289590f67aa4b96f82830b7677'
  is: empty
  says: cosigner 1 has no code
  for:
  - notes
- id: c2code
  code: '0x083d45b25841b68cc72a9137de3d8a3d51e3ffb9'
  is: empty
  says: cosigner 2 has no code
  for:
  - notes
- id: approvesel
  selector: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  fn: approveDisband()
  says: approveDisband is in the code
  for:
  - notes
- id: disbandsel
  selector: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  fn: disbandTo(address)
  says: disbandTo is in the code
  for:
  - notes
- id: approvebody
  bytecode: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  has: 5b600090505b60038054905081101561055e573373ffffffffffffffffffffffffffffffffffffffff166003828154811015156104a557fe5b906000526020600020900160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614156105515760048054806001018281610501919061118d565b9160005260206000209001600033
  says: approveDisband compares CALLER with each cosigner in slot 3 and pushes CALLER into the approvals in slot
    4, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: disbandreq
  bytecode: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  has: 600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16141515610b9e57600080fd5b600380549050915060048054905090506006821115610bc757600281111515610bc657600080fd
  says: disbandTo requires CALLER == the owner in slot 2 and, with more than 6 cosigners, more than 2 approvals
  for:
  - evidence-2
  - justification
  - what
- id: disbandpay
  bytecode: '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  has: 8273ffffffffffffffffffffffffffffffffffffffff166108fc3073ffffffffffffffffffffffffffffffffffffffff1631
  says: disbandTo then transfers address(this).balance to its argument
  for:
  - evidence-2
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9307f4893416dce16ffd85171db3e6d3f0c290b8'
  is: '2000000000000000'
  says: the wallet holds 0.002 ETH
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
- who: r-9307f489, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified eight-cosigner wallet, sibling of 0x747303ef: signed send and cosigner-replace functions
    recover through a fixed 3,000 gas and die under EIP-8151, but more than 2 of 8 live cosigners can approve a
    disband with no signature and the live owner''s disbandTo sweeps the whole balance: the same money stays reachable
    by a path without the recovery, LOW. Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

This wallet sends ETH or replaces its 8 cosigners only with cosigner signatures checked by a 3,000-gas ecrecover. Under EIP-8151 those checks fail; three cosigners can still approve a disband by direct call, which lets the owner move all the ETH out.

## Evidence

- [Runtime code](https://etherscan.io/address/0x9307f4893416dce16ffd85171db3e6d3f0c290b8#code) calls address 1 with a constant 3,000 gas (0x0bb8).
- [Runtime code](https://etherscan.io/address/0x9307f4893416dce16ffd85171db3e6d3f0c290b8#code): disbandTo pays the whole balance once 3 of the 8 cosigners have approved, with no signature.

## Reviewer notes

### Mechanism

Unverified code (disassembly; the decompiler was a lead). Slot 2 holds the owner 0x4a1d...51c9, slot 3 the cosigner array (8 accounts), slot 4 the disband approvals, slot 0 a nonce (2). Selectors 0x91f34dbd (sends ETH) and 0xa0175b96 (replaces the cosigner set) both require CALLER == owner and recover cosigner signatures through the code's one CALL to address 1, with a constant 3,000 gas; under EIP-8151 that call fails, so both functions fail for every signature and the cosigner set is fixed. approveDisband (offsets 0x3da-0x55e) loops over slot 4 to skip a repeat approver, then over slot 3 and pushes CALLER into slot 4 when it is a cosigner: no signature. disbandTo (0xb3f) requires CALLER == owner; with more than 6 cosigners it requires more than 2 approvals, then sends address(this).balance to the argument with the 2,300-gas transfer stipend. So the same ETH stays reachable: 3 cosigners (accounts with no code) approve, the owner (no code, nonce 12) withdraws to any address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: CRITICAL (no update path): the gas is fixed, but the disband path moves the same ETH without any signature, so nothing is locked.
- Ruled out: A cosigner or owner that is a contract: all 8 cosigners and the owner have no code at the block.
- Ruled out: Tokens: the tool read no token holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
