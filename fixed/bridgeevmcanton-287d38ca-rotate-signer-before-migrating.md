---
id: bridgeevmcanton-287d38ca-rotate-signer-before-migrating
format: 2
title: Canton bridge stops releases if a validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Releases stop only if a validator moves its account to real code; the admin can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  name: BridgeEvmCanton
  code: verified
  code_url: https://etherscan.io/address/0x5adbf610ec38e8113b87969aa4d698e708d0c5f9#code
  proxy_of: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  copies: 2
  family: a7051d1618cd23e8479e5d1d7504fafe
  upgradeable: 'yes'
value:
  usd: 107
  whose: users
  basis: held
activity:
  txs_90d: 137
impact: liveness
action: Add a new validator key with setValidator and remove the old one before a validator moves its account to
  real code.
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
  - evidence-1
  - justification
  - what
- id: submit
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 458
  - 468
  has: require(_validators.contains(validator), ValidatorNotFound(validator));
  says: submitAttestation accepts a vote only from a validator in the stored set, after its signature is checked
  for:
  - evidence-1
  - what
- id: execute
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 477
  - 480
  has: release.voteCount >= _quorumThreshold,
  says: executeRelease pays out only when the votes reach the quorum
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 350
  - 352
  has: function setValidator(address validator) external onlyRole(DEFAULT_ADMIN_ROLE) returns (bool success) {
  says: the admin role adds a validator
  for:
  - action
  - evidence-3
  - justification
  - what
- id: remove
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 357
  - 359
  has: function removeValidator(address validator) external onlyRole(DEFAULT_ADMIN_ROLE) returns (bool success)
    {
  says: the admin role removes a validator
  for:
  - action
  - evidence-3
  - justification
  - what
- id: removeguard
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 769
  - 772
  has: _validators.length() - 1 >= _quorumThreshold,
  says: a removal must leave at least the quorum of validators
  for:
  - action
  - evidence-3
- id: deposit
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  line: 426
  has: _safeTransferFromExact(token, msg.sender, amount);
  says: the bridge holds tokens that users send to Canton
  for:
  - whose
- id: validators
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: validators()(address[])
  is:
  - '0xb83a0c8ff14fdd448da98fd45671c7d33f39db0a'
  - '0x19a301de39ab9b6966035b0f7103c5a2e8bed35c'
  says: the validator set holds two addresses
  for:
  - evidence-2
  - what
- id: quorum
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: quorumThreshold()(uint256)
  is: 2
  says: both validators must attest
  for:
  - evidence-2
  - what
- id: paused
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - evidence-2
- id: code1
  code: '0xb83a0c8ff14fdd448da98fd45671c7d33f39db0a'
  is: empty
  says: the first validator is an account without code
  for:
  - evidence-2
- id: code2
  code: '0x19a301de39ab9b6966035b0f7103c5a2e8bed35c'
  is: empty
  says: the second validator is an account without code
  for:
  - evidence-2
- id: selfsend
  tx: '0x8bb9f4b695506954748670eaec92fe4d4b98bc1ef20bf7c76d3042b18e96b6d7'
  to: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  ok: true
  says: a validator submits its own attestation to this bridge
  for:
  - notes
- id: replay
  replay: '0xf2f5f0980feb59d7ab0f4725ef1a4adf75dee4354b93a16388384b48cbda994d'
  run: eip8151
  ok: true
  says: a real submitAttestation still succeeds under EIP-8151 with its own gas limit
  for:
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
  - action
  - justification
  - what
- id: admincode
  code: '0x2ae4874b596f9cbe37d8709b84063781d7ce9c3d'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - justification
- id: adminlive
  nonce: '0x2ae4874b596f9cbe37d8709b84063781d7ce9c3d'
  min: 138
  says: the admin has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-287d38ca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BridgeEvmCanton proxy (verified implementation 0x5adbf610...): submitAttestation recovers each
    validator''s ECDSA attestation, with no ERC-1271 path; executeRelease needs a quorum of 2, and both validators
    are accounts without code. A validator whose account takes real code stops releases until the admin changes
    the set (setValidator, then removeValidator, which must leave the quorum; the admin could also lower the quorum).
    PQ-17, INFORMATIONAL (was LOW), liveness. My correction before the refuter: the author left open who holds DEFAULT_ADMIN_ROLE
    (not enumerable). The proxy''s creation tx (found through Etherscan) carries the original initialize arguments;
    hasRole at the block confirms the deployer 0x2ae4...9c3d holds it, an account without code with 138 transactions.
    Added those checks and removed the question. Refuter agreed with the corrected card, no objection.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitAttestation requires ECDSA recovery to equal the named validator (SignatureVerifier.sol:55-56), quorum is 2 of 2, and the admin role can change the set (lines 350-359)"
  claims: "2feb56920d0a4956b4f0b35ab705c5675b6183aff756ede925c009f41d33e04f"
related: []
---

## What happens

This bridge pays out transfers from Canton once both of its 2 validators have submitted an ECDSA attestation. If a validator moves its account to real code, its attestations fail and releases stop until the admin changes the set; an EIP-7702 delegation keeps working.

## Evidence

- [submitAttestation](https://etherscan.io/address/0x5adbf610ec38e8113b87969aa4d698e708d0c5f9#code) recovers the signature with ECDSA and requires the named validator; executeRelease needs the quorum.
- The [bridge](https://etherscan.io/address/0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131) has two validators, both accounts without code, a quorum of 2, and is not paused.
- [setValidator and removeValidator](https://etherscan.io/address/0x5adbf610ec38e8113b87969aa4d698e708d0c5f9#code) let the admin role change the set; a removal must leave at least the quorum.

## Reviewer notes

### Mechanism

submitAttestation (BridgeEvmCanton, lines 458-468) is open to any caller but requires the named validator to be in the stored set, then _verifyAttestationSignature (SignatureVerifier, lines 49-57) recovers keccak256(validator, dataHash) as an eth-signed message with OpenZeppelin ECDSA and requires the result to equal the validator. _recordAttestation counts one vote per validator; executeRelease (lines 473-488) pays out only when the vote count reaches _quorumThreshold. At the block the set holds two EOAs and the quorum is 2, so one validator whose account takes real code blocks every new release. The admin role (DEFAULT_ADMIN_ROLE) can add a key with setValidator, remove one with removeValidator (which requires the set to keep at least the quorum, so add first), lower the quorum with setQuorumThreshold, or upgrade the UUPS implementation (_authorizeUpgrade, line 500). Validators send their own attestations in real transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path for a validator: submitAttestation always checks the signature, even when the validator calls it itself (lines 458-468); there is no ERC-1271 path (SignatureVerifier, lines 49-57).
- Ruled out: breaking by itself: a real submitAttestation transaction replays successfully under EIP-8151 with the same gas; the recovery has no fixed gas amount.
- Ruled out: a signature another party holds and relies on: validators submit their own attestations in the same call that checks them (the recovered address is the sender in all 22 recoveries of the study window); a recorded vote is not checked again.
- Ruled out: the key state: both validators are accounts without code at the block, and the bridge is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
