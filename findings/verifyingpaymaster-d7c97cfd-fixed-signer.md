---
id: verifyingpaymaster-d7c97cfd-fixed-signer
format: 2
title: Gas sponsor stops for good once its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Each sponsored operation needs one fixed key's signature; no function replaces that key.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-26
block: 26716700
contract:
  address: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  name: VerifyingPaymaster
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x51eb756d37cb6aa68d2c38ef1687d6bf9c863b5d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the signing key's account takes real code, deploy a sponsor with a new key and move the deposit with withdrawTo.
evidence_level: source
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VerifyingPaymaster.sol:83 compares the recovery with verifyingSigner, an immutable set only in the constructor (:25, :32); the signer has no code and checks re-ran on the node"
  claims: "94842d59bb261669ada0b320fe5d4ae8aec9b0601b17a4b5df3e55e0ce0fd00d"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch holds: verifyingSigner is an immutable; owner-read plus three absent setter selectors and the owner's reverting setter call show no direct call replaces it"
  claims: "c0ee2c23f6d13c48f953f2ab67944dd892ff83dd4fd07aa83825f1763a1de97e"
related: []
unfixed: no-vouch
checks:
- id: recover
  source: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 83
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: validation accepts only a signature that recovers to the fixed signer
  for:
  - what
  - evidence-1
  - justification
- id: fixed
  source: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  file: contracts/samples/VerifyingPaymaster.sol
  line: 25
  has: address public immutable verifyingSigner;
  says: the signer is set once, at deployment
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer
  call: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  fn: verifyingSigner()(address)
  is: '0xb053633821eb485b6d25d6ddca15f9820495888c'
  says: the fixed signer
  for:
  - what
  - evidence-2
- id: withdraw
  call: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  data: '0x205c287800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x51eb756d37cb6aa68d2c38ef1687d6bf9c863b5d'
  is: '0x'
  says: the owner can take the deposit out, so what the sponsor holds is the operator's
  for:
  - action
  - whose
- id: withdraw-other
  call: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  data: '0x205c287800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: another account cannot
  for:
  - notes
- id: no-1271
  bytecode: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  has: 1626ba7e
  absent: true
  says: the code never asks an account with code for its answer (no ERC-1271 selector)
  for:
  - what
  - evidence-1
  - justification
- id: signer-code
  code: '0xb053633821eb485b6d25d6ddca15f9820495888c'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - what
  - evidence-2
  - justification
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  is: '2020150234168200'
  says: the operator has 0.0020 ETH deposited at EntryPoint v0.7
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch is set by the signer's own code, in the same transaction, before the check
  for:
  - what
  - justification
- id: owner-read
  call: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  fn: owner()(address)
  is: '0x51eb756d37cb6aa68d2c38ef1687d6bf9c863b5d'
  says: the owner of the paymaster at the block
  for:
  - notes
- id: no-setter-verifying-signer
  selector: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  fn: setVerifyingSigner(address)
  absent: true
  says: the runtime code has no setVerifyingSigner selector
  for:
  - notes
- id: no-setter-verifier
  selector: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  fn: setVerifier(address)
  absent: true
  says: the runtime code has no setVerifier selector
  for:
  - notes
- id: no-setter-signer
  selector: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner selector
  for:
  - notes
- id: signer-setter-refused
  call: '0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96'
  data: '0xf5cba98c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x51eb756d37cb6aa68d2c38ef1687d6bf9c863b5d'
  reverts: true
  says: even the owner's direct call to a signer setter reverts, no such function
  for:
  - notes
---

## What happens

This sponsor pays gas for wallet operations that one fixed key signed. If that key's account takes real code, none passes, and no function replaces the key. The check runs in the bundler's validation, where the key's own code can't vouch. Users can still pay their own gas.

## Evidence

- [validatePaymasterUserOp](https://etherscan.io/address/0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96#code) accepts only a signature that recovers to verifyingSigner, which is set once at deployment.
- The signer is [0xb053…888c](https://etherscan.io/address/0xb053633821eb485b6d25d6ddca15f9820495888c), an account without code.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (contracts/samples/VerifyingPaymaster.sol) recovers the signature at line 83 and returns a failed signature unless it gives verifyingSigner, an immutable (line 25). The EntryPoint then rejects the operation. The recovery runs before any code of the signer, so no vouch can be set.

### Checks

- eth_getCode at block 26,716,700: 5,220 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,716,700: 0x51eb756d37cb6aa68d2c38ef1687d6bf9c863b5d
- Sourcify for 0xd7c97cfdc5268fcc19cb4e92309275ff4a1ece96: verified, name VerifyingPaymaster
- value at block 26,716,700: 0.00 ETH + 0 priced tokens = $0
- Not a loss: users can send the operation without a sponsor and pay their own gas.
- The owner can withdraw the deposit, but cannot change the signer or the code.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26716700.
- 2026-12-26: #5644: found by reading the validation calls of blocks 26,660,000 to 26,716,700; judged and executed.
- 2026-12-27: #5704: confirmed by a second reader.
- 2026-12-27: #5744: stays unfixed: no-vouch under the 2026-12-27 ruling (#5704): the signer is immutable and no direct call replaces it.
