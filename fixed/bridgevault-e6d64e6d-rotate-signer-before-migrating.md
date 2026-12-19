---
id: bridgevault-e6d64e6d-rotate-signer-before-migrating
format: 2
title: BridgeVault operators must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an operator moves to real code; the owner can replace that operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f'
  name: BridgeVault
  code: verified
  code_url: https://etherscan.io/address/0xa626ae844aaf91e9b299fa55270d1dceb82b9300#code
  proxy_of: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  copies: 1
  upgradeable: 'yes'
  admin: '0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any operator with replaceOperator before that operator's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  file: src/BridgeVault.sol
  line: 25
  has: contract BridgeVault
  says: the code behind the proxy is the contract BridgeVault
  for:
  - name
- id: impl
  storage: '0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  says: the proxy's implementation slot names the BridgeVault code
  for:
  - proxy_of
- id: owner
  call: '0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f'
  fn: owner()(address)
  is: '0x39b84492b94ff2ea7e16d602ffe4a4d3439f6fb3'
  says: the owner read through the proxy
  for:
  - action
  - admin
  - justification
  - upgradeable
- id: upg
  source: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  file: src/BridgeVault.sol
  line: 308
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the implementation
  for:
  - upgradeable
- id: ecdsa
  source: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  file: src/BridgeVault.sol
  line: 328
  has: address signer = ecrecover(hash, v, r, s);
  says: each withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  file: src/BridgeVault.sol
  lines:
  - 190
  - 192
  has: require(isOperator[signer], "SIGNER_NOT_OPERATOR");
  says: every recovered address must be a registered operator, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  file: src/BridgeVault.sol
  lines:
  - 164
  - 175
  has: ) external whenNotPaused {
  says: claimWithdrawal is blocked only when paused, and by recipient, burn and signature-count requirements
  for:
  - notes
- id: paused
  call: '0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: thr
  call: '0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f'
  fn: threshold()(uint8)
  is: 2
  says: two operator signatures are required
  for:
  - what
- id: opn
  call: '0xe6d64e6db44c0b38ba2c58149ac7840d8d769b9f'
  fn: operatorCount()(uint256)
  is: 5
  says: five operators are registered
  for:
  - what
- id: rep
  source: '0xa626ae844aaf91e9b299fa55270d1dceb82b9300'
  file: src/BridgeVault.sol
  lines:
  - 241
  - 258
  has: function replaceOperator(address oldOp, address newOp) external onlyOwner {
  says: the owner can replace an operator
  for:
  - action
  - justification
- id: c0
  code: '0xe4b0ba8b708316deb27d6e3a50bf4ed69ac72b26'
  is: empty
  says: this operator account holds no code
  for:
  - notes
- id: n0
  nonce: '0xe4b0ba8b708316deb27d6e3a50bf4ed69ac72b26'
  is: 0
  says: this operator account has sent no transaction
  for:
  - notes
- id: c1
  code: '0x239fa21ede605f8d66635d7dfb6b58baf1aea1dd'
  is: empty
  says: this operator account holds no code
  for:
  - notes
- id: n1
  nonce: '0x239fa21ede605f8d66635d7dfb6b58baf1aea1dd'
  is: 0
  says: this operator account has sent no transaction
  for:
  - notes
- id: c2
  code: '0x4d47cbd64f61de3de5a330ab400738325ff99a8d'
  is: empty
  says: this operator account holds no code
  for:
  - notes
- id: n2
  nonce: '0x4d47cbd64f61de3de5a330ab400738325ff99a8d'
  is: 0
  says: this operator account has sent no transaction
  for:
  - notes
- id: c3
  code: '0xff60d93b44815ccc92d7f31d6dbad449e98d86f6'
  is: empty
  says: this operator account holds no code
  for:
  - notes
- id: n3
  nonce: '0xff60d93b44815ccc92d7f31d6dbad449e98d86f6'
  is: 0
  says: this operator account has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe6d64e6d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a proxy''s stored signer checked by bare ecrecover (no ERC-1271 branch)
    that its owner can replace; the signer''s account state and the live/dormant state are stated from checks; refuter
    agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithdrawal (BridgeVault.sol:164-192, 328) needs threshold 2 ecrecover signers in isOperator; not paused, 5 operators; replaceOperator is onlyOwner (241-258)"
  claims: "c7d40e091d34e150b436c5160ebe2f58431c3e39e4b6880b43797191bcd76895"
related: []
---

## What happens

The vault pays out a withdrawal when two registered operators sign it with ECDSA. An operator whose account takes real code stops counting. It is live: not paused, five operators registered.

## Evidence

- [claimWithdrawal](https://etherscan.io/address/0xa626ae844aaf91e9b299fa55270d1dceb82b9300#code) recovers each signature with ecrecover and requires a registered operator.

## Reviewer notes

### Mechanism

ecdsa and loop: each signature is recovered and the result must be a registered operator. guard: only the pause state and the listed requirements block the call. rep: the owner replaces an operator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 branch: loop shows the recovered address is only matched against the registered operators.
- Ruled out: four listed operators have no code (c0-c3) and no transactions (n0-n3).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
