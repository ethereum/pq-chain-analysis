---
id: dplglazynft-1ec66d30-fixed-signer
format: 2
title: Lazy-mint vouchers stop working if the fixed minter takes real code
status: candidate
severity: INFORMATIONAL
justification: 'A notice: redeeming breaks only if the minter moves its account to real code; an EIP-7702 delegation
  keeps working.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  name: DPLGLazyNFT
  code: verified
  code_url: https://etherscan.io/address/0x1ec66d304de2f9f18802a98d0e5c812394631217#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeem open vouchers, or move sales to a contract with a replaceable minter, before the minter's account
  takes real code.
evidence_level: source
checks:
- id: ctor
  source: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  file: contracts/DPLGLazyNFT.sol
  line: 40
  has: _setupRole(MINTER_ROLE, minter);
  says: the constructor grants MINTER_ROLE to one address and no other role
  for:
  - action
  - evidence-1
  - what
- id: redeem-public
  source: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  file: contracts/DPLGLazyNFT.sol
  line: 62
  has: function redeem(address redeemer, NFTVoucher calldata voucher) public payable returns (uint256) {
  says: anyone may send redeem with a voucher
  for:
  - what
- id: recover
  source: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  file: contracts/DPLGLazyNFT.sol
  line: 130
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  source: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  file: contracts/DPLGLazyNFT.sol
  line: 67
  has: require(hasRole(MINTER_ROLE, signer), "Signature invalid or unauthorized");
  says: the recovered signer must hold MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 129
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: granting a role needs that role's admin role
  for:
  - action
  - what
- id: admin-zero
  call: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE's admin is DEFAULT_ADMIN_ROLE, which the constructor never grants
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: token-1
  call: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x1b1ea5f6827467f1098abc29428bfd014a774a71'
  says: token 1 was minted through a voucher and is held by 0x1b1ea5f6
  for:
  - evidence-2
- id: minter-has-role
  call: '0x1ec66d304de2f9f18802a98d0e5c812394631217'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xca404a619c9bb9bacf5f913a1999f38c4d58376a'
  is: 'true'
  says: the sale's minter holds MINTER_ROLE at the block
  for:
  - notes
- id: minter-eoa
  code: '0xca404a619c9bb9bacf5f913a1999f38c4d58376a'
  is: empty
  says: the minter has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ec66d30, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-190, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DPLGLazyNFT: redeem mints only when the voucher recovers to an address holding MINTER_ROLE, granted
    once in the constructor; nobody holds its admin role, so it cannot be granted again; no ERC-1271. Buyers who
    submit vouchers lose if the minter takes real code and cannot make it vouch (unfixed: third-party). PQ-17, INFORMATIONAL,
    liveness. Refuter agreed. The card check rejected it for leaving the path state open and for an unchecked 0
    ETH claim; the reader added the refuter''s checks that the minter 0xca404a61 holds the role with no code (live),
    dropped the ETH claim and the answered question. Candidate: whether buyers paid off chain first stays open.'
- who: "reader-190"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem requires a MINTER_ROLE signer (line 67) nobody can grant (admin-zero); minter-has-role and minter-eoa show it live; any sender, so buyers cannot make it vouch"
  claims: "1688f5fbc26abaf08fdfda4c5e29634f04b4e89051f015c0e77001d201ef6415"
related: []
---

## What happens

Redeeming a voucher mints an NFT only if ECDSA recovers an account holding the minter role, granted once at deployment. Nobody can grant that role again, and there is no ERC-1271 path. If the minter takes real code, vouchers that buyers send revert.

## Evidence

- [redeem](https://etherscan.io/address/0x1ec66d304de2f9f18802a98d0e5c812394631217#code) recovers the voucher signer with ECDSA and requires hasRole(MINTER_ROLE, signer); only the constructor grants that role.
- [The contract](https://etherscan.io/address/0x1ec66d304de2f9f18802a98d0e5c812394631217#code) has no ERC-1271 selector, the minter role's admin role is empty, and token 1 exists at the block.

## Reviewer notes

### Mechanism

DPLGLazyNFT is not a proxy. The constructor grants MINTER_ROLE to one address (line 40) and no admin role. redeem (line 62) is public and payable: _verify hashes the EIP-712 NFTVoucher and calls ECDSA.recover (line 130), which reverts when ecrecover returns zero. redeem then requires hasRole(MINTER_ROLE, signer) (line 67) and msg.value >= minPrice (line 70), mints to the signer, transfers to the redeemer and credits the payment to the signer (line 80). grantRole needs the role's admin role (AccessControl.sol 129); getRoleAdmin(MINTER_ROLE) is 0x00 and nothing grants it, so nobody can add or replace a minter. Under EIP-8151 a minter whose account has real code recovers to nothing and every voucher reverts. Anyone, usually the buyer, sends redeem and cannot make the minter vouch; the minter could still redeem in its own transaction and vouch. ownerOf(1) is 0x1b1ea5f6.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: isValidSignature(bytes32,bytes) is absent and _verify uses ECDSA.recover only (line 130).
- Ruled out: An empty answer taken as a match: ECDSA.recover reverts on a zero address (ECDSA.sol 170-172).
- Ruled out: A replaceable minter: getRoleAdmin(MINTER_ROLE) is 0x00 and the constructor grants only MINTER_ROLE (line 40), so grantRole and revokeRole have no caller.
- Ruled out: A voucher paid for before the check: on chain the buyer pays in the same redeem call (line 70); off-chain payment is asked under Questions.
- Ruled out: Locked ETH: withdraw is the minter's own call, paying a 2,300-gas transfer to msg.sender (lines 86-95), which its own transaction can warm.
- Ruled out: A failure with nobody migrating: no fixed gas amount on the way to ecrecover.
- Ruled out: a closed path: at the block the minter 0xca404a619c9bb9bacf5f913a1999f38c4d58376a still holds MINTER_ROLE and has no code, so redeem is live.

### Questions

- Did buyers pay off chain (for example with a physical purchase) before receiving vouchers? If so a voucher is a signature another party relied on, and the row would be a rated re-checked-signature finding instead of a notice.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
