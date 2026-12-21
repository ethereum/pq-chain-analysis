---
id: transfermanager-2c763b2e-rotate-signer-before-migrating
format: 2
title: NFT transfers stop if the signer key moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  name: TransferManager
  code: verified
  code_url: https://etherscan.io/address/0x2c763b2efacfe14d40ecd208b13dbb4435b40f90#code
  copies: 2
  family: 000c134f84e0b3710c20abacf2262164
  upgradeable: 'no'
  admin: '0x8260c20b4ce2014d760be6de7cdd98c4f12b68f8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress, and move its NFTs and approvals to the new key, before the old
  key's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  file: contracts/TransferManager.sol
  line: 106
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  file: contracts/TransferManager.sol
  line: 114
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: pull
  source: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  file: contracts/TransferManager.sol
  lines:
  - 146
  - 151
  has: IERC721(_nft).transferFrom(signer, _to, _tokenId);
  says: transferItem requires the signature and moves the NFT from the signer's account
  for:
  - action
  - evidence-1
  - what
- id: setter
  source: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  file: contracts/TransferManager.sol
  lines:
  - 64
  - 68
  has: function setSignerAddress(address _signer) public onlyAdmin {
  says: the admin sets a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  file: contracts/TransferManager.sol
  line: 39
  has: require(msg.sender == admin, "Not admin");
  says: only the stored admin passes onlyAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  fn: admin()(address)
  is: '0x8260c20b4ce2014d760be6de7cdd98c4f12b68f8'
  says: the admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0x8260c20b4ce2014d760be6de7cdd98c4f12b68f8'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: admin-nonce
  nonce: '0x8260c20b4ce2014d760be6de7cdd98c4f12b68f8'
  is: 55
  says: the admin account has sent transactions
  for:
  - notes
- id: signer
  call: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  fn: signer()(address)
  is: '0x4e1867dceada3b8a7276de291ac30808abb690dd'
  says: the signer at the block
  for:
  - notes
- id: signer-eoa
  code: '0x4e1867dceada3b8a7276de291ac30808abb690dd'
  is: empty
  says: the signer is an account without code, so it signs today
  for:
  - notes
- id: fee
  call: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  fn: getTransferFee()(uint256)
  is: 0
  says: the transfer fee is zero at the block
  for:
  - notes
- id: no1271
  selector: '0x2c763b2efacfe14d40ecd208b13dbb4435b40f90'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2c763b2e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: TransferManager transferItem needs the stored signer''s ECDSA signature;
    live admin can setSignerAddress (and move NFTs and approvals); use not established. LOW -> INFORMATIONAL. Refuter
    agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "cd0faf63488e83bffe37cb53defc82c91cf13da0296649141c3b0b937a4773a0"
related: []
---

## What happens

This contract sends NFTs from its signer's account to a caller who shows the signer's ECDSA signature. If the signer's account takes real code, its signatures stop counting and transfers fail; an EIP-7702 delegation keeps working. The admin can replace the signer.

## Evidence

- [verify](https://etherscan.io/address/0x2c763b2efacfe14d40ecd208b13dbb4435b40f90#code) compares the address ecrecover returns with the stored signer; transferItem then moves the NFT from the signer.
- [setSignerAddress](https://etherscan.io/address/0x2c763b2efacfe14d40ecd208b13dbb4435b40f90#code) lets the admin, an account without code, set a new signer.

## Reviewer notes

### Mechanism

transferItem (lines 141-156) requires a nonce above the caller's last one, then verify (lines 98-107): it hashes nft, caller, recipient, userId, tokenId and nonce with the stored salt and compares recoverSigner's ecrecover result (line 114) with the stored signer. It then requires msg.value to equal the fee (0 at the block) and calls transferFrom(signer, to, tokenId) on the NFT contract (line 151), so the NFTs stay in the signer's account and the signer approves this contract. If the signer's account has real code, ecrecover returns nothing under EIP-8151, the comparison fails and the call reverts with Invalid signature. setSignerAddress (lines 64-68), behind onlyAdmin (lines 38-41), sets a new nonzero signer; admin() is an account without code at the block (nonce 55). Since NFTs are pulled from whatever address is the signer, a new signer must hold the NFTs and approve this contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the source has no isValidSignature call and the runtime code has no 0x1626ba7e selector.
- Ruled out: a key that already cannot sign: signer() is 0x4e1867dceada3b8a7276de291ac30808abb690dd, an account without code at the block.
- Ruled out: a direct path in this contract: the onlySigner modifier is declared but no function uses it, so the signer has no call here other than signing.
- Ruled out: a gas fault: ecrecover is the Solidity built-in, which forwards all gas.
- Ruled out: a check rechecked later: the signature is checked in the same call that uses it.

### Questions

- Is this contract still used? The study counts no calls in the 90 days to the block, and which NFT collections the signer approved for it needs logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
