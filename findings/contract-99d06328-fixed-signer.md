---
id: contract-99d06328-fixed-signer
format: 2
title: Users cannot deposit once the fixed signing key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed key has real code, every deposit is refused; a user cannot vouch for it and nothing replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x99d06328d55b177e58398efe420590eebb978f19'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/810a95f1b15825bfb98aa72b5735c5cc728e2fc2e50e0be00394473b56cf7839.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the signing key's account takes real code, deploy a deposit contract with a new key and stop using this one.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0e0-ebf1-7244-aad2-20ae168db33c, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deposits recover to a constant signer and users send them; no setter or ERC-1271 path exists, so deposits stop when that key has code."
  claims: "43eb71d1335d9e20a9c7ebb1dc424da0e20d5b823007679deeb558217ada3d41"
related: []
unfixed: third-party
checks:
- id: signer
  call: '0x99d06328d55b177e58398efe420590eebb978f19'
  fn: signer()(address)
  is: '0x588d40b73a0dddf1a13c4c41cd042a02722089a8'
  says: the contract names its signer, a constant
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x99d06328d55b177e58398efe420590eebb978f19'
  fn: owner()(address)
  is: '0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678'
  says: the contract names its owner, a constant
  for:
  - whose
  - notes
- id: deposit
  tx: '0x79a7d39c4d39dc52f0e8ccfe6cc0441579ce18629e5875c58ba79c775459f380'
  to: '0x99d06328d55b177e58398efe420590eebb978f19'
  ok: true
  says: a user deposited ETH with a signature of that key
  for:
  - what
  - evidence-1
  - notes
- id: take
  call: '0x99d06328d55b177e58398efe420590eebb978f19'
  data: '0x3ccfd60b'
  is: 0x
  from: '0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678'
  says: the owner takes the ETH out by a direct call
  for:
  - whose
  - notes
- id: take-other
  call: '0x99d06328d55b177e58398efe420590eebb978f19'
  data: '0x3ccfd60b'
  reverts: true
  from: '0x1111111111111111111111111111111111111122'
  says: nobody else can take it out
  for:
  - whose
  - notes
- id: take-token
  selector: '0x99d06328d55b177e58398efe420590eebb978f19'
  fn: withdrawToken(address,uint256)
  says: the owner also has a direct call for deposited tokens
  for:
  - notes
- id: take-all-tokens
  selector: '0x99d06328d55b177e58398efe420590eebb978f19'
  fn: withdrawAllTokens(address)
  says: the owner has a second direct call for deposited tokens
  for:
  - notes
- id: constant
  bytecode: '0x99d06328d55b177e58398efe420590eebb978f19'
  has: 588d40b73a0dddf1a13c4c41cd042a02722089a8
  says: the signer is a constant in the code
  for:
  - what
  - justification
  - action
  - notes
- id: no-setter
  selector: '0x99d06328d55b177e58398efe420590eebb978f19'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - justification
  - action
  - notes
- id: nonce
  nonce: '0x588d40b73a0dddf1a13c4c41cd042a02722089a8'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: no-1271
  bytecode: '0x99d06328d55b177e58398efe420590eebb978f19'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

Users deposit ETH or tokens here with a signature by one key fixed in the code, which they send themselves. If that key's account takes real code, every deposit is refused. A user cannot make the key vouch, and no function replaces it.

## Evidence

- [A user](https://etherscan.io/tx/0x79a7d39c4d39dc52f0e8ccfe6cc0441579ce18629e5875c58ba79c775459f380) deposited 0.001 ETH with such a signature.
- The [contract](https://etherscan.io/address/0x99d06328d55b177e58398efe420590eebb978f19#code) names one signing key, a constant; the [decompiled code](code/810a95f1b15825bfb98aa72b5735c5cc728e2fc2e50e0be00394473b56cf7839.sol) has no function that sets another.

## Reviewer notes

### Mechanism

register() stores the caller's block. deposit (0xaa0b7db7, `(uint256,uint256,bytes)`, payable) and its token twin (0x7185bbc0) then want a window of blocks, a registration at least one block old and an unused signature, recover it with ecrecover and compare it with the constant 0x588d40b73a0dddf1a13c4c41cd042a02722089a8 ("bad sig"). The caller's own ETH or tokens move in the same call, so a refusal loses the deposit act and no money. The owner takes everything out by direct calls (withdraw, withdrawToken, withdrawAllTokens).

### Checks

- eth_getCode at block 26,660,000: 2,945 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x3252e8f6a6e2b1f876d38600e3c604b27e1f0678
- Sourcify and Etherscan for 0x99d06328d55b177e58398efe420590eebb978f19: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $1
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.
- The signing key has sent no transaction; a key that has never sent one is presumed live.

### History

- 2026-12-23: second reader: added the signer nonce and token-withdrawal checks, and trimmed a note that no check backed.
- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read the decompiled code and the calls for #4702 and filed. #4673 had set the row aside because the money is the operator's; the test is who sends and who loses.
