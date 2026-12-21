---
id: gnosissafe-229946a9-signed-shortcut-lost
format: 2
title: Safe owners' ECDSA signatures stop counting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on-chain, and the owners
  can swap it out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0x8f609daf53c167b5555b821fdfe67e0706ba8eb5#code
  proxy_of: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  copies: 2
  family: 646e1a8b816ba8daaf400ed0569861b1
value:
  usd: 356
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000008f609daf53c167b5555b821fdfe67e0706ba8eb5'
  says: slot 0 of the proxy holds the Safe 1.3.0 singleton
  for:
  - notes
- id: delegate
  source: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  file: GnosisSafeProxy.sol
  line: 36
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - notes
- id: version
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: VERSION()(string)
  is: 1.3.0
  says: the code that runs here answers Safe version 1.3.0
  for:
  - notes
- id: ecdsa
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with an ordinary v recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/GnosisSafe.sol
  line: 301
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/GnosisSafe.sol
  line: 285
  has: isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner contract through isValidSignature
  for:
  - evidence-1
  - what
- id: legacy-bytes
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy isValidSignature(bytes,bytes) one
  for:
  - what
- id: no-final
  bytecode: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the singleton
  for:
  - notes
- id: approved
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/GnosisSafe.sol
  lines:
  - 333
  - 337
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - justification
- id: approve-o1
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x7c07da4db15824db79d2f799d5fe52991601c0fb'
  is: ''
  says: owner 0x7c07...c0fb can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o2
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0f92d39489433041cef0d7d4fd322434a941b068'
  is: ''
  says: owner 0x0f92...b068 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o3
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x269232926750a0306dd4494bedb5f950a4fe2e29'
  is: ''
  says: owner 0x2692...2e29 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o4
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x8c729d8c76beecd472e942407ad30cc95c652a29'
  is: ''
  says: owner 0x8c72...2a29 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o5
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xbd4567400ef90637f41e45f0e2e989e11c4e8bf5'
  is: ''
  says: owner 0xbd45...8bf5 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: authorized
  says: swapOwner is callable only by the Safe itself
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x8f609daf53c167b5555b821fdfe67e0706ba8eb5'
  file: contracts/base/OwnerManager.sol
  lines:
  - 106
  - 108
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - evidence-2
- id: threshold
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: getThreshold()(uint256)
  is: '3'
  says: three owner approvals are needed
  for:
  - evidence-2
  - what
- id: owners
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: getOwners()(address[])
  is:
  - '0x7c07da4db15824db79d2f799d5fe52991601c0fb'
  - '0x0f92d39489433041cef0d7d4fd322434a941b068'
  - '0x269232926750a0306dd4494bedb5f950a4fe2e29'
  - '0x8c729d8c76beecd472e942407ad30cc95c652a29'
  - '0xbd4567400ef90637f41e45f0e2e989e11c4e8bf5'
  says: the Safe has five owners
  for:
  - evidence-2
  - what
  - whose
- id: c1
  code: '0x7c07da4db15824db79d2f799d5fe52991601c0fb'
  is: empty
  says: owner 0x7c07...c0fb has no code
  for:
  - notes
- id: c2
  code: '0x0f92d39489433041cef0d7d4fd322434a941b068'
  is: empty
  says: owner 0x0f92...b068 has no code
  for:
  - notes
- id: c3
  code: '0x269232926750a0306dd4494bedb5f950a4fe2e29'
  is: empty
  says: owner 0x2692...2e29 has no code
  for:
  - notes
- id: c4
  code: '0x8c729d8c76beecd472e942407ad30cc95c652a29'
  is: empty
  says: owner 0x8c72...2a29 has no code
  for:
  - notes
- id: c5
  code: '0xbd4567400ef90637f41e45f0e2e989e11c4e8bf5'
  is: empty
  says: owner 0xbd45...8bf5 has no code
  for:
  - notes
- id: nomodule
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '10'
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled, so no path skips owner approvals
  for:
  - notes
