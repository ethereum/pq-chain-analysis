---
id: hellobridge-9274b07a-signer-key
format: 2
title: "HelloBridge pays claims on two stored keys' forgeable signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys pay out what it holds; the owner Safe can replace both by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  name: "HelloBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum signatures instead of reopening this one."
evidence_level: source
checks:
- id: "recover"
  source: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  file: "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol"
  line: 152
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "ECDSA.recover recovers the signer with ecrecover"
  for: [evidence-1, what, justification, action]
- id: "cmp"
  source: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  file: "src/HelloBridge.sol"
  lines: [143, 149]
  has: "if (hash.toEthSignedMessageHash().recover(signature2) != withdrawSigner2) {"
  says: "claimFromChain reverts unless the two signatures recover to withdrawSigner1 and withdrawSigner2"
  for: [evidence-1, what, justification, action]
- id: "unpause-src"
  source: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  file: "src/HelloBridge.sol"
  lines: [225, 230]
  has: "function setPaused(bool depositPaused_, bool claimPaused_) external onlyOwner {"
  says: "the owner can lift the pause"
  for: [what]
- id: "set-store-src"
  source: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  file: "src/HelloBridge.sol"
  lines: [232, 243]
  has: "store = HelloBridgeStore(a_);"
  says: "the owner can point the bridge at another store"
  for: [what]
- id: "sig1"
  call: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  fn: "withdrawSigner1()(address)"
  args: []
  is: "0x2b68b27f36b1c44ec6c878a83c8a3f919c1d07e0"
  says: "the first withdraw signer is set"
  for: [what]
- id: "sig2"
  call: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  fn: "withdrawSigner2()(address)"
  args: []
  is: "0xb326779e07d9432c0e107ce2251eb54aee125831"
  says: "the second withdraw signer is set"
  for: [what]
- id: "claim-paused"
  call: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  fn: "claimPaused()(bool)"
  args: []
  is: true
  says: "claims are paused"
  for: [what]
- id: "store-other"
  call: "0x29e95a16c277b97d04de93655ce7c08d1480d410"
  fn: "bridgeContract()(address)"
  args: []
  is: "0x7823758064403089f2500e10b58ad75536b868af"
  says: "the store this bridge uses now accepts updates only from another bridge"
  for: [what]
- id: "owner"
  call: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  fn: "owner()(address)"
  args: []
  is: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
  says: "the owner is the Safe 0xc228...3259"
  for: [what]
- id: "set-signer"
  call: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  data: "0x7ccbfe7c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-2, justification, action]
- id: "set-signer-other"
  call: "0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd"
  data: "0x7ccbfe7c0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- hellobridge-9274b07a-rotate-signer-before-migrating
---

## What happens

This bridge pays a HELLO claim when two stored keys both signed it with ECDSA. It is paused and empty, and its owner Safe can reopen it. A quantum attacker who then derives both keys can sign claims of everything it holds.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd#code) recovers both signatures with ECDSA and reverts unless they match withdrawSigner1 and withdrawSigner2.
- The [owner](https://etherscan.io/address/0xc2285a8c0408d47e3b5e611ca3db078d51af3259), a Safe, can store other signers, who still sign with ECDSA.

## Reviewer notes

### Mechanism

claimFromChain (HelloBridge.sol 123-158) hashes the caller, the amount, both chain ids and this address, recovers two signatures with OpenZeppelin ECDSA, requires withdrawSigner1 and withdrawSigner2 (143-149), writes the claim to an outside store and pays HELLO. The store now accepts writes from another bridge only. The owner Safe lifts the pause, names a store and replaces the signers. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner keeps this one shut.

### Checks

- eth_getCode at block 26,700,000: 6,570 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc2285a8c0408d47e3b5e611ca3db078d51af3259
- Sourcify for 0x9274b07a2daec5dbb6efa61c28e49c1bc8f79abd: verified, name HelloBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: both keys are checked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
