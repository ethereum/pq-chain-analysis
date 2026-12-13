---
id: bridge-8677edaa-signer-key
format: 2
title: Bridge releases deposits on its single stored signer's ECDSA proof
status: confirmed
severity: MEDIUM
justification: Forging the signer key releases the held deposits or mints; the fix is an upgrade by the owner.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x8677edaa374b7a47ff0093947aabe4acbb2d4538"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8677edaa374b7a47ff0093947aabe4acbb2d4538#code
  proxy_of: "0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd94631fccc25222075acfc82aa4e64c4fb397760"
value:
  usd: 1211
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge through the proxy to check post-quantum signatures.
evidence_level: source
checks:
- id: ecrecover
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 348
  has: address recovered = ecrecover(messageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - what
  - evidence-1
  - justification
- id: compare
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 354
  has: if (recovered != signer) {
  says: the recovered address must equal the stored signer
  for:
  - what
  - evidence-1
- id: set-signer
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 168
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - justification
  - notes
- id: signer
  call: '0x8677edaa374b7a47ff0093947aabe4acbb2d4538'
  fn: signer()(address)
  is: '0xcbf0ea1221e5dde85722b0ecc4f989f8bd5ed9e6'
  says: the stored signer at the block
  for:
  - what
  - notes
- id: signer-eoa
  code: '0xcbf0ea1221e5dde85722b0ecc4f989f8bd5ed9e6'
  is: empty
  says: the stored signer is an account without code
  for:
  - notes
- id: owner
  call: '0x8677edaa374b7a47ff0093947aabe4acbb2d4538'
  fn: owner()(address)
  is: '0xd94631fccc25222075acfc82aa4e64c4fb397760'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-eoa
  code: '0xd94631fccc25222075acfc82aa4e64c4fb397760'
  is: empty
  says: the owner is an account without code, so one key drives setSigner
  for:
  - notes
- id: dep
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 228
  has: tokenContract.safeTransferFrom(msg.sender, address(this), amount);
  says: deposit pulls the user's own tokens into the bridge
  for:
  - whose
- id: pay
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 314
  has: paymentToken.safeTransfer(address(intentExecutorProxy), amount);
  says: a proven claim sends the tokens to the intent executor that follows the signed intents
  for:
  - what
  - evidence-2
- id: mint
  source: '0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  file: src/Bridge.sol
  line: 306
  has: IMintable(paymentTokenAddress).mint(address(intentExecutorProxy), amount);
  says: for mintable tokens a proven claim mints instead of transferring
  for:
  - what
- id: unpaused
  call: '0x8677edaa374b7a47ff0093947aabe4acbb2d4538'
  fn: paused()(bool)
  is: false
  says: the bridge is live, not paused
  for:
  - notes
- id: impl-slot
  storage: '0x8677edaa374b7a47ff0093947aabe4acbb2d4538'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000041fac7566fb2d3ee6a593ebc920357a6aab9be6d'
  says: the proxy's implementation slot holds the code, so the owner can upgrade it
  for:
  - action
  - justification
  - evidence-3
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyProof requires both proofs to recover to the one stored signer; transferAndExecute pays or mints; not paused; proxy owner can upgrade"
  claims: "25a8a0b4d736feb998b46d1e7ba344b1e08b7c2d713e38be946667fd74a37da5"
related: []
---

## What happens

The live bridge holds users' deposits, $1,211 at the block. transferAndExecute pays out on two proofs, both signed by the one stored signer key; for mintable tokens it mints instead. Forging that key releases or mints whatever the bridge owes.

## Evidence

- [_verifyProof](https://etherscan.io/address/0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d#code) recovers each proof with the ecrecover precompile and requires the stored signer.
- A proven claim [transfers](https://etherscan.io/address/0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d#code) the tokens to the intent executor, which follows the signed intents.
- The bridge sits behind a [proxy](https://etherscan.io/address/0x8677edaa374b7a47ff0093947aabe4acbb2d4538#code) whose implementation slot holds the code.

## Reviewer notes

### Mechanism

deposit (src/Bridge.sol 211-240) pulls the user's tokens in by safeTransferFrom (228) or burns mintable ones. transferAndExecute (242-323) verifies two claims, the transfer claim and the intent claim, each recovered with ecrecover (348) and required to equal the stored signer (354); then it sends the amount to the intent executor (314) and runs the signed intents (321), or mints for mintable tokens (306). One signer key signs both proofs, so forging it controls the whole payout. setSigner (168) is onlyOwner (0xd94631fc, an account without code). At block 26,600,000 the bridge is live (paused false) and holds $1,211 of priced tokens. The bridge is a proxy whose implementation slot holds 0x41fac756 (EIP-1967). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the owner.

### Checks

- eth_getCode at block 26,600,000: 163 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0xd94631fccc25222075acfc82aa4e64c4fb397760
- the verified source of 0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d can upgrade: _authorizeUpgrade in Bridge does not always revert
- Sourcify/Blockscout for 0x8677edaa374b7a47ff0093947aabe4acbb2d4538: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x41fac7566fb2d3ee6a593ebc920357a6aab9be6d: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 1 priced token = $1,211
- Holds $1,211 of priced tokens at block 26,600,000.
- setSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
