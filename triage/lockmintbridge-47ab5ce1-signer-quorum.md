---
id: lockmintbridge-47ab5ce1-signer-quorum
format: 2
title: "Lock-and-mint bridge mints on two signers' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys mint bridged tokens; an admin can replace signers but not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  name: "LockMintBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4#code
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
impact: funds-loss
action: "Hand the minting right to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "contracts/bridge/LockMintBridge.sol"
  line: 308
  has: "ethHash.recover(signatures[i])"
  says: "each signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
- id: "role"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "contracts/bridge/LockMintBridge.sol"
  line: 309
  has: "hasRole(SIGNER_ROLE, signer)"
  says: "the recovered address must hold the signer role"
  for:
  - what
  - evidence-1
- id: "mint"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "contracts/bridge/LockMintBridge.sol"
  line: 245
  has: "reg.wrapped.bridgeMint(recipient, amount)"
  says: "the bridge then mints the wrapped token"
  for:
  - what
  - evidence-1
- id: "need"
  call: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-2
- id: "count"
  call: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  fn: "signerCount()(uint256)"
  is: 2
  says: "two signers are set"
  for:
  - what
  - evidence-2
- id: "add"
  source: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  file: "contracts/bridge/LockMintBridge.sol"
  line: 155
  has: "onlyRole(DEFAULT_ADMIN_ROLE)"
  says: "the admin can add a signer"
  for:
  - justification
  - action
- id: "admin"
  call: "0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xf20c7a7ec13b326736dd34aeb036d4978f17ffc4"]
  is: 0
  says: "one account holds the admin role"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge mints wrapped tokens when both of its signers have signed a lock on the other chain with ECDSA. A quantum attacker who derives the two keys can mint wrapped tokens with nothing locked behind them. No lock has been carried over yet.

## Evidence

- [mintFromLock](https://etherscan.io/address/0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4#code) recovers each signature with ECDSA, requires the signer role, then mints.
- The bridge has [two signers](https://etherscan.io/address/0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4) and needs both.

## Reviewer notes

### Mechanism

mintFromLock calls _verifyFederationQuorum (lines 298 to 318): each signature is recovered over the eth-signed digest, must come from a holder of SIGNER_ROLE and may count once; threshold of them must sign. It then calls bridgeMint on the registered wrapped asset (line 245). addSigner, removeSigner and setThreshold belong to the default admin. The contract is no proxy. Rated MEDIUM (exposure rubric, step 3): a new bridge that the wrapped assets are handed to.

### Checks

- eth_getCode at block 26,700,000: 9,897 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x47ab5ce1fba3b429634bfd51c35cdccf51ffe8c4: verified, name LockMintBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