- id: nonce
  call: '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  fn: nonce()(uint256)
  is: '11'
  says: the Safe has run 11 transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x229946a96c34edd89c06d23dccbfa259e9752a7c'
  is: '197200000000000000'
  says: the Safe holds 0.1972 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-229946a9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card is confirmed but says ''whose funds not established''; set value.whose to users
    (the 0.1972 ETH is the Safe''s own wallet balance, owned by its five owners), backed by r-eth and r-owners (the
    card was edited after this answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A 3-of-5 Safe 1.3.0 whose owners lose only the ECDSA way to approve if their accounts take real
    code (approveHash, sending the transaction and swapOwner remain): moved to signed-shortcut-lost, INFORMATIONAL
    under PQ-19 (was LOW), as Safe cards are. Corrections after the refuter: whose is users (the Safe''s own ETH,
    its owners''), and the Reviewer notes now say so.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover owner check (GnosisSafe.sol 299, 301) is the lost shortcut; approveHash/msg.sender (291, 333-337) and authorized swapOwner remain; 3-of-5, owners codeless, checks pass"
  claims: "375eaf9b12d83023f3fb3d681adb557a7703f68629835c7c54b939a055a243f1"
related: []
---

## What happens

This Safe, which has run 11 transactions, acts when three of its five owners approve: by ECDSA signature, on-chain approval or legacy isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x8f609daf53c167b5555b821fdfe67e0706ba8eb5#code) counts ECDSA signatures of stored owners; it also takes on-chain approvals and legacy ERC-1271.
- [swapOwner](https://etherscan.io/address/0x8f609daf53c167b5555b821fdfe67e0706ba8eb5#code) replaces an owner through a transaction the Safe itself runs, which needs three of its five owners.

## Reviewer notes

### Mechanism

The proxy delegates every call to the address in storage slot 0 (GnosisSafeProxy.sol line 36), which holds the Safe 1.3.0 singleton 0x8f609daf...8eb5 (VERSION 1.3.0). execTransaction calls checkSignatures, then checkNSignatures (GnosisSafe.sol 240-303), which reads threshold-many (3) entries: v=0 asks the owner contract through the legacy isValidSignature(bytes,bytes), magic 0x20c13b0b (line 285; ISignatureValidator.sol line 6); v=1 counts an owner that sends the transaction or called approveHash (291, 333-337); v>30 recovers an eth_sign signature (295); any other v recovers with ecrecover(dataHash, v, r, s) (299). Each address must be a stored owner in ascending order (301). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so its off-chain ECDSA signature fails with GS026; an EIP-7702 delegation still recovers. The owner keeps approveHash and sending execTransaction itself, and the legacy isValidSignature if its code answers it. swapOwner (OwnerManager.sol 94-112) is authorized, a call from the Safe itself (SelfAuthorized.sol line 8), so replacing an owner takes three owners. At the block: five owners, all without code; threshold 3; Safe nonce 11; no module, guard or fallback handler set; 0.1972 ETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still approves on-chain (approveHash or sending the transaction), so the code shows a lost signed shortcut, not a key that must be rotated first.
- Ruled out: an automatic ERC-1271 fallback for owners with code: the ecrecover branches (lines 295, 299) check no code size; the owner must send a v=0 or v=1 entry, and v=0 asks only the legacy magic 0x20c13b0b (the final selector 0x1626ba7e is absent from the singleton).
- Ruled out: a module path that skips owner approvals: getModulesPaginated returns an empty list at the block; the guard and fallback handler slots are zero.
- Ruled out: owners already affected: all five owners have empty code at the block.
- Ruled out: something failing with nobody migrating: the dossier lists no replays for this code and no calls in the 90 days to the block; the recovery uses ecrecover with all gas.
- Ruled out: whose money: the 0.1972 ETH is the Safe's own balance, its owners' (users); whether they are a team or people is not read.
- Ruled out: the owners' quantum exposure (forgeable owner keys) is a separate wallet-owner-keys issue, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
