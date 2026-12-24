---
id: hellobridge-03d5e3c8-signer-quorum
format: 2
title: "HELLO bridge copy pays claims on two signers' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys claim the tokens held; the owner can replace the signers but not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  name: "HelloBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "claim1"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 333
  has: "if (recoverSigner(ethSignedHash, signature1) != withdrawSigner1)"
  says: "the first recovered address is compared with withdrawSigner1"
  for:
  - evidence-1
  - what
- id: "claim2"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 337
  has: "if (recoverSigner(ethSignedHash, signature2) != withdrawSigner2)"
  says: "the second recovered address is compared with withdrawSigner2"
  for:
  - evidence-1
  - what
- id: "rec"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 216
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the signature is recovered with ecrecover"
  for:
  - what
- id: "cpause"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "claimPaused()(bool)"
  is: false
  says: "claimPaused reads false"
  for:
  - what
- id: "w1"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "withdrawSigner1()(address)"
  is: "0x2B68B27f36B1c44eC6C878A83C8a3F919C1D07E0"
  says: "the first stored signer"
  for:
  - what
- id: "w2"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "withdrawSigner2()(address)"
  is: "0xC52DD6a52400763AF5673633C4887c9d643AA6a5"
  says: "the second stored signer"
  for:
  - what
- id: "set1"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 362
  has: "function setWithdrawSigner(address _withdrawSigner) external onlyOwner"
  says: "setWithdrawSigner is owner-only"
  for:
  - justification
  - action
- id: "set2"
  source: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  file: "contracts/HelloBridge.sol"
  line: 370
  has: "function setWithdrawSigner2(address _withdrawSigner2) external onlyOwner"
  says: "setWithdrawSigner2 is owner-only"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f"
  fn: "owner()(address)"
  is: "0xc2285a8c0408d47e3b5e611ca3db078d51af3259"
  says: "the owner at the block, a contract"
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
- hellobridge-03d5e3c8-rotate-signer-before-migrating
---

## What happens

This bridge pays a claim when two stored keys have signed it with ECDSA. A quantum attacker who derives both keys can claim every token the bridge holds.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f#code) compares each recovered address with a stored signer.

## Reviewer notes

### Mechanism

claimFromChain recovers each of two signatures with ecrecover (check rec) and compares the results with withdrawSigner1 and withdrawSigner2 (claim1, claim2). The setters are owner-only (set1, set2). Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 6,097 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xc2285a8c0408d47e3b5e611ca3db078d51af3259
- Etherscan for 0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f: verified, name HelloBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
