---
id: claim-73745207-rotate-signer-before-migrating
format: 2
title: Claim payouts stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the owner's account takes real code; the owner can rotate the key with transferOwnership
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7374520788800317368fd03deeb26fe1659b872b'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x7374520788800317368fd03deeb26fe1659b872b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a1c4dd0419759ac70804959c0288f8df197fa16'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a new signer, and move the CADDIE balance and approval to it, before the owner's
  account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  line: 1262
  has: return ECDSAUpgradeable.recover(digest, v, r, s);
  says: the claim signature is recovered with ECDSA over the EIP-712 digest
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  line: 223
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly
  for:
  - what
- id: signer-match
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  line: 1238
  has: require(owner() == signerOwner, "Not allowed to claim");
  says: the recovered signer must equal the stored owner
  for:
  - evidence-1
  - what
- id: zero-error
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  line: 224
  has: if (signer == address(0)) {
  says: a recovery that returns no address is the InvalidSignature error
  for:
  - what
- id: revert-throw
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  lines:
  - 235
  - 244
  has: _throwError(error);
  says: recover reverts whenever tryRecover returns an error
  for:
  - what
- id: payout
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  lines:
  - 1198
  - 1209
  has: IERC20.safeTransferFrom(owner(), _msgSender(), claimAmount);
  says: claim pays the caller in the token taken from the owner's balance
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x7374520788800317368fd03deeb26fe1659b872b'
  fn: owner()(address)
  is: '0x1a1c4dd0419759ac70804959c0288f8df197fa16'
  says: the stored owner and signing key at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x1a1c4dd0419759ac70804959c0288f8df197fa16'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the owner account carries an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x1a1c4dd0419759ac70804959c0288f8df197fa16'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - notes
- id: rotate
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  lines:
  - 742
  - 745
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: transferOwnership replaces the owner and is restricted to the owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  lines:
  - 722
  - 725
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the current owner
  for:
  - action
  - evidence-3
  - what
- id: status
  call: '0x7374520788800317368fd03deeb26fe1659b872b'
  fn: getClaimStatus()(uint256)
  is: 1
  says: claims are enabled at the block
  for:
  - what
- id: token
  storage: '0x7374520788800317368fd03deeb26fe1659b872b'
  slot: 153
  is: '0x000000000000000000000000052876b823e558db3412548cc753d0c5c8b27fdd'
  says: the token claim transfers is the one stored in slot 153
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x052876b823e558db3412548cc753d0c5c8b27fdd'
  fn: symbol()(string)
  is: CADDIE
  says: the token is CADDIE (Caddie Cash)
  for:
  - evidence-2
  - what
- id: balance
  call: '0x052876b823e558db3412548cc753d0c5c8b27fdd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a1c4dd0419759ac70804959c0288f8df197fa16'
  is: 49858710000000000000000000
  says: the owner account holds 49,858,710 CADDIE at the block
  for:
  - action
  - evidence-2
- id: allowance
  call: '0x052876b823e558db3412548cc753d0c5c8b27fdd'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1a1c4dd0419759ac70804959c0288f8df197fa16'
  - '0x7374520788800317368fd03deeb26fe1659b872b'
  is: 99831700000000000000000000
  says: the owner has approved this contract to spend 99,831,700 CADDIE
  for:
  - action
  - evidence-2
- id: no1271
  selector: '0x7374520788800317368fd03deeb26fe1659b872b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: claim-wrong
  call: '0x7374520788800317368fd03deeb26fe1659b872b'
  fn: claim(uint256,uint256,uint8,bytes32,bytes32)
  args:
  - 1000000000000000000
  - 2000000000
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Not allowed to claim
  says: a claim whose signature recovers to another address is rejected
  for:
  - notes
- id: claim-zero
  call: '0x7374520788800317368fd03deeb26fe1659b872b'
  fn: claim(uint256,uint256,uint8,bytes32,bytes32)
  args:
  - 1000000000000000000
  - 2000000000
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a claim with a signature that recovers to no address reverts in recovery
  for:
  - notes
- id: claim-enabled
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  line: 1205
  has: require(isClaimEnable == 1, "Not allowed to claim");
  says: claim requires claims to be enabled
  for:
  - notes
- id: set-status
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  lines:
  - 1278
  - 1281
  has: function setStatus(uint256 claimStatus) public onlyOwner
  says: the owner can switch claims off or on with setStatus
  for:
  - notes
- id: set-address
  source: '0x7374520788800317368fd03deeb26fe1659b872b'
  file: Claim.sol
  lines:
  - 1194
  - 1196
  has: function setAddress(address _address) public onlyOwner
  says: the owner can change the token claims pay with setAddress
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
- who: r-73745207, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: Claim 0x7374520788800317368fd03deeb26fe1659b872b pays CADDIE from the owner''s
    balance on an owner-signed ECDSA voucher (Claim.sol 1238); the owner 0x1a1c4dd0419759ac70804959c0288f8df197fa16
    holds an EIP-7702 delegation (not real code, so it still recovers) and claims are enabled at the block; the
    owner can call transferOwnership to rotate first. The owner''s 49,858,710 CADDIE and its 99,831,700 CADDIE allowance
    to this contract are at stake; the contract holds no ETH. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers the voucher with ECDSA and requires owner()==signerOwner (Claim.sol:1238); owner 0x1a1c\u2026fa16 holds a 7702 delegation, claims enabled, transferOwnership onlyOwner."
  claims: "f4dc960a05982aa9f64742858364c373ab324f98052d16e5bbecd8131a1c80f2"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers the voucher with ECDSA and requires owner()==signerOwner (Claim.sol:1238); owner 0x1a1c\u2026fa16 holds a 7702 delegation, claims enabled, transferOwnership onlyOwner."
  claims: "f4dc960a05982aa9f64742858364c373ab324f98052d16e5bbecd8131a1c80f2"
related: []
---

## What happens

This contract pays callers CADDIE from the owner's balance when a voucher's ECDSA signature recovers to the owner. If the owner's account takes real code, recovery fails and claims revert; EIP-7702 delegations still work. Claims are enabled; the owner can rotate the key first with transferOwnership.

## Evidence

- [Claim's source](https://etherscan.io/address/0x7374520788800317368fd03deeb26fe1659b872b#code) recovers the voucher with ECDSA and requires the signer to equal owner().
- claim sends [CADDIE](https://etherscan.io/token/0x052876b823e558db3412548cc753d0c5c8b27fdd) from owner() to the caller; the owner holds 49,858,710 CADDIE and has approved this contract for 99,831,700 CADDIE.
- [transferOwnership](https://etherscan.io/address/0x7374520788800317368fd03deeb26fe1659b872b#code), callable only by the owner, hands the owner role to a new address.

## Reviewer notes

### Mechanism

claim (Claim.sol lines 1198-1209) requires isClaimEnable == 1, then doClaim -> _isValid -> signatureWallet hashes the EIP-712 struct setClaim(claimUser, claimAmount, deadline) with claimUser = msg.sender and recovers with ECDSAUpgradeable.recover (line 1262), which calls ecrecover (line 223). _isValid requires owner() == signerOwner (line 1238) and block.timestamp < deadline (line 1239); claim then calls IERC20.safeTransferFrom(owner(), msg.sender, claimAmount) (line 1207) for the token stored in slot 153 (CADDIE). Under EIP-8151 ecrecover returns no address when the recovered account has real code, so tryRecover returns InvalidSignature (lines 224-225) and recover reverts via _throwError (lines 235-244): all claims fail. The owner account 0x1a1c4dd0419759ac70804959c0288f8df197fa16 holds an EIP-7702 delegation, which still recovers. transferOwnership (OwnableUpgradeable lines 742-745, onlyOwner lines 722-725) replaces owner() with a new address; setStatus (lines 1278-1281) and setAddress (lines 1194-1196) are onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: signatureWallet calls ECDSAUpgradeable.recover directly (line 1262) and the runtime code has no isValidSignature selector, so a signer with real code is not asked another way.
- Ruled out: Not a signature another party checks later: claim checks the voucher in the same call that pays it, and the owner can already cancel any voucher without migrating: setStatus(0) turns claims off (lines 1278-1281), setAddress changes the token (lines 1194-1196), and transferOwnership replaces the key (lines 742-745).
- Ruled out: Fixed gas: ecrecover is called at line 223 as a high-level call forwarding all gas; no fixed amount exists, and the dossier holds no replay.
- Ruled out: Key state: owner() is 0x1a1c4dd0419759ac70804959c0288f8df197fa16 at the block, an account with a 23-byte EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786, not real code; its nonce is 9, so it is live and can still sign today and under the change.
- Ruled out: Not an unused implementation: the verified source is at this address, it is not a proxy and not upgradeable, and owner() is set to the address above.
- Ruled out: Holdings: the contract holds 0 ETH and 0 CADDIE; the money a claim pays is the owner's 49,858,710 CADDIE under its 99,831,700 CADDIE allowance. No copies run this code (copies 1).
- Ruled out: No direct path: the only function that transfers tokens is claim, which always checks the owner's signature; there is no unsigned claim function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
