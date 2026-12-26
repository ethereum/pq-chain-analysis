---
id: treasurercontroller-d2ae60e2-fixed-signer
format: 2
title: Users' NFTs in the TreasurerWallet lock if the operator signer takes real code
status: confirmed
severity: HIGH
justification: Withdrawals need a fixed operator signature; if that account takes real code, users cannot withdraw
  their NFTs.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  name: TreasurerController
  code: verified
  code_url: https://etherscan.io/address/0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Point the TreasurerWallet at a new controller or migrate its NFTs before the signer's account takes real
  code.
evidence_level: source
checks:
- id: signer-getter
  call: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  fn: signer()(address)
  is: '0x30841ef8bf7c82b95f8b139e888a82fdecb003c7'
  says: the controller's signer is 0x30841ef8
  for:
  - justification
  - what
- id: signer-code
  code: '0x30841ef8bf7c82b95f8b139e888a82fdecb003c7'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  fn: paused()(bool)
  is: false
  says: signature usage is not paused at the block
  for:
  - notes
- id: owner
  call: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  fn: owner()(address)
  is: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
  says: the controller owner is 0x01699b85
  for:
  - notes
- id: owner-live
  nonce: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
  min: 1
  says: the owner account has sent transactions and is live
  for:
  - what
- id: wallet-slot
  storage: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  slot: '0x3'
  is: '0x000000000000000000000000a9ee71c587d1d72314bf385bbcb840e440becbf9'
  says: slot 3 of the controller holds the TreasurerWallet 0xa9ee71c5
  for:
  - what
- id: wallet-controller
  call: '0xa9ee71c587d1d72314bf385bbcb840e440becbf9'
  fn: controller()(address)
  is: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  says: the wallet's controller is this contract
  for:
  - action
  - evidence-2
  - what
- id: wallet-owner
  call: '0xa9ee71c587d1d72314bf385bbcb840e440becbf9'
  fn: owner()(address)
  is: '0x01699b85936319190cbe11bd73fa664e7b39ca6d'
  says: the wallet owner is the same live account 0x01699b85
  for:
  - notes
- id: wallet-locked
  call: '0xa9ee71c587d1d72314bf385bbcb840e440becbf9'
  fn: isLocked()(bool)
  is: false
  says: the wallet is unlocked at the block
  for:
  - notes
- id: signer-constructor
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  lines:
  - 380
  - 383
  has: signer = _signer;
  says: the constructor sets signer once
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  lines:
  - 416
  - 419
  has: hash.toEthSignedMessageHash().recover(signature)
  says: withdrawal vouchers are recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: is-signer
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  lines:
  - 426
  - 427
  has: return signer == account;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  line: 1533
  has: function withdrawERC721(address token, uint256 identifier, address beneficiary, uint256 timestamp, bytes
    calldata signature) external onlyValidSignatureAndTimestamp(signature, timestamp)
  says: withdrawERC721 needs a signed voucher for the caller
  for:
  - what
- id: modifier
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  line: 846
  has: 'require(_isValidSignatureAndData(_msgSender(), signature), "Controller: invalid signature for caller and
    data");'
  says: the withdrawal modifier checks the voucher against the caller and calldata
  for:
  - what
- id: wallet-withdraw
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  line: 1420
  has: function withdrawERC721(address token, uint256 identifier, address beneficiary) external onlyUnlocked onlyController
  says: the wallet transfers NFTs only on the controller's call
  for:
  - evidence-2
  - what
- id: wallet-transfer
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  line: 1423
  has: IERC721(token).safeTransferFrom(address(this), beneficiary, identifier, "");
  says: the wallet sends the NFT to the beneficiary the caller named
  for:
  - what
- id: migrate
  source: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  file: TreasurerController.sol
  line: 1391
  has: function migrateERC721(address[] calldata tokens, uint256[] calldata identifiers, address wallet) external
    onlyOwner
  says: the wallet owner can migrate NFTs out with migrateERC721
  for:
  - action
  - what
- id: no-1271
  selector: '0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the controller has no ERC-1271 function
  for:
  - evidence-2
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm recovery still returns no address for
    an account with real code
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d2ae60e2, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified TreasurerController 0xd2ae60e2, not a proxy, no upgrade; it controls TreasurerWallet 0xa9ee71c5
    (storage slot 3, wallet controller() is this address). The public signer 0x30841ef8 is set once in the SignatureBouncer
    constructor (line 382) with no setter, and the four withdrawal functions (withdrawERC721/1155/1155Batch/MixedBatch)
    recover a voucher with ECDSA only and require isSigner(recovered) (lines 416-419, 426-427); no ERC-1271 selector.
    Users submit the operator''s voucher; the signer is a third party (no code, nonce 0) and the code never asks
    its account, so unfixed: third-party. PQ-17 INFORMATIONAL migration notice, funds-locked if nobody acts: the
    wallet''s user withdrawal path stops, though the live owner 0x01699b85 (same owner as the wallet) can startMigration
    and migrateERC721/1155 out. paused() is false and the wallet is unlocked at the block. Refuter r-d2ae60e2 agreed
    with no objection; no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show the signer set once, ECDSA-only recovery in the withdrawal modifier, and the wallet paying only the controller's beneficiary; PQ-17 fits and no duplicate."
  claims: "1f8f9f5ae9d6c2ee2e773131847a3e633aab751993aa7daaf7ad3281ef6a7551"
