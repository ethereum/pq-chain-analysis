---
id: committeeverifier-7bce1a32-signer-quorum
format: 2
title: "CCIP committee verifier accepts messages on forgeable ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Forged signer keys verify a fake message; the owner timelock can replace signers, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  name: "CommitteeVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add a verifier that checks post-quantum signatures and require it for each lane."
evidence_level: source
checks:
- id: "recover"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 88
  has: "address signer = ecrecover("
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "member"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 95
  has: "if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();"
  says: "the recovered address must be in the stored signer set"
  for:
  - evidence-1
  - what
- id: "loop"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 85
  has: "for (uint256 i; i < threshold; ++i) {"
  says: "threshold signatures are checked"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  lines: [131, 134]
  has: "function applySignatureConfigs("
  says: "applySignatureConfigs, onlyOwner, replaces the signer set"
  for:
  - evidence-2
  - what
- id: "owner"
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "the owner that can replace signers"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "delay"
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getMinDelay()(uint256)"
  is: 10800
  says: "the owner timelock's minimum delay is 3 hours"
  for:
  - evidence-2
  - justification
  - action
- id: "verify"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/CommitteeVerifier.sol"
  line: 109
  has: "_validateSignatures("
  says: "verifyMessage hands the signatures to the quorum check"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- committeeverifier-7bce1a32-rotate-signer-before-migrating
---

## What happens

This Chainlink CCIP contract verifies a cross-chain message when enough committee signers, such as 9 of 15, have signed it with ECDSA. A quantum attacker who derives that many keys can get a fake message verified, and pools that trust it release tokens.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code) recovers each signature with ecrecover and requires a registered, distinct signer up to the threshold.
- [applySignatureConfigs](https://etherscan.io/address/0x7bce1a3297604cafa601f05799b6ed98e8c01b7f#code) lets only the owner, a timelock with a 3-hour delay, replace the signers.

## Reviewer notes

### Mechanism

verifyMessage (CommitteeVerifier.sol, lines 85-119) checks the version tag and passes the signatures to _validateSignatures (SignatureQuorumValidator.sol, lines 62-100). It loops threshold times (line 85), recovers each 64-byte signature with ecrecover and v = 27 (lines 88-93), requires the recovered address in the stored signer set of the source chain (line 95) and ascending distinct signers (line 97). applySignatureConfigs (lines 131-178, onlyOwner) replaces the set and threshold per source chain. The owner is the timelock 0x44835bbb (a contract, minimum delay 10,800 s). At the block 69 source chains are configured, each with threshold 9; the chain 3461204551265785888 has 15 signers. Rated MEDIUM (exposure rubric, step 3): a new verifier contract that the lanes are set to require.

### Checks

- eth_getCode at block 26,700,000: 14,863 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x7bce1a3297604cafa601f05799b6ed98e8c01b7f: verified, name CommitteeVerifier
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
