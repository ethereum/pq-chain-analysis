---
id: polcbridgeminter-5d56de24-signer-key
format: 2
title: "POLC bridge pays withdrawals on one stored ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged key pulls POLC from the vault that approved the bridge; a manager can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  name: "POLCBridgeMinter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "vhead"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 102
  has: "function verifyTXCall(bytes32 _taskHash, bytes memory _sig) public view returns (bool valid) {"
  says: "the signature check function's header"
  for:
  - evidence-1
- id: "compare"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 104
  has: "if (mSigner == signer) {"
  says: "the recovered address is compared with the stored signer"
  for:
  - evidence-1
  - what
- id: "signer-decl"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 83
  has: "address signer;"
  says: "the stored signer declaration"
  for:
  - evidence-1
- id: "setter"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 142
  has: "function setSigner (address _signer) public onlyManagers {"
  says: "the setter's header and guard"
  for:
  - evidence-2
  - justification
  - action
- id: "guard"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 8
  has: "require(managers[msg.sender] == true, \"Caller is not manager\");"
  says: "the guard requires the caller to be listed in the managers mapping"
  for:
  - evidence-2
  - justification
  - action
- id: "vbody"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  lines: [102, 109]
  has: "ECDSA.recover(ECDSA.toEthSignedMessageHash(_taskHash), _sig)"
  says: "the whole signature check function recovers with the ECDSA library"
  for:
  - what
- id: "wverify"
  source: "0x5d56de244ec928c456a463c16c3a1037ffd0a8e9"
  file: "POLCBridgeMinter.sol"
  line: 115
  has: "bool txv = verifyTXCall(txHash, _sig);"
  says: "withdraw calls the signature check"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- polcbridgeminter-5d56de24-rotate-signer-before-migrating
---

## What happens

This bridge pays a POLC withdrawal when one stored key has signed it with ECDSA. A quantum attacker who derives that key can have withdrawals paid to itself, from whatever tokens the bridge may spend.

## Evidence

- [Source](https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code) compares the recovered address with the stored signer.
- [Source](https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code) lets the managers mapping's accounts replace the signer.

## Reviewer notes

### Mechanism

withdraw (whead, wverify) calls the signature check (vhead, vbody), which compares the recovered address with the stored signer (compare, signer-decl, signer-read). setSigner replaces it behind the managers guard (setter, setter-body, guard). Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 4,385 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x5d56de244ec928c456a463c16c3a1037ffd0a8e9: verified, name POLCBridgeMinter
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
