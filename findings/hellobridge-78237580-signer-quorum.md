---
id: hellobridge-78237580-signer-quorum
format: 2
title: "HelloBridge pays HELLO claims on two signers' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys claim the HELLO held; the owner, a 1-of-2 Safe, can move the tokens to a new bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7823758064403089f2500e10b58ad75536b868af"
  name: "HelloBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7823758064403089f2500e10b58ad75536b868af#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xeeab090ae215cb15d40f70e1f53eb8f34210dc09"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Migrate the tokens to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x7823758064403089f2500e10b58ad75536b868af"
  file: "contracts/HelloBridge.sol"
  line: 221
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "recoverSigner recovers the signer with ecrecover"
  for:
  - evidence-1
  - what
- id: "cmp"
  source: "0x7823758064403089f2500e10b58ad75536b868af"
  file: "contracts/HelloBridge.sol"
  lines: [338, 344]
  has: "if (recoverSigner(ethSignedHash, signature2) != withdrawSigner2) {"
  says: "claimFromChain reverts unless the two signatures recover to withdrawSigner1 and withdrawSigner2"
  for:
  - evidence-1
  - what
- id: "set1-src"
  source: "0x7823758064403089f2500e10b58ad75536b868af"
  file: "contracts/HelloBridge.sol"
  lines: [416, 422]
  has: "withdrawSigner1 = _withdrawSigner;"
  says: "the owner-only setWithdrawSigner replaces the first signer"
  for:
  - evidence-2
- id: "set2-src"
  source: "0x7823758064403089f2500e10b58ad75536b868af"
  file: "contracts/HelloBridge.sol"
  lines: [424, 430]
  has: "withdrawSigner2 = _withdrawSigner2;"
  says: "the owner-only setWithdrawSigner2 replaces the second signer"
  for:
  - evidence-2
- id: "owner"
  storage: "0x7823758064403089f2500e10b58ad75536b868af"
  slot: 0
  is: "0x000000000000000000000000eeab090ae215cb15d40f70e1f53eb8f34210dc09"
  says: "the owner is the Safe 0xeeab...dc09"
  for:
  - evidence-2
  - justification
  - action
- id: "threshold"
  call: "0xeeab090ae215cb15d40f70e1f53eb8f34210dc09"
  fn: "getThreshold()(uint256)"
  args: []
  is: 1
  says: "the owner Safe needs one owner's approval"
  for:
  - evidence-2
- id: "held"
  call: "0x411099c0b413f4feddb10edf6a8be63bd321311c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7823758064403089f2500e10b58ad75536b868af"]
  is: 840708256314097723340937532
  says: "it holds 840,708,256.31 TransparentUpgradeableProxy -> 0xbe37a2a9d4e3b0d93f0313957c5ea9c44edb205f Hello at the block"
  for:
  - what
  - whose
- id: "claim-open"
  call: "0x7823758064403089f2500e10b58ad75536b868af"
  fn: "claimPaused()(bool)"
  args: []
  is: false
  says: "claims are not paused"
  for:
  - what
- id: "rescue"
  source: "0x7823758064403089f2500e10b58ad75536b868af"
  file: "contracts/HelloBridge.sol"
  lines: [490, 501]
  has: "function migrateBridge(address bridgeAddress) external onlyOwner {"
  says: "the owner can move the whole HELLO balance to a new bridge once paused"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x7823758064403089f2500e10b58ad75536b868af"
  fn: "owner()(address)"
  is: "0xeeab090ae215cb15d40f70e1f53eb8f34210dc09"
  says: "the owner at the block, a contract"
  for:
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: claimFromChain requires two ecrecover results (221) to equal withdrawSigner1 and 2 (338-344); claims not paused; holds 840.7M HELLO; the owner is a 1-of-2 Safe that can migrate"
  claims: "c33cc00e7f371c3342a5d1d055b6a716b4e68c7313c1663d2838fbd22d3a0f4a"
related:
- hellobridge-78237580-rotate-signer-before-migrating
---

## What happens

This bridge pays a HELLO claim when two stored keys have signed it with ECDSA. A quantum attacker who derives both keys can claim all the HELLO the bridge holds.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x7823758064403089f2500e10b58ad75536b868af#code) requires two signatures recovered with ecrecover to equal withdrawSigner1 and withdrawSigner2.
- The owner replaces each signer with [setWithdrawSigner and setWithdrawSigner2](https://etherscan.io/address/0x7823758064403089f2500e10b58ad75536b868af#code); the owner is a 1-of-2 Safe.

## Reviewer notes

### Mechanism

claimFromChainSolana (lines 360-407) is callable only by the adaptor and checks the same two signers (lines 387-393). setWithdrawSigner and setWithdrawSigner2 (lines 416-430) are onlyOwner and overwrite either signer. The owner is a Safe 1.4.1 with threshold 1 and two EOA owners that have sent transactions. migrateBridge (lines 490-501) lets the owner move all HELLO to a new bridge once deposits and claims are paused, so tokens are not locked if a signer breaks. Rated MEDIUM (exposure rubric, step 3): the owner can migrate the tokens to a new contract.

### Checks

- eth_getCode at block 26,700,000: 6,207 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xeeab090ae215cb15d40f70e1f53eb8f34210dc09
- Sourcify for 0x7823758064403089f2500e10b58ad75536b868af: verified, name HelloBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
