---
id: mchgumgatewayv11-32e64e75-signer-key
format: 2
title: "MCH GUM gateway releases tokens on one ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key passes any release; the owner can replace the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  name: "MCHGUMGatewayV11"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32e64e75091d13c64f11db67ea94ac16951629b9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a gateway that checks a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 600
  has: "address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(_message), _signature);"
  says: "validateSig recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 601
  has: "return (signer == validater);"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  file: "MCHGUMGatewayV11.sol"
  line: 415
  has: "function setValidater"
  says: "setValidater changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "validater()(address)"
  is: "0x35c5fd312ef06b88ae7d2f9928dbebf486d0784d"
  says: "The signer it keeps in storage is 0x35c5fd312ef06b88ae7d2f9928dbebf486d0784d at the block"
  for:
  - what
- id: "owner-now"
  call: "0x32e64e75091d13c64f11db67ea94ac16951629b9"
  fn: "owner()(address)"
  is: "0xe7af11370c3bab51230d8307454350bdf6d68f4a"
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
- mchgumgatewayv11-32e64e75-rotate-signer-before-migrating
---

## What happens

This gateway acts on a transfer from another chain when one stored validator key has signed it with ECDSA. A quantum attacker who derives that key can have the gateway pay out or mint tokens to itself.

## Evidence

- [validateSig](https://etherscan.io/address/0x32e64e75091d13c64f11db67ea94ac16951629b9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setValidater](https://etherscan.io/address/0x32e64e75091d13c64f11db67ea94ac16951629b9#code) changes the signer.

## Reviewer notes

### Mechanism

validateSig (MCHGUMGatewayV11.sol, line 598) recovers a signer on line 600 and tests it on line 601 against the signer it keeps in storage (validater() returns 0x35c5fd312ef06b88ae7d2f9928dbebf486d0784d). Neither isValidSignature selector is in the code, so that account is never asked. setValidater (MCHGUMGatewayV11.sol, line 415) writes it. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 13,240 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe7af11370c3bab51230d8307454350bdf6d68f4a
- Sourcify for 0x32e64e75091d13c64f11db67ea94ac16951629b9: verified, name MCHGUMGatewayV11
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
