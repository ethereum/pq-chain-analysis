---
id: kycallowlistregistry-022aa6d6-signed-shortcut-lost
format: 2
title: KYC registry self-verification stops if its approver's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approver's account takes real code; as owner it still verifies users directly
  or sets a new approver.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  name: KycAllowlistRegistry
  code: verified
  code_url: https://etherscan.io/address/0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5#code
  copies: 19
  family: 4cebecb8f593a67053d5218f5d627706
  upgradeable: 'no'
  admin: '0x87d0eece20c6c50d183216698d6aa2f661295301'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the approver's account takes real code, set another approver with setApproverAddress, or verify users
  with addVerifiedAddresses.
evidence_level: source
checks:
- id: verify-fn
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  line: 79
  has: function verify(uint256 timestamp, bytes calldata signature) external {
  says: anyone can call verify with a timestamp and a signature
  for:
  - evidence-1
  - what
- id: expiry
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  lines:
  - 80
  - 81
  has: require(block.timestamp <= timestamp + SIGNATURE_EXPIRATION, ExpiredSignature(timestamp));
  says: an approval is accepted only within SIGNATURE_EXPIRATION of its timestamp
  for:
  - notes
- id: expiry-val
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  fn: SIGNATURE_EXPIRATION()(uint256)
  is: '3600'
  says: approvals expire after one hour
  for:
  - notes
- id: hash
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  line: 84
  has: bytes32 messageHash = keccak256(abi.encodePacked(msg.sender, address(this), block.chainid, timestamp));
  says: the approval names the caller, this registry, the chain and the timestamp
  for:
  - what
- id: match
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  line: 85
  has: require(approverAddress == messageHash.toEthSignedMessageHash().recover(signature), InvalidSignature());
  says: the approval is recovered with ECDSA and must equal the stored approverAddress
  for:
  - evidence-1
  - justification
  - what
- id: store
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  lines:
  - 87
  - 89
  has: _isVerified[msg.sender] = true;
  says: on success the caller is marked verified
  for:
  - evidence-1
  - what
- id: nopause
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  lines:
  - 79
  - 90
  has: require(!_isVerified[msg.sender], AlreadyVerified(msg.sender));
  says: verify checks only the timestamp, that the caller is not yet verified, and the signature; no pause
  for:
  - what
- id: setter
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  lines:
  - 56
  - 60
  has: function setApproverAddress(address _approverAddress) external onlyOwner {
  says: the owner replaces the approver with any non-zero address
  for:
  - action
  - justification
- id: direct-fn
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  lines:
  - 93
  - 98
  has: function addVerifiedAddresses(address[] calldata userAddresses) external onlyOwner {
  says: the owner marks any list of addresses verified without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa-note
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: contracts/KycAllowlistRegistry.sol
  lines:
  - 22
  - 23
  has: There is no need to support EIP-1271 signatures.
  says: the code is written for an approver without code and has no ERC-1271 path
  for:
  - notes
- id: onlyowner
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 64
  has: if (owner() != _msgSender()) {
  says: owner-only functions check only the caller's address
  for:
  - justification
  - what
- id: zero
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is an InvalidSignature error
  for:
  - justification
  - what
- id: throw
  source: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an InvalidSignature error
  for:
  - justification
  - what
- id: approver
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  fn: approverAddress()(address)
  is: '0x87d0eece20c6c50d183216698d6aa2f661295301'
  says: the approver at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  fn: owner()(address)
  is: '0x87d0eece20c6c50d183216698d6aa2f661295301'
  says: the owner at the block is the approver's account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: ownercode
  code: '0x87d0eece20c6c50d183216698d6aa2f661295301'
  is: empty
  says: the approver's account has no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x87d0eece20c6c50d183216698d6aa2f661295301'
  is: 489
  says: the approver's account has sent 489 transactions
  for:
  - action
  - what
- id: sim-zero
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  data: '0x85852ce4000000000000000000000000000000000000000000000000000000006afd0f4b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000deadbeef'
  reverts_with: '0xf645eedf'
  says: an approval that recovers to zero (v = 0) reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: unverified
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  fn: isVerified(address)(bool)
  args:
  - '0x00000000000000000000000000000000deadbeef'
  is: 'false'
  says: the probe user is not verified at the block
  for:
  - what
- id: direct
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  data: '0xa0855d730000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000deadbeef'
  from: '0x87d0eece20c6c50d183216698d6aa2f661295301'
  is: 0x
  says: the owner's account marks the probe user verified by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  data: '0xa0855d730000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000deadbeef'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: another caller is refused
  for:
  - evidence-2
  - justification
  - what
- id: sim-direct
  call: '0x87d0eece20c6c50d183216698d6aa2f661295301'
  data: '0x00000000'
  override:
    '0x87d0eece20c6c50d183216698d6aa2f661295301':
      code: '0x60646100656000396000600060646000600073022aa6d6aec6ba4f28c1dd3c4a23b418464acbb55af11561005f5760246100c9600039602060006024600073022aa6d6aec6ba4f28c1dd3c4a23b418464acbb55afa1561005f5760206000f35b60006000fda0855d730000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000deadbeefb9209e3300000000000000000000000000000000000000000000000000000000deadbeef'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a stand-in with real code at the owner's address calls addVerifiedAddresses for the probe user, and isVerified
    then returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate
  call: '0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5'
  data: '0xcf8fc3b10000000000000000000000001111111111111111111111111111111111111111'
  from: '0x87d0eece20c6c50d183216698d6aa2f661295301'
  is: 0x
  says: the owner's account can set a new approver
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-022aa6d6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: KycAllowlistRegistry at 0x022aa6d6 (verified, not a proxy). In verify, a user submits an approval
    that the stored approverAddress signed with ECDSA. OpenZeppelin ECDSA.recover recovers the signer, and it must
    match approverAddress before the caller is marked verified. A zero recovery reverts with ECDSAInvalidSignature,
    which a simulation at the block confirms. At block 26438999 the approver and owner() are the same account, 0x87d0...5301.
    That account has no code and a nonce of 489, and pendingOwner is zero. There is no pause, so the path is live.
    The owner can mark any address verified directly with addVerifiedAddresses, which still works in a simulation
    with real code at the owner''s address. The owner can also replace the approver with setApproverAddress. Filed
    as PQ-19 signed-shortcut-lost, INFORMATIONAL, liveness, whose null, under the same PurDex KYC precedent. The
    refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live ECDSA verification, approver-owner equality, and surviving direct verification after migration; PQ-19 fits and no duplicate is listed."
  claims: "350a4610da6ecbf19c9c8af6b875d4dbfaf31a13e627575cc18f30651c6fdf9f"
related: []
---

## What happens

Users mark themselves verified in this KYC registry with an approval signed with ECDSA by its stored approver, the owner's own account; the path is live. If that account takes real code, approvals revert; an EIP-7702 delegation keeps working, and as owner it still verifies users directly.

## Evidence

- [verify](https://etherscan.io/address/0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5#code) recovers the approval with ECDSA and requires it to equal approverAddress before marking the caller verified.
- [addVerifiedAddresses](https://etherscan.io/address/0x022aa6d6aec6ba4f28c1dd3c4a23b418464acbb5#code) lets the owner, the approver's own account, mark any address verified without a signature.

## Reviewer notes

### Mechanism

verify (lines 79-90), callable by anyone, requires the timestamp to be no later than the block and at most SIGNATURE_EXPIRATION (3,600 s) old, and the caller not yet verified. It hashes the caller, this address, the chain id and the timestamp, recovers the personal-sign hash with OpenZeppelin ECDSA.recover and requires the result to equal the stored approverAddress (lines 84-85), then sets _isVerified[msg.sender] (line 87). Under EIP-8151 an approver with real code recovers to zero; tryRecover returns InvalidSignature (ECDSA lines 148-150) and recover reverts ECDSAInvalidSignature (lines 170-173), as a call with a zero-recovering signature shows. At the block approverAddress and owner() are the same account 0x87d0...5301, which has no code and has sent 489 transactions; pendingOwner is zero. addVerifiedAddresses (lines 93-104), onlyOwner, sets _isVerified for any list without a signature; onlyOwner compares only msg.sender (Ownable line 64), and a stand-in with real code at the owner's address verifies a probe user. setApproverAddress (lines 56-61) replaces the approver. So the signed path is a self-service shortcut beside the owner's direct one.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path for an approver with code: verify only recovers with ECDSA (line 85), and the comment at lines 22-23 says EIP-1271 is not supported.
- Ruled out: a stored-key notice (rotate before migrating): the approver's account is also the owner and verifies users by direct call, so the act is not lost; the signed path is a shortcut.
- Ruled out: a signature another party relies on (rated): an approval is checked in the same call that uses it and expires after one hour (lines 80-81); the owner can verify that user directly without migrating.
- Ruled out: path closed: approverAddress is set, its account has no code, and verify has no pause; the path is live.
- Ruled out: unused implementation: the address is not a proxy and its constructor set owner and approver; it is the registry itself.
- Ruled out: breaks by itself: the recovery uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: the row names 18 more addresses with this code, but the dossier lists none; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
