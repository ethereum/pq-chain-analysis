---
id: boredapepirateclub-9f2a77af-rotate-signer-before-migrating
format: 2
title: BoredApePirateClub voucher signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant voucher signer; once its account takes real code, vouchers fail until the owner sets a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  name: BoredApePirateClub
  code: verified
  code_url: https://etherscan.io/address/0x9f2a77af15af87a035e3947eb05a2d02f08d0de4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x038a4e4c30e4cd42daeca44ca462b958598c291f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setVoucherSigner or startPresale before that signer's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: boredapepirateclub.sol
  line: 278
  has: return ECDSA.recover(digest, voucher.signature);
  says: verifyVoucher recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: voucher-check
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: boredapepirateclub.sol
  line: 109
  has: require(verifyVoucher(voucher) == voucherSigner, "Invalid voucher");
  says: mintWithVoucher requires the recovered address to equal the stored voucher signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-voucher
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: boredapepirateclub.sol
  lines:
  - 94
  - 117
  has: function mintWithVoucher(uint256 n, Voucher calldata voucher)
  says: mintWithVoucher verifies a voucher and mints the requested tokens
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: boredapepirateclub.sol
  lines:
  - 221
  - 223
  has: function setVoucherSigner(address _signer) external onlyOwner
  says: setVoucherSigner replaces the stored voucher signer and is onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: boredapepirateclub.sol
  lines:
  - 226
  - 235
  has: voucherSigner = _signer;
  says: startPresale sets the voucher signer to the address given
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner checks the caller is the current owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-unset
  call: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  fn: voucherSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored voucher signer is zero at the block
  for:
  - justification
  - what
- id: owner
  call: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  fn: owner()(address)
  is: '0x038a4e4c30e4cd42daeca44ca462b958598c291f'
  says: the contract owner is 0x038a4e4c30e4cd42daeca44ca462b958598c291f
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x038a4e4c30e4cd42daeca44ca462b958598c291f'
  min: 1
  says: the owner has sent transactions, so it is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x038a4e4c30e4cd42daeca44ca462b958598c291f'
  is: empty
  says: the owner holds no contract code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-revert
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: if (signer == address(0)) {
  says: ECDSA treats a recovery returning no address as invalid
  for:
  - justification
  - what
- id: throw
  source: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 35
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes ECDSA.recover revert
  for:
  - justification
  - what
- id: no-1271
  selector: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: mode-open
  call: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  fn: mintMode()(uint8)
  is: 2
  says: the public mint mode is Open at the block
  for:
  - notes
- id: price-zero
  call: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  fn: tokenPrice()(uint256)
  is: 0
  says: the public mint price is zero at the block
  for:
  - notes
- id: total-supply
  call: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  fn: totalSupply()(uint256)
  is: 38
  says: 38 tokens are minted at the block
  for:
  - notes
- id: cap
  call: '0x9f2a77af15af87a035e3947eb05a2d02f08d0de4'
  fn: cap()(uint256)
  is: 1000
  says: the mint cap is 1000 at the block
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
- who: r-9f2a77af, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): mintWithVoucher verifies an ECDSA voucher against
    the stored voucherSigner, so a signer account that takes real code cannot sign until the signer is replaced;
    an EIP-7702 delegation keeps working. At block 26,438,999 voucherSigner is zero (dormant, not closed: owner
    0x038a4e4c30e4cd42daeca44ca462b958598c291f is a code-less live account with nonce 133 and can call setVoucherSigner
    or startPresale, both onlyOwner). No ERC-1271 path. Fix: replace the voucher signer before that account takes
    real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithVoucher recovers an ECDSA voucher against stored voucherSigner; signer unset (dormant), owner live and can set it via setVoucherSigner or startPresale, no ERC-1271"
  claims: "3b533fe8600f269d94504569398af007f15d31db4c4cd092ed2d17f19c166eb7"
related: []
---

## What happens

This contract mints NFTs with an ECDSA voucher checked against a stored voucher signer. The signed path is dormant at this block: the signer is unset and the live owner can set one. If a signer's account takes real code, vouchers fail until the owner replaces it; EIP-7702 delegations still work.

## Evidence

- The [verified source](https://etherscan.io/address/0x9f2a77af15af87a035e3947eb05a2d02f08d0de4#code) recovers the voucher signer with ECDSA and requires it to equal the stored signer.
- The [owner](https://etherscan.io/address/0x038a4e4c30e4cd42daeca44ca462b958598c291f) is a live account that can set a new signer with setVoucherSigner or startPresale.

## Reviewer notes

### Mechanism

mintWithVoucher (boredapepirateclub.sol lines 94-117) hashes the voucher with EIP-712 and calls verifyVoucher (lines 272-279), which returns ECDSA.recover(digest, voucher.signature). Line 109 requires that recovered address to equal the stored voucherSigner (line 51). OpenZeppelin ECDSA 4.5.0 tryRecover calls ecrecover (ECDSA.sol line 169) and treats a zero result as InvalidSignature (lines 170-172); recover then reverts through _throwError (lines 27, 104-105). So under EIP-8151, when the voucher signer's account has real code and ecrecover returns no address, verifyVoucher reverts and mintWithVoucher fails for every voucher until the signer is replaced. The owner sets voucherSigner in setVoucherSigner (lines 221-223) and startPresale (lines 226-235), both onlyOwner (Ownable.sol lines 42-45). At block 26,438,999 voucherSigner() is zero, mintMode() is Open (2), tokenPrice() is zero, totalSupply() is 38 and cap() is 1000; owner() is 0x038a4e4c30e4cd42daeca44ca462b958598c291f, an account with no code and nonce 133, so the owner can set a voucher signer at any time. The voucher path is therefore dormant, not closed for good. While the signer is zero, mintWithVoucher cannot succeed: a valid recovery is never address(0) (ECDSA.sol lines 170-172) and the require compares it with zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: the verified source calls no isValidSignature, and the selector 0x1626ba7e is absent from the runtime code (check no-1271).
- Ruled out: key-state and setter: voucherSigner is zero at the block, but the owner is a live account with no code and nonce 133 (checks owner, owner-live, owner-eoa), and the onlyOwner setters setVoucherSigner and startPresale can install a signer (checks setter, presale, only-owner); the path is dormant, not closed for good.
- Ruled out: breaks-by-itself: nothing fails on activation alone; verifyVoucher forwards the default gas to ECDSA.recover with no fixed cap, so the higher recovery price does not break it; the failure needs the signer's account to take real code.
- Ruled out: direct-path: the recovered address is the stored voucher signer, not the caller, so this is not a user signed shortcut; the separate public mint is open and free at the block (mintMode Open, tokenPrice 0) and does not use a signature.
- Ruled out: wrong-code: the verified source at this address is BoredApePirateClub; the reader's copy table lists one address running this code, so there is no other copy to consider.
- Ruled out: no replay cited: the dossier lists no replay for this address, and the signed path is dormant at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
