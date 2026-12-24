---
id: xreservebridge-1043127c-signer-key
format: 2
title: "USDC bridge entry accepts deposits one ECDSA key has signed"
status: candidate
severity: LOW
justification: "A forged signature only admits the sender's own deposit; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x1043127ced06d967c97d0881946c529410234b60"
  name: "XReserveBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1043127ced06d967c97d0881946c529410234b60#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xad938b235df9db4aad9963f84b451d834a871153"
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
  source: "0x1043127ced06d967c97d0881946c529410234b60"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 76
  has: "if (_signerAddress != ECDSA.recover(hash, signature)) {"
  says: "fundsInXReserve recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x1043127ced06d967c97d0881946c529410234b60"
  file: "ethereum/contracts/XReserveBridge.sol"
  line: 148
  has: "function setSignerAddress"
  says: "setSignerAddress changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x1043127ced06d967c97d0881946c529410234b60"
  fn: "getSignerAddress()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
  says: "The signer it keeps in storage is 0xad938b235df9db4aad9963f84b451d834a871153 at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x1043127ced06d967c97d0881946c529410234b60"
  fn: "owner()(address)"
  is: "0xad938b235df9db4aad9963f84b451d834a871153"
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
- xreservebridge-1043127c-rotate-signer-before-migrating
---

## What happens

This contract sends a user's USDC on to another chain, and takes the deposit only when one stored key has signed its terms with ECDSA. A quantum attacker who derives that key can set the terms, such as the fee, of its own deposit. It can't take others' funds.

## Evidence

- [fundsInXReserve](https://etherscan.io/address/0x1043127ced06d967c97d0881946c529410234b60#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [setSignerAddress](https://etherscan.io/address/0x1043127ced06d967c97d0881946c529410234b60#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

fundsInXReserve (ethereum/contracts/XReserveBridge.sol, line 64) recovers a signer on line 76 and tests it on line 76 against the signer it keeps in storage (getSignerAddress() returns 0xad938b235df9db4aad9963f84b451d834a871153). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (ethereum/contracts/XReserveBridge.sol, line 148) writes it. Rated LOW (exposure rubric): the signature only sets the terms of the sender's own deposit.

### Checks

- eth_getCode at block 26,700,000: 5,945 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xad938b235df9db4aad9963f84b451d834a871153
- Sourcify for 0x1043127ced06d967c97d0881946c529410234b60: verified, name XReserveBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
