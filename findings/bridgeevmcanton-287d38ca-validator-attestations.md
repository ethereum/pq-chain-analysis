---
id: bridgeevmcanton-287d38ca-validator-attestations
format: 2
title: Canton bridge pays releases on its two validators' ECDSA attestations
status: confirmed
severity: MEDIUM
justification: Forging both validator keys releases the tokens users bridged; the fix is an upgrade by the admin.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131"
  name: "BridgeEvmCanton"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131#code
  proxy_of: "0x5adbf610ec38e8113b87969aa4d698e708d0c5f9"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4570
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum validator attestations.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/SignatureVerifier.sol
  lines:
  - 55
  - 56
  has: require(recovered == validator, InvalidAttestationSignature());
  says: the attestation is recovered with ECDSA and must recover the named validator
  for:
  - what
  - evidence-1
  - justification
- id: submit
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 458
  - 468
  has: require(_validators.contains(validator), ValidatorNotFound(validator));
  says: submitAttestation accepts a vote only from a validator in the stored set, after its signature is checked
  for:
  - what
  - evidence-1
- id: execute
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 477
  - 480
  has: release.voteCount >= _quorumThreshold,
  says: executeRelease pays out only when the votes reach the quorum
  for:
  - what
  - evidence-2
- id: deposit
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  line: 426
  has: _safeTransferFromExact(token, msg.sender, amount);
  says: the bridge holds tokens that users send to Canton
  for:
  - what
  - whose
- id: validators
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: validators()(address[])
  is:
  - '0xb83a0c8ff14fdd448da98fd45671c7d33f39db0a'
  - '0x19a301de39ab9b6966035b0f7103c5a2e8bed35c'
  says: the validator set holds two addresses
  for:
  - what
  - evidence-1
- id: quorum
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: quorumThreshold()(uint256)
  is: 2
  says: both validators must attest
  for:
  - what
  - evidence-1
  - justification
- id: paused
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - notes
- id: setter
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 350
  - 352
  has: function setValidator(address validator) external onlyRole(DEFAULT_ADMIN_ROLE) returns (bool success) {
  says: the admin role adds a validator
  for:
  - evidence-3
  - notes
- id: admin
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2ae4874b596f9cbe37d8709b84063781d7ce9c3d'
  is: true
  says: the deployer 0x2ae4...9c3d holds DEFAULT_ADMIN_ROLE at the block
  for:
  - evidence-3
  - justification
  - action
- id: adminlive
  nonce: '0x2ae4874b596f9cbe37d8709b84063781d7ce9c3d'
  min: 138
  says: the admin has sent transactions
  for:
  - evidence-3
  - notes
- id: payout
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  line: 486
  has: _payoutFromData(data, release.kind);
  says: once the quorum is reached, anyone can execute the release, which pays out what the attested data names
  for:
  - what
  - evidence-2
  - justification
- id: upgrade-auth
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  line: 500
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: the admin role can upgrade the bridge
  for:
  - evidence-3
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: submitAttestation recovers ECDSA attestations from stored validators, two of two; executeRelease pays; admin can upgrade (UUPS)"
  claims: "25be174ef49bd4c4424f863059fb2e3958302870def5cd1c8e493c6e9d76ade5"
related: []
---

## What happens

This bridge holds tokens users send to Canton and pays transfers coming back once both of its validators attest them, each attestation recovered with ECDSA. A quantum attacker who derives the two validator keys can attest a forged transfer and pay the bridge's tokens to any address.

## Evidence

- [submitAttestation](https://etherscan.io/address/0x5adbf610ec38e8113b87969aa4d698e708d0c5f9#code) recovers the attestation with ECDSA and requires it to be a stored validator; two of two are needed.
- [executeRelease](https://etherscan.io/address/0x5adbf610ec38e8113b87969aa4d698e708d0c5f9#code) is open to anyone once the quorum is reached and pays out what the attested data names.
- The [bridge](https://etherscan.io/address/0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131) is a UUPS proxy its admin, a key that has sent transactions, can upgrade.

## Reviewer notes

### Mechanism

submitAttestation (BridgeEvmCanton.sol 458-468) is open to any caller, requires the named validator in the set and _verifyAttestationSignature (SignatureVerifier.sol 49-57) recovers keccak256(validator, dataHash) as an eth-signed message with OpenZeppelin ECDSA and requires the validator. _recordAttestation counts one vote per validator. executeRelease (473-488) is whenNotPaused, requires voteCount >= quorum (2 at the block) and the data matching the attested hash, then pays through _payoutFromData. The admin (DEFAULT_ADMIN_ROLE) can change validators and the quorum, all ECDSA, and upgrade (_authorizeUpgrade, 500). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by a live admin.

### Checks

- eth_getCode at block 26,600,000: 170 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x5adbf610ec38e8113b87969aa4d698e708d0c5f9
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: no answer
- the verified source of 0x5adbf610ec38e8113b87969aa4d698e708d0c5f9 can upgrade: _authorizeUpgrade in BridgeEvmCanton does not always revert
- Sourcify/Blockscout for 0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5adbf610ec38e8113b87969aa4d698e708d0c5f9: verified, name BridgeEvmCanton
- value at block 26,600,000: 0.04 ETH + 12 priced tokens = $4,570
- paused() false at block 26,600,000; two validators, quorum 2.
- Ruled out: a cap or delay on releases beyond the pause, the attested hash and the quorum.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
