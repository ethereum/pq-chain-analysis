---
id: prismbridge-15da62ca-signer-key
format: 2
title: "Ethernal Elves bridge credits tokens on one ECDSA key"
status: candidate
severity: LOW
justification: "The bridge is closed and Elves takes no credits from it; its admin could reopen both."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x15da62caae17bc3b526483897a14196c43377c72"
  name: "PrismBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x15da62caae17bc3b526483897a14196c43377c72#code
  proxy_of: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7779f54e74fd020f25679d9af568e5ca9eed7901"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the bridge closed, or upgrade it to check a post-quantum signature first."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 179
  has: "address signer = ecrecover(_hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 180
  has: "return signer == validator;"
  says: "the recovered address must equal the stored validator"
  for:
  - evidence-1
  - what
- id: "validator"
  storage: "0x15da62caae17bc3b526483897a14196c43377c72"
  slot: "0x1"
  is: "0x0000000000000000000000005a5f094437df669a2ec79a99589bb0e7aa9c26bb"
  says: "the stored validator is 0x5a5f...26bb, not unset"
  for:
  - evidence-1
- id: "closed"
  call: "0x15da62caae17bc3b526483897a14196c43377c72"
  fn: "isBridgeOpen()(bool)"
  is: false
  says: "the bridge is closed at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "not-auth"
  call: "0xa351b769a01b445c04aa1b8e6275e03ec05c1e75"
  fn: "auth(address)(bool)"
  args: ["0x15da62caae17bc3b526483897a14196c43377c72"]
  is: false
  says: "Elves does not authorize the bridge"
  for:
  - evidence-2
  - justification
  - action
- id: "path-tokens"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 105
  has: "require(_isSignedByValidator(encodeTokenForSignature("
  says: "transferTokensIn requires the validator's signature for each item"
  for:
  - what
- id: "admin"
  call: "0x15da62caae17bc3b526483897a14196c43377c72"
  fn: "admin()(address)"
  is: "0xe7af77629e7eced41c7b7490ca9c4788f7c385e5"
  says: "the bridge's admin at the block"
  for:
  - justification
  - action
- id: "team"
  source: "0x3e387f099a15ae749dc18ad2e1238a73c9289019"
  file: "contracts/PrismBridge.sol"
  line: 12
  has: "The Ethernal Elves Gasles multichain bridge"
  says: "the verified source names the Ethernal Elves bridge"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- prismbridge-15da62ca-rotate-signer-before-migrating
---

## What happens

This bridge credits game tokens and Elves when one stored validator has signed the transfer with ECDSA. It is closed, and Elves no longer accepts its credits. If the admin reopens both, a quantum attacker who derives that key can credit itself tokens.

## Evidence

- [The validator check](https://etherscan.io/address/0x3e387f099a15ae749dc18ad2e1238a73c9289019#code) recovers each signature with ecrecover and accepts it only if it equals the stored validator.
- [The bridge](https://etherscan.io/address/0x15da62caae17bc3b526483897a14196c43377c72) is closed, and [Elves](https://etherscan.io/address/0xa351b769a01b445c04aa1b8e6275e03ec05c1e75#code) doesn't authorize it.

## Reviewer notes

### Mechanism

For each item they reject a signature byte string already used, then call _isSignedByValidator on an Ethereum signed-message hash of the item. _isSignedByValidator reads r, s and v from the bytes, calls ecrecover and returns signer == validator, where validator is a storage variable. setAddresses (onlyOwner: admin == msg.sender) writes both elves and validator; flipActiveStatus (onlyOwner) toggles isBridgeOpen. The proxy's ProxyAdmin 0x7779...7901 is owned by the same admin account, so the code can also be upgraded. Rated LOW (exposure rubric): nothing can be credited through the check at the block.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x3e387f099a15ae749dc18ad2e1238a73c9289019
- EIP-1967 admin slot at block 26,700,000: 0x7779f54e74fd020f25679d9af568e5ca9eed7901
- Sourcify for 0x15da62caae17bc3b526483897a14196c43377c72: verified, name TransparentUpgradeableProxy
- Sourcify for 0x3e387f099a15ae749dc18ad2e1238a73c9289019: verified, name PrismBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
