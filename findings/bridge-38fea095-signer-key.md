---
id: bridge-38fea095-signer-key
format: 2
title: "Bridge takes ETH deposits one stored ECDSA key has signed"
status: confirmed
severity: LOW
justification: "A forged signature only sets the terms of the sender's own deposit; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x38fea0959656ff4009a8d807adaa5247dbfeb590"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x38fea0959656ff4009a8d807adaa5247dbfeb590#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd6595f4e1cd11d48f798327ca647bbe716e478fb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature in the next version of this contract."
evidence_level: source
checks:
- id: "recover"
  source: "0x38fea0959656ff4009a8d807adaa5247dbfeb590"
  file: "contracts/main/Bridge.sol"
  line: 221
  has: "return digest.recover(signature) == authorizedAddress;"
  says: "checkSignature recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x38fea0959656ff4009a8d807adaa5247dbfeb590"
  file: "contracts/main/Authorizable.sol"
  line: 22
  has: "function setAuthorizedAddress"
  says: "setAuthorizedAddress changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x38fea0959656ff4009a8d807adaa5247dbfeb590"
  fn: "authorizedAddress()(address)"
  is: "0xc9916521c0f254864bedbc30e76339da44b447af"
  says: "The signer it keeps in storage is 0xc9916521c0f254864bedbc30e76339da44b447af at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x38fea0959656ff4009a8d807adaa5247dbfeb590"
  fn: "owner()(address)"
  is: "0xd6595f4e1cd11d48f798327ca647bbe716e478fb"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "enabled"
  call: "0x38fea0959656ff4009a8d807adaa5247dbfeb590"
  fn: "isEnabled()(bool)"
  is: true
  says: "deposits are enabled at the block"
  for:
  - notes
- id: "release-direct"
  source: "0x38fea0959656ff4009a8d807adaa5247dbfeb590"
  file: "contracts/main/Bridge.sol"
  lines: [166, 172]
  has: ") external onlyAuthorized {"
  says: "release pays out ETH on a call from the authorized address, with no signature"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature (line 221) compares an ECDSA-recovered signer with authorizedAddress and gates only initiate's deposit terms; release is onlyAuthorized; enabled at the block"
  claims: "f071e74a9d1d7c90c4ca9c0161f93c98fbe4a86e6d2aed46a4fe68ae8957c56f"
related:
- bridge-38fea095-rotate-signer-before-migrating
---

## What happens

This bridge takes a user's ETH for another chain when one stored key has signed the deposit's terms with ECDSA. A quantum attacker who derives that key can sign itself a better payout for its own deposit. The signature takes nothing from others here.

## Evidence

- [checkSignature](https://etherscan.io/address/0x38fea0959656ff4009a8d807adaa5247dbfeb590#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setAuthorizedAddress](https://etherscan.io/address/0x38fea0959656ff4009a8d807adaa5247dbfeb590#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

checkSignature (contracts/main/Bridge.sol, line 195) recovers a signer on line 221 and tests it on line 221 against the signer it keeps in storage (authorizedAddress() returns 0xc9916521c0f254864bedbc30e76339da44b447af). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedAddress (contracts/main/Authorizable.sol, line 22) writes it. initiate (lines 118-164) runs while isEnabled, which is true at the block. ETH leaves only by release (lines 166-188), a direct call from the authorized account, not a checked signature. Rated LOW (exposure rubric, step 1): the signature only sets the terms of the sender's own deposit; what is paid on the other chain is out of this contract's reach.

### Checks

- eth_getCode at block 26,700,000: 5,932 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xd6595f4e1cd11d48f798327ca647bbe716e478fb
- Etherscan for 0x38fea0959656ff4009a8d807adaa5247dbfeb590: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Value: 180 wei at the block; nothing priced.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the enabled flag read and the direct release path noted.
