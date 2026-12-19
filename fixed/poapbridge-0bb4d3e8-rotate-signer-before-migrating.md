---
id: poapbridge-0bb4d3e8-rotate-signer-before-migrating
format: 2
title: POAP bridge stops minting if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  name: PoapBridge
  project: poap
  code: verified
  code_url: https://etherscan.io/address/0x0bb4d3e88243f4a057db77341e6916b0e449b158#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7c257324b69406964622cdd981db832d6370082'
value:
  usd: 23
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  file: contracts/PoapBridge.sol
  line: 184
  has: return message.recover(_signature) == validSigner;
  says: the signature is recovered with ECDSA and must equal the stored validSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  file: contracts/PoapBridge.sol
  line: 212
  has: require(isValidSignature(eventId, tokenId, receiver, expirationTime, signature), "Invalid signature");
  says: mintToken requires a valid signature before it mints
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  file: contracts/PoapBridge.sol
  lines:
  - 150
  - 153
  has: function setValidSigner(address _validSigner) external onlyOwner {
  says: the owner replaces the signer with setValidSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  file: contracts/PoapBridge.sol
  line: 28
  has: '@author POAP'
  says: the verified source names POAP as its author
  for:
  - project
- id: signer
  call: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  fn: validSigner()(address)
  is: '0xFd008299CCCd1287B2D7E51A63fBbe52C45Da255'
  says: the stored signer key at the block
  for:
  - what
- id: signer-code
  code: '0xfd008299cccd1287b2d7e51a63fbbe52c45da255'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  fn: owner()(address)
  is: '0xa7c257324B69406964622cDD981dB832D6370082'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xa7c257324b69406964622cdd981db832d6370082'
  is: 188
  says: the owner account has a nonce of 188, a live key
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused at the block
  for:
  - what
- id: admin
  call: '0x22c1f6050e56d2876009903609a2cc3fef83b415'
  fn: isAdmin(address)(bool)
  args:
  - '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  is: 'true'
  says: the bridge is an admin of the POAP contract, so its mints go through
  for:
  - what
- id: last-mint
  logs: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  topic: '0x1a07b5f8b63c3cf278e4ca93489913e97d8d203465bbca7c175f79f044751f89'
  from: 24683230
  to: 24683230
  count: 1
  says: a VerifiedSignature event, a signed mint, at block 24,683,230
  for:
  - what
- id: poap
  bytecode: '0x0bb4d3e88243f4a057db77341e6916b0e449b158'
  has: 7f00000000000000000000000022c1f6050e56d2876009903609a2cc3fef83b415
  says: the immutable POAP contract the bridge mints on is 0x22c1...b415
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0bb4d3e8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: POAP PoapBridge: minting requires OpenZeppelin ECDSA 4.4.1 recovery to validSigner, no ERC-1271;
    the live owner can replace it with setValidSigner. LOW to INFORMATIONAL migration notice (PQ-17); not paused,
    last mint at block 24,683,230. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minting requires the recovered address to equal validSigner (recover, mint); the live owner can setValidSigner (rotate, owner-live)"
  claims: "01e2293f9f73549dd0689a078f0e538f1fa249f38c31531efef8a38e384daf2a"
related: []
---

## What happens

This bridge mints a POAP only with an ECDSA signature from one stored signer key. It is not paused and minted as recently as block 24,683,230. If the signer's account takes real code, minting stops until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x0bb4d3e88243f4a057db77341e6916b0e449b158#code) requires the recovered address to equal validSigner before minting.
- Its [owner](https://etherscan.io/address/0xa7c257324b69406964622cdd981db832d6370082) can replace the signer with setValidSigner.

## Reviewer notes

### Mechanism

mintToken (lines 199-223) requires not paused, an unexpired expirationTime, msg.value >= migrationFee (0 at the block), then isValidSignature (lines 175-185): OpenZeppelin ECDSA 4.4.1 recover over keccak256(eventId, tokenId, receiver, expirationTime), compared with the stored validSigner (0xfd00...a255, an account with no code and a nonce of 0, so it signs off chain). A used signature is marked processed, the fee is forwarded and the bridge calls mintToken on the POAP contract (0x22c1...b415, an immutable), where the bridge is an admin at the block. setValidSigner (lines 150-155, onlyOwner) replaces the key; the owner 0xa7c2...0082 is an account with no code and a nonce of 188. The bridge is not a proxy and has no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares ECDSA.recover with validSigner (line 184); OpenZeppelin ECDSA 4.4.1 has no ERC-1271 branch.
- Ruled out: a closed path: paused() is false, validSigner is set, and the bridge is an admin of the POAP contract at the block.
- Ruled out: a direct path (PQ-19 step 3): no function of the bridge mints without the signature; the owner functions only pause, set fee, fee receiver and signer, and renounce the POAP admin role.
- Ruled out: a rechecked voucher (PQ-15): the signature is checked in the same call that mints and carries an expiration; whether a user gives up anything before receiving it is off chain and not shown by this contract.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover with all gas forwarded (OpenZeppelin ECDSA 4.4.1).
- Ruled out: the fee path forwards msg.value to feeReceiver with transfer (2,300 gas); it does not involve a signature and feeReceiver 0xddd4...aff7 has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
