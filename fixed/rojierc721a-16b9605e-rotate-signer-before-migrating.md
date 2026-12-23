---
id: rojierc721a-16b9605e-rotate-signer-before-migrating
format: 2
title: NFT allowlist mint stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the allowlist signer moves to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  name: ROJIERC721A
  code: verified
  code_url: https://etherscan.io/address/0x16b9605e78eae0ab2c9d5831d97298f11b73d783#code
  copies: 1
  upgradeable: 'no'
  admin: '0x328424e95ec34cc062627508efe55ad01988adab'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Replace the allowlist signer with setAllowlistSigningAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  file: contracts/erc721a/ROJIERC721A.sol
  line: 175
  has: function mint(uint256 quantity, bytes calldata signature) external payable requiresAllowlist(signature) whenNotPaused()
  says: the paid mint requires an allowlist signature and an unpaused contract
  for:
  - what
- id: recover
  source: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  file: contracts/erc721a/ROJIERC721A.sol
  lines:
  - 287
  - 288
  has: require(recoveredAddress == allowlistSigningAddress, "Invalid Signature");
  says: the signature is recovered with ECDSA and must match the stored allowlist signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  file: contracts/erc721a/ROJIERC721A.sol
  lines:
  - 267
  - 269
  has: function setAllowlistSigningAddress(address newSigningAddress) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an account with the admin role replaces the allowlist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  slot: 9
  is: '0x0000000000000000000000d262a7f3b8bb70ba511f977c86feada85d82094501'
  says: slot 9 holds the paused flag (1) and the allowlist signer 0xd262a7f3b8bb70ba511f977c86feada85d820945
  for:
  - what
- id: admin
  call: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x328424e95ec34cc062627508efe55ad01988adab'
  is: true
  says: 0x328424e95ec34cc062627508efe55ad01988adab holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-live
  nonce: '0x328424e95ec34cc062627508efe55ad01988adab'
  is: 529
  says: the admin account has sent 529 transactions, so it is a live key
  for:
  - justification
- id: paused
  call: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  source: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  file: contracts/erc721a/ROJIERC721A.sol
  lines:
  - 390
  - 392
  has: function unpause() public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an account with the admin role can unpause the contract
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  file: contracts/erc721a/ROJIERC721A.sol
  lines:
  - 259
  - 261
  has: payable(msg.sender).transfer(address(this).balance);
  says: mint payments go to the admin who withdraws them
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16b9605e78eae0ab2c9d5831d97298f11b73d783'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16b9605e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RojiERC721A: the paid mint recovers each signature with ECDSA and requires the allowlist signer
    stored in slot 9 (no code, nonce 0, no ERC-1271 path); the admin, a live account with 529 transactions, replaces
    it with setAllowlistSigningAddress and can unpause the paused mint. PQ-17 migration notice, INFORMATIONAL (was
    LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; stored allowlist signer replaceable by a live admin, a PQ-17 INFORMATIONAL notice"
  claims: "b452f1c9fda0ed550c20796eda5b97e25faeac42687a90661aaa22ba5a51e3a0"
related: []
---

## What happens

This NFT's paid mint needs an allowlist signature that ECDSA recovers to one stored signer key. If that key's account takes real code, the mint refuses every signature; an EIP-7702 delegation keeps working. The mint is paused at this block; the admin can unpause it and replace the key.

## Evidence

- The [verified source](https://etherscan.io/address/0x16b9605e78eae0ab2c9d5831d97298f11b73d783#code) requires the recovered address to equal the stored allowlist signer.
- setAllowlistSigningAddress lets the [admin](https://etherscan.io/address/0x328424e95ec34cc062627508efe55ad01988adab) replace that key; the same admin can unpause the mint.

## Reviewer notes

### Mechanism

mint (line 175) runs the requiresAllowlist modifier and whenNotPaused. requiresAllowlist (lines 271-290) builds an EIP-712 digest of Minter(msg.sender), recovers it with OpenZeppelin ECDSA and requires the result to equal allowlistSigningAddress. That private variable sits in storage slot 9, packed after Pausable's paused flag; at block 26,438,999 it holds 0xd262a7f3b8bb70ba511f977c86feada85d820945, an account with no code and nonce 0. setAllowlistSigningAddress (lines 267-269) replaces it, gated by DEFAULT_ADMIN_ROLE, which 0x328424e95ec34cc062627508efe55ad01988adab holds (an account with no code and nonce 529). The contract is paused; pause and unpause (lines 384-392) are admin-only. A new signer voids allowlist signatures issued by the old one, so the team re-signs its list after rotating. The admin and minters can also mint without a signature (mintAdmin, mintDirect), but buyers cannot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: requiresAllowlist has none (lines 271-290).
- Ruled out: a closed path: the contract is paused, but the admin role is held by an account with no code and nonce 529, which can unpause it.
- Ruled out: a rechecked signature: an allowlist signature is used in the same call that mints, so a buyer has not acted on it before the check.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards gas normally; the dossier lists no replays for this code.
- Ruled out: who holds the signer key: no check shows it; the key 0xd262…0945 has never sent a transaction, and the action is addressed to the admin, who can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
