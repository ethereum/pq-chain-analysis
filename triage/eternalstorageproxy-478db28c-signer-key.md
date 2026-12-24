---
id: eternalstorageproxy-478db28c-signer-key
format: 2
title: "Bridge collects one validator's ECDSA signatures for the other side"
status: candidate
severity: LOW
justification: "A forged validator key can publish signatures here, but the contract pays nothing out on them."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x478db28ca423aaf5d94dafe45bde161acc6e346c"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x478db28ca423aaf5d94dafe45bde161acc6e346c#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Replace the validator check on both sides with a post-quantum one."
evidence_level: source
checks:
- id: "sub"
  source: "0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7"
  file: "ForeignBridge.sol"
  lines: [425, 456]
  has: "function submitSignature(bytes signature, bytes message) external onlyValidator {"
  says: "the whole submitSignature function: it is limited to validators and checks the signature as the lines read"
  for:
  - evidence-1
- id: "cmp"
  source: "0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7"
  file: "ForeignBridge.sol"
  line: 428
  has: "require(msg.sender == Message.recoverAddressFromSignedMessage(signature, message));"
  says: "submitSignature requires the caller to equal the address recovered from the signature"
  for:
  - evidence-1
  - what
- id: "add"
  source: "0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b"
  file: "BridgeValidators.sol"
  line: 153
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "addValidator carries the onlyOwner modifier"
  for:
  - evidence-2
  - justification
  - action
- id: "remove"
  source: "0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b"
  file: "BridgeValidators.sol"
  line: 161
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "removeValidator carries the onlyOwner modifier"
  for:
  - evidence-2
- id: "guard"
  source: "0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b"
  file: "BridgeValidators.sol"
  lines: [93, 96]
  has: "require(msg.sender == owner());"
  says: "the onlyOwner modifier compares the caller with owner()"
  for:
  - evidence-2
- id: "recover"
  source: "0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7"
  file: "ForeignBridge.sol"
  lines: [126, 138]
  has: "return ecrecover(hashMessage(message), uint8(v), r, s);"
  says: "the whole recovery function recovers the address with ecrecover"
  for:
  - what
- id: "count"
  call: "0x47d8501361a71814d0bcf8ed3ae5d523e1a02f2b"
  fn: "validatorCount()(uint256)"
  is: "1"
  says: "the validator count reads 1"
  for:
  - what
- id: "removereq"
  source: "0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b"
  file: "BridgeValidators.sol"
  line: 162
  has: "require(validatorCount() > requiredSignatures());"
  says: "removeValidator requires the count to exceed the required signatures"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- eternalstorageproxy-478db28c-rotate-signer-before-migrating
---

## What happens

This side of a bridge collects validators' ECDSA signatures on transfers that are paid on the other chain. A quantum attacker who derives the only validator's key can publish a signature for a transfer that never happened. Nothing is paid out here on it.

## Evidence

- [submitSignature](https://etherscan.io/address/0xbfdc334f4f4934b0f9d1e2281b74cee8040395d7#code) requires the caller to equal the address recovered from the signature.
- [addValidator and removeValidator](https://etherscan.io/address/0x4e6bc3e120e5ef29459ecdf351bbe70596976c1b#code) carry the onlyOwner modifier of the validator contract.

## Reviewer notes

### Mechanism

sub, cmp, recover: submitSignature compares the address ecrecover returns with the caller; onlyval asks the validator contract (vc) whether the caller is a validator (isval, count, added, vcode, vnonce). The set changes through add and remove, guarded by guard and owner (ocode, onon); removereq and req show a removal needs the count above the required signatures. Rated LOW (exposure rubric): the function records a signature, and nothing is paid out here on it.

### Checks

- eth_getCode at block 26,700,000: 1,170 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x478db28ca423aaf5d94dafe45bde161acc6e346c: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
