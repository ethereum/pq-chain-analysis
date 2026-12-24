---
id: xreservebridge-0f9d7eb4-signer-key
format: 2
title: "Deposit bridge sets its terms on one forgeable ECDSA signature"
status: candidate
severity: LOW
justification: "Forging it only changes the terms of the caller's own deposit; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  name: "XReserveBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f9d7eb4e21f0ab2a286222e3108241678c592af#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xad938b235df9db4aad9963f84b451d834a871153"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a version that checks its deposit terms with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 79
  has: "if (_signerAddress != ECDSA.recover(hash, signature)) {"
  says: "fundsInXReserve recovers a signer with ECDSA"
  for: [what, evidence-1, justification, action]
- id: "signer"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  fn: "getSignerAddress()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
  says: "The signer it keeps in storage is 0xad938b235df9db4aad9963f84b451d834a871153 at the block"
  for: [what]
- id: "setter"
  source: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 151
  has: "function setSignerAddress"
  says: "setSignerAddress changes the signer"
  for: [evidence-2, justification]
- id: "pull"
  source: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 87
  has: "safeTransferFrom(msg.sender, address(this), params.amount);"
  says: "the tokens come from the caller"
  for: [what, justification]
- id: "set-signer"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  data: "0x046dc1660000000000000000000000000000000000000000000000000000000000000001"
  from: "0xad938b235df9db4aad9963f84b451d834a871153"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-2, justification]
- id: "set-signer-other"
  call: "0x0f9d7eb4e21f0ab2a286222e3108241678c592af"
  data: "0x046dc1660000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- xreservebridge-0f9d7eb4-rotate-signer-before-migrating
---

## What happens

This contract forwards a caller's own tokens to another chain on terms signed with ECDSA by one stored key. A quantum attacker who derives that key can sign the terms of its own deposits. Other people's funds aren't exposed.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x0f9d7eb4e21f0ab2a286222e3108241678c592af#code) recovers the terms' signer with ECDSA and requires the stored key.
- [setSignerAddress](https://etherscan.io/address/0x0f9d7eb4e21f0ab2a286222e3108241678c592af#code) lets the operator store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

fundsInXReserve (XReserveBridge.sol 67-112) recovers the signer of the hash of its terms and the sender with ECDSA (79), requires the stored signer, pulls the amount from the caller (87), keeps the commission and passes the rest to the reserve contract. A forged signature sets only the caller's commission and limits. setSignerAddress is the owner's. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 6,116 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xad938b235df9db4aad9963f84b451d834a871153
- Sourcify for 0x0f9d7eb4e21f0ab2a286222e3108241678c592af: verified, name XReserveBridge
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1
- Ruled out: another person's tokens: the contract pulls them from the caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