- who: "skylenet:T-01a299cb-f191-743d-8b13-4cd9476be8cc, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Users submit the fixed operator signer's voucher and cannot make its account vouch; the constructor is the only writer of signer, and setController changes the wallet's controller, not the signer."
  claims: "d44aba21322d2463fd34276888334525548bf777185140efcc3f13e9db459b5e"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok, no other card covers it; the wallet owner can still migrate the NFTs, so HIGH, not CRITICAL, by R3/R4."
  claims: "c2bcd6c3626418a38a5b31379c19e57198b27935a2ee66f3e10f70c5352ab28d"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and header facts re-ran ok, no other card covers this issue; the wallet's owner can migrate the NFTs to a new wallet, so only that act prevents the lock: HIGH by R3/R4."
  claims: "c2bcd6c3626418a38a5b31379c19e57198b27935a2ee66f3e10f70c5352ab28d"
related: []
---

## What happens

Users withdraw NFTs from wallet 0xa9ee71c5 with fixed signer 0x30841Ef8's voucher. A warm signer still recovers no address; only the signer's own code can vouch, and users cannot make it run first. If the signer takes real code, users cannot withdraw; the wallet owner can migrate the NFTs.

## Evidence

- [TreasurerController.sol](https://etherscan.io/address/0xd2ae60e2516bee8fd110a4ca11608ce19c36c1fd#code) sets signer once in its constructor and recovers each withdrawal voucher with ECDSA against that signer.
- [The wallet](https://etherscan.io/address/0xa9ee71c587d1d72314bf385bbcb840e440becbf9#code) transfers NFTs only to the controller's beneficiary; users submit the voucher, and the code has no ERC-1271 path.

## Reviewer notes

### Mechanism

TreasurerController's SignatureBouncer constructor sets the public `signer` once (TreasurerController.sol 381-383) and has no setter. Each withdrawal entry point (withdrawERC721 at 1533, withdrawERC1155 at 1546, withdrawERC1155Batch at 1560, withdrawMixedBatch at 1579) carries onlyValidSignatureAndTimestamp (843-849): it requires the signature unused and valid for the caller and calldata through _isValidSignatureAndData (399-410) and _isValidDataHash (416-419), which recovers with ECDSA.recover (ecrecover) and requires isSigner(recovered) (426-427, signer == account). Passing calls the wallet at slot 3 (0xa9ee71c5), whose withdrawERC721/1155 functions are onlyController and transfer the NFTs to the beneficiary the caller names (1420-1449). The controller is not upgradeable; owner is 0x01699b85 (live EOA, nonce 31), paused() is false, signer 0x30841ef8 has no code and nonce 0. The wallet owner is the same 0x01699b85 and can startMigration (1380) and migrateERC721/1155 (1391, 1404) to a new wallet. Users send the withdrawal with the operator's voucher, so the checking transaction is theirs. The signer is a third party: only its own account code can vouch under the amended EIP-8151, and a user cannot make that code run first. A warm signer does not help either: ECDSA.recover forwards all gas, and the failure is the empty recovery, not the gas price. So `unfixed: third-party`.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the verified source has no isValidSignature path; ECDSA.recover is the only check.
- Ruled out: A signer setter: the constructor is the only writer of signer; the source marks it immutable and no function assigns it.
- Ruled out: setController as a key setter: it changes the wallet's controller (917-922), not the controller's signer; the signer stays fixed.
- Ruled out: A vouch for users: the signer is a third party; only its own code can vouch, and the user who submits the voucher cannot make it run first.
- Ruled out: Warmth as a fix: ECDSA.recover calls ecrecover with no gas cap (line 239); the failure is the empty recovery, not the gas price.
- Ruled out: Another user exit: the wallet's only user withdrawal path is the controller's signed functions; the owner's migrate functions are onlyOwner.
- Ruled out: Not locked for good if the team acts: the wallet owner can startMigration and migrate the NFTs to a new wallet; impact is what happens if nobody acts.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to HIGH by R3/R4 (the owner, 2026-12-25), not CRITICAL: the wallet's owner can migrate the NFTs to a new wallet, so only that act prevents the lock.
