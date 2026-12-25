---
id: connectionv3-4555ac13-signer-quorum
format: 2
title: "Cross-chain messages pass on two validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged validator keys and an executor's fake any message; a 3-of-4 Safe can upgrade the contract."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4555ac13d7338d9e671584c1d118c06b2a3c88ed"
  name: "ConnectionV3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4555ac13d7338d9e671584c1d118c06b2a3c88ed#code
  proxy_of: "0x5aa84590ffe6fe0f6b60eb03407d574951845b74"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check post-quantum validator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x5aa84590ffe6fe0f6b60eb03407d574951845b74"
  file: "contracts/connectionv3/Utils.sol"
  line: 25
  has: "return ecrecover(messageHash, v, r, s);"
  says: "each signature is recovered with the ecrecover precompile"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x5aa84590ffe6fe0f6b60eb03407d574951845b74"
  file: "contracts/connectionv3/ConnectionV3.sol"
  lines: [181, 189]
  has: "_isInArray(validatorSet, signer)"
  says: "a recovered address counts only if it is in the validator set"
  for:
  - evidence-1
  - what
- id: "count"
  source: "0x5aa84590ffe6fe0f6b60eb03407d574951845b74"
  file: "contracts/connectionv3/ConnectionV3.sol"
  lines: [195, 198]
  has: "signerCount >= threshold"
  says: "fewer matched validators than the threshold reverts"
  for:
  - evidence-1
  - what
- id: "owner"
  call: "0x4555ac13d7338d9e671584c1d118c06b2a3c88ed"
  fn: "owner()(address)"
  is: "0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f"
  says: "the owner is a live contract account, a Safe"
  for:
  - evidence-2
- id: "safe-threshold"
  call: "0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner Safe needs 3 signatures"
  for:
  - evidence-2
- id: "threshold"
  call: "0x4555ac13d7338d9e671584c1d118c06b2a3c88ed"
  fn: "getValidatorThreshold()(uint8)"
  is: "2"
  says: "both validators must sign"
  for:
  - what
- id: "validators"
  call: "0x4555ac13d7338d9e671584c1d118c06b2a3c88ed"
  fn: "listValidators()(address[])"
  is: ["0xdcade7fa0ab482a7e6de2eb2d8f7b1ed9174b7c1", "0x711572af5a92bdafc97c65ea3f6b2619703038a2"]
  says: "two validators are stored"
  for:
  - what
- id: "rotate"
  source: "0x5aa84590ffe6fe0f6b60eb03407d574951845b74"
  file: "contracts/connectionv3/ConnectionV3.sol"
  lines: [81, 104]
  has: "external onlyOwner"
  says: "updateValidators lets the owner replace the validator set"
  for:
  - justification
  - action
- id: "not-hub"
  call: "0x4555ac13d7338d9e671584c1d118c06b2a3c88ed"
  fn: "chainId()(uint256)"
  is: 2
  says: "this deployment's chainId is 2, not the hub's 146, so the global validator set applies"
  for:
  - notes
- id: "executor-gate"
  source: "0x5aa84590ffe6fe0f6b60eb03407d574951845b74"
  file: "contracts/connectionv3/ConnectionV3.sol"
  line: 159
  has: "require(executors[tx.origin], \"unauthorized executor\");"
  says: "verifyMessage runs only when the transaction comes from a listed executor"
  for:
  - what
  - notes
- id: "upgrade"
  source: "0x5aa84590ffe6fe0f6b60eb03407d574951845b74"
  file: "contracts/connectionv3/ConnectionV3.sol"
  line: 64
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: "the owner can upgrade the contract"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: verifyMessage recovers with ecrecover (Utils.sol 25) and counts stored validators to threshold 2 (181-198), from a listed executor (159); global set applies at chainId 2; owner is a 3-of-4 Safe"
  claims: "a041c25051653280d60d4f18b641918897609ad33a1a390c3c45326834984db1"
related:
- connectionv3-4555ac13-rotate-signer-before-migrating
---

## What happens

This contract accepts a message from another chain when both of its validators have signed it with ECDSA and a listed executor sends it. A quantum attacker who derives those keys can deliver a fake message to the contracts that trust it.

## Evidence

- The [verified source](https://etherscan.io/address/0x5aa84590ffe6fe0f6b60eb03407d574951845b74#code) recovers each signature with ecrecover and counts it only if it is a stored validator.
- The [owner](https://etherscan.io/address/0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f), a 3-of-4 Safe, can replace the validator set with updateValidators.

## Reviewer notes

### Mechanism

verifyMessage (ConnectionV3.sol lines 152-199) requires that the transaction comes from a listed executor (line 159), marks the message processed, then recovers each signature with ecrecover (Utils.sol line 25) and counts distinct signers in the validator set (lines 181-189) until the threshold (lines 195-198). Per-chain sets apply only on the hub chain (146); this deployment's chainId is 2, so the global set applies: two validators, threshold 2. Nothing pauses it. The owner, a 3-of-4 Safe, replaces validators (lines 81-104) and upgrades (line 64). Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner Safe.

### Checks

- eth_getCode at block 26,700,000: 212 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5aa84590ffe6fe0f6b60eb03407d574951845b74
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f
- the verified source of 0x5aa84590ffe6fe0f6b60eb03407d574951845b74 can upgrade: _authorizeUpgrade in ConnectionV3 does not always revert
- Etherscan for 0x4555ac13d7338d9e671584c1d118c06b2a3c88ed: verified, name ERC1967Proxy
- Etherscan for 0x5aa84590ffe6fe0f6b60eb03407d574951845b74: verified, name ConnectionV3
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mechanism written from the source, with the executor gate and the global validator set.
