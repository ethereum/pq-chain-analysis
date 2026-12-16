---
id: samurisestakingcontrollerv3-dc746030-rotate-signer-before-migrating
format: 2
title: SamuRise staking stops unstaking if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier account moves to real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc746030dc425b6a4d221de62813079705d3c7ea'
  name: SamuRiseStakingControllerV3
  code: verified
  code_url: https://etherscan.io/address/0x770c4b44d9618491f62247451af28833cda577d0#code
  proxy_of: '0x770c4b44d9618491f62247451af28833cda577d0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe1ed506d54d67be5169c37bccda027c3dd6624f4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setSignatureVerifier before the current verifier account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x770c4b44d9618491f62247451af28833cda577d0'
  file: contracts/SamuRiseStakingControllerV3.sol
  line: 58
  has: require(messageHash.recover(_signature) == signatureVerifier, "Unrecognizable Hash");
  says: the recovered ECDSA signer must equal the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: sig-unstake
  source: '0x770c4b44d9618491f62247451af28833cda577d0'
  file: contracts/SamuRiseStakingControllerV3.sol
  lines:
  - 171
  - 172
  has: hasValidSignature(_signature, abi.encodePacked(msg.sender, _tokenIds, _nonce))
  says: unstakeTokens requires the verifier's signature
  for:
  - what
- id: setter
  source: '0x770c4b44d9618491f62247451af28833cda577d0'
  file: contracts/SamuRiseStakingControllerV3.sol
  lines:
  - 188
  - 193
  has: signatureVerifier = _signatureVerifier;
  says: setSignatureVerifier, onlyOwner, replaces the verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0xdc746030dc425b6a4d221de62813079705d3c7ea'
  fn: signatureVerifier()(address)
  is: '0x0e44945f8d97c0945028912811e7e980ba596ba0'
  says: the stored verifier key at the block
  for:
  - evidence-1
  - what
- id: verifier-code
  code: '0x0e44945f8d97c0945028912811e7e980ba596ba0'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: owner
  call: '0xdc746030dc425b6a4d221de62813079705d3c7ea'
  fn: owner()(address)
  is: '0xe1ed506d54d67be5169c37bccda027c3dd6624f4'
  says: the owner who can call setSignatureVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xe1ed506d54d67be5169c37bccda027c3dd6624f4'
  is: 102
  says: the owner is an account that has sent 102 transactions
  for:
  - action
  - evidence-2
  - justification
- id: not-paused
  storage: '0xdc746030dc425b6a4d221de62813079705d3c7ea'
  slot: 204
  is: '0x000000000000000000000e44945f8d97c0945028912811e7e980ba596ba00100'
  says: stakingPaused is false, the contract is initialized and the verifier is set
  for:
  - notes
- id: token-name
  call: '0x89a8fe072c1193a1c4cfbe4f3787f5681babf9ae'
  fn: name()(string)
  is: SAMURISE
  says: the staked token is SAMURISE
  for:
  - what
- id: controller-of
  call: '0x89a8fe072c1193a1c4cfbe4f3787f5681babf9ae'
  fn: stakingController()(address)
  is: '0xdc746030dc425b6a4d221de62813079705d3c7ea'
  says: the token names this proxy as its staking controller
  for:
  - what
- id: staked
  call: '0x89a8fe072c1193a1c4cfbe4f3787f5681babf9ae'
  fn: isStaked(uint256)(bool)
  args:
  - 100
  is: true
  says: token 100 is staked at the block
  for:
  - notes
- id: direct-stake
  source: '0x770c4b44d9618491f62247451af28833cda577d0'
  file: contracts/SamuRiseStakingControllerV3.sol
  lines:
  - 101
  - 103
  has: msg.sender == tokenContract
  says: the token contract can stake for an owner without a signature
  for:
  - notes
- id: upgrade
  source: '0x770c4b44d9618491f62247451af28833cda577d0'
  file: contracts/SamuRiseStakingControllerV3.sol
  line: 186
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dc746030, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x770c4b44). PQ-17 INFORMATIONAL: SAMURISE staking controller V3 unstakes
    only on an ECDSA signature from the stored verifier key; the owner (keyless, 102 txs) can setSignatureVerifier.
    The only other path to the token''s unstakeFromController is that signed function; no ERC-1271. Token 100 staked
    since block 14,613,321; holds /bin/bash. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "4faafd0dba2f9861e553697e8b33d95a6af0eaf2f5630a65ffd3580240dddf14"
related: []
---

## What happens

Owners stake and unstake SAMURISE NFTs here with an ECDSA signature from one stored verifier key. If that key's account moves to real code, unstaking here stops until the owner sets a new verifier; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x770c4b44d9618491f62247451af28833cda577d0#code) requires the recovered signer to equal the stored signatureVerifier.
- Its [owner](https://etherscan.io/address/0xe1ed506d54d67be5169c37bccda027c3dd6624f4) can replace the verifier with setSignatureVerifier.

## Reviewer notes

### Mechanism

stakeTokens and unstakeTokens carry the hasValidSignature modifier (lines 56-63): the message (sender, token ids, nonce) is hashed as an eth-signed message, recovered with ECDSAUpgradeable, and must equal the stored signatureVerifier. setSignatureVerifier (lines 188-193, onlyOwner) replaces it. The proxy's owner is an EOA with 102 transactions; the verifier is an account with no code and 14 transactions. stakingPaused is false at the block (slot 204), and the SAMURISE token names this proxy as its stakingController; token ids 2, 3 and 100 are staked. Besides the signed path, stakeFromTokenContract (lines 101-112) lets the token contract stake for an owner without a signature, and the token's implementation contains its selector; unstaking has no unsigned path in this controller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a verifier with code: hasValidSignature compares only the ECDSA-recovered address (line 58).
- Ruled out: a paused or unset path: stakingPaused is false and signatureVerifier is set at the block (slot 204).
- Ruled out: an unused address: the token's stakingController() returns this proxy and staked tokens exist.
- Ruled out: a dead owner: the owner is an EOA with nonce 102 at the block; the owner can also upgrade (line 186).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
