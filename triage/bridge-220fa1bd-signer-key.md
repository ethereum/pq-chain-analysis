---
id: bridge-220fa1bd-signer-key
format: 2
title: "BOSS bridge pays claims on one fixed ECDSA key"
status: candidate
severity: CRITICAL
justification: "One forged key claims the BOSS held; no one can change the key or the code, and nothing shows it still signs."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb75980d5a06416a86e73a023ee856be90f778659"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the federation key sign out the remaining BOSS to its holders, then retire this bridge."
evidence_level: source
checks:
- id: "claim"
  source: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  file: "contracts/Bridge.sol"
  lines: [166, 169]
  has: "function claimToken( ClaimTokenData calldata claimData, bytes memory signature ) external returns (bool) {"
  says: "any account can call claimToken; it has no caller gate"
  for:
  - evidence-1
  - what
- id: "gate"
  source: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  file: "contracts/Bridge.sol"
  lines: [188, 191]
  has: "verifySignature(transaction, federationAddress, signature), \"Invalid signature\""
  says: "a claim must carry a valid signature of federationAddress"
  for:
  - evidence-1
  - what
- id: "rec"
  source: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  file: "contracts/Bridge.sol"
  line: 245
  has: "return signer == ecrecover(hash, v, r, s);"
  says: "the signature counts only when ecrecover returns the federation address; no other check is tried"
  for:
  - evidence-1
  - what
- id: "pay"
  source: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  file: "contracts/Bridge.sol"
  lines: [202, 205]
  has: "token.transfer(msg.sender, amountToTransfer)"
  says: "a passed claim sends the tokens to the caller"
  for:
  - evidence-1
  - what
- id: "claimtx"
  tx: "0x408fcf49e398b63fe2f4a2f827666e37a583cc1e164637edb8e03d85f8165796"
  to: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  ok: true
  says: "a user account called the bridge and the call succeeded"
  for:
  - evidence-2
- id: "claimlog"
  logs: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  topic: "0x471c4199d745e0ca8fe7860fc8cf1199b25d36a5fe95ea368226556fbc4d49ac"
  from: 21225571
  to: 21225571
  has: "0x5c49e953241910320c3f26262a84e970b1ee23a6"
  says: "that call paid a claim to 0x5c49e953, an account that is not the federation key"
  for:
  - evidence-2
- id: "claimsig"
  call: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  fn: "verifySignature(bytes32,address,bytes)(bool)"
  args: ["0x2aece98e84f89a5a7e3b3d63b754a1e03882e0070517086414cbaca11b512763", "0xfede7509faf888104c835092ff23ca85deda8e97", "0xdbe738896a56add38817f2a195e939712b83119f364c3b94a1f5975c538c637b31e92bbf48bd72870e8e6e2ae6c3e6d2bddd1c0e60e0d7cc3d7d9f9dd7a54e661b"]
  is: true
  says: "the signature in that claim recovers to the federation key"
  for:
  - evidence-2
- id: "key"
  call: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  fn: "federationAddress()(address)"
  is: "0xfede7509faf888104c835092ff23ca85deda8e97"
  says: "the federation key at the block"
  for:
  - what
- id: "fixed"
  source: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  file: "contracts/Bridge.sol"
  line: 95
  has: "address public immutable federationAddress;"
  says: "the federation address is immutable"
  for:
  - justification
  - action
- id: "set"
  source: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  file: "contracts/Bridge.sol"
  lines: [124, 134]
  has: "federationAddress = federationAddress_;"
  says: "the federation address is written in the constructor"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4"
  fn: "owner()(address)"
  is: "0xb75980d5a06416a86e73a023ee856be90f778659"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridge-220fa1bd-fixed-signer
---

## What happens

This bridge pays BOSS tokens to a user who brings a claim signed by one federation key, fixed at deployment. A quantum attacker who derives that key can claim every BOSS token the bridge holds.

## Evidence

- [claimToken](https://etherscan.io/address/0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4#code) pays its caller only when ecrecover returns the immutable federation address.
- [A claim](https://etherscan.io/tx/0x408fcf49e398b63fe2f4a2f827666e37a583cc1e164637edb8e03d85f8165796) by another account in November 2024 was paid on the federation key's signature.

## Reviewer notes

### Mechanism

claimToken (lines 166-208) has no caller gate. It hashes the claim fields with msg.sender and the chain id (210-236), refuses a used signature or a claimed hash, and requires verifySignature (238-246): a raw ecrecover result equal to the immutable federationAddress (line 95, written in the constructor, line 131). Then it sends the signed amount of the token to msg.sender (203). An empty recovery is the zero address, which never equals the key (the constructor refuses zero). Nothing writes the key later and the contract is not a proxy. The owner's withdrawEther (259-264) sends ETH only. depositToken (143-164) needs no signature, so deposits still go in when claims fail. The claim is sent by the user it names, so the key's code does not run there by itself; warming the key changes the price, not the refusal. That claim names chain id 17000 (Holesky, a testnet) as its source; whether the key's holder still signs claims is not known. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on this signature, and the last claim was paid in November 2024.

### Checks

- eth_getCode at block 26,700,000: 4,894 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb75980d5a06416a86e73a023ee856be90f778659
- Sourcify for 0x220fa1bd7d3f9c777af26fbde2c953cb07d5fbc4: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
