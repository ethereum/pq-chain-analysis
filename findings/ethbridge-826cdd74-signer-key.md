---
id: ethbridge-826cdd74-signer-key
format: 2
title: "EthBridge pays its token out on one stored ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws the E$P held; the owner can switch the signer but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x826cdd742f81879686a670d5247df471bc58a01b"
  name: "EthBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x826cdd742f81879686a670d5247df471bc58a01b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the tokens to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x826cdd742f81879686a670d5247df471bc58a01b"
  file: "contracts/EthBridge.sol"
  line: 168
  has: "return recoverSigner(ethSignedMessageHash, signature) == _signer;"
  says: "the recovered address must equal the signer passed in"
  for:
  - evidence-1
  - what
- id: "ecrecover"
  source: "0x826cdd742f81879686a670d5247df471bc58a01b"
  file: "contracts/EthBridge.sol"
  line: 178
  has: "return ecrecover(_ethSignedMessageHash, v, r, s);"
  says: "the signature is recovered with the ecrecover precompile"
  for:
  - evidence-1
- id: "checksig"
  source: "0x826cdd742f81879686a670d5247df471bc58a01b"
  file: "contracts/EthBridge.sol"
  line: 93
  has: "return verify(signer, _add, network, _amount, _token, _nonce, _sig );"
  says: "checkSig verifies against the stored signer"
  for:
  - evidence-1
- id: "deposit"
  source: "0x826cdd742f81879686a670d5247df471bc58a01b"
  file: "contracts/EthBridge.sol"
  lines: [52, 55]
  has: "require(checkSig(msg.sender, _amount, _token, _nonce, _sig));"
  says: "a deposit needs the signer's signature"
  for:
  - evidence-1
- id: "setter"
  source: "0x826cdd742f81879686a670d5247df471bc58a01b"
  file: "contracts/EthBridge.sol"
  lines: [47, 50]
  has: "function setSigner(address _signer) onlyOwner public returns (bool){"
  says: "the owner can replace the stored signer"
  for:
  - evidence-2
- id: "setcall"
  call: "0x826cdd742f81879686a670d5247df471bc58a01b"
  fn: "setSigner(address)(bool)"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24"
  is: true
  says: "setSigner called by the owner succeeds at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  call: "0x826cdd742f81879686a670d5247df471bc58a01b"
  fn: "owner()(address)"
  is: "0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "withdraw"
  source: "0x826cdd742f81879686a670d5247df471bc58a01b"
  file: "contracts/EthBridge.sol"
  lines: [68, 73]
  has: "require(checkSig(msg.sender, _amount, _txnNonce, _nonce, _sig), \"Faild Verify Signature\");"
  says: "a withdrawal needs the signer's signature before the token transfer"
  for:
  - what
- id: "held"
  call: "0xebd880564d73566b7479801ed6c17d1c395decb4"
  fn: "balanceOf(address)(uint256)"
  args: ["0x826cdd742f81879686a670d5247df471bc58a01b"]
  is: 29678882569472163483881462518
  says: "it holds 29,678,882,569.47 EspToken at the block"
  for:
  - what
  - whose
- id: "active"
  call: "0x826cdd742f81879686a670d5247df471bc58a01b"
  fn: "isActive()(bool)"
  is: true
  says: "the bridge is active at the block"
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawFromBridge needs checkSig against the stored signer (68-73, 93), recovered with ecrecover (178); active; holds 29.68B E$P; setSigner from the owner succeeds"
  claims: "323c33b0c7bd4536674152536dab5234f9ad0e0f2309519ebd8523e57eb24b13"
related:
- ethbridge-826cdd74-rotate-signer-before-migrating
---

## What happens

This bridge pays out E$P Token when one stored key signs the withdrawal with ECDSA. A quantum attacker who derives that key can withdraw all the E$P the bridge holds.

## Evidence

- [depostToBridge and withdrawFromBridge](https://etherscan.io/address/0x826cdd742f81879686a670d5247df471bc58a01b#code) require a signature that ecrecover maps to the stored signer.
- [setSigner](https://etherscan.io/address/0x826cdd742f81879686a670d5247df471bc58a01b#code) lets the [owner](https://etherscan.io/address/0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24) replace the signer.

## Reviewer notes

### Mechanism

depostToBridge (line 55) and withdrawFromBridge (line 71) call checkSig, which passes the stored signer (slot 1) to verify (line 93). setSigner (lines 47-50, onlyOwner) replaces the signer. At the block the bridge is active (isActive true), the signer 0x8188...0291 is an account without code that has sent no transaction, and the owner 0x3fb4...fc24 is an account without code with nonce 298; a call of setSigner from the owner returns true and from the signer reverts. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 6,940 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x3fb4b0def57fd5a0b3de53bc1311fb1f95d9fc24
- Sourcify for 0x826cdd742f81879686a670d5247df471bc58a01b: verified, name EthBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
