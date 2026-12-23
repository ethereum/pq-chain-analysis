---
id: bitrock-a907238a-signed-shortcut-lost
format: 2
title: BitRock holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  name: BitRock
  code: verified
  code_url: https://etherscan.io/address/0xa907238a396b4de66bc234e7a95d799b81d32ece#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcb45555baaf9fffda9eb71ba0fc4ceae2a03186e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to transfer and approve by direct calls, not signed relayed calls, once their accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify requires a non-zero signer and compares it with the address ECDSA recovers, with no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 63
  has: address(this).call(
  says: executeMetaTransaction requires verify to pass, then calls the contract itself with the user's address appended
  for:
  - evidence-1
  - what
- id: mixin
  source: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself acts for the appended address; any other call acts for its sender
  for:
  - evidence-2
  - what
- id: override
  source: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  file: contracts/BitRock.sol
  line: 656
  has: return ContextMixin.msgSender();
  says: BitRock takes the acting address from ContextMixin
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the holder or an approved address move a token, whether it calls directly or through the
    relay
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the caller, direct or relayed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: supply
  call: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  fn: totalSupply()(uint256)
  is: 6
  says: 6 tokens exist at the block
  for:
  - what
- id: public-off
  call: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  fn: isPublicSaleActive()(bool)
  is: false
  says: the public sale is off at the block
  for:
  - what
- id: private-off
  call: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  fn: isPrivateSaleActive()(bool)
  is: false
  says: the private sale is off at the block
  for:
  - what
- id: sale-setter
  source: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  file: contracts/BitRock.sol
  lines:
  - 243
  - 254
  has: function setPublicSaleState(bool state) external onlyOwner {
  says: the owner turns either sale on or off
  for:
  - what
- id: owner
  call: '0xa907238a396b4de66bc234e7a95d799b81d32ece'
  fn: owner()(address)
  is: '0xcb45555baaf9fffda9eb71ba0fc4ceae2a03186e'
  says: the contract's owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xcb45555baaf9fffda9eb71ba0fc4ceae2a03186e'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0xcb45555baaf9fffda9eb71ba0fc4ceae2a03186e'
  is: 23
  says: the owner account has sent 23 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a907238a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "7cf625d82f32eff62d5bc8b296d09bf66b8eaeaa99e47ecb80c2b6e0db7ad8fd"
related: []
---

## What happens

BitRock is an NFT collection of 6 tokens; its sales are off at this block, and its owner can turn them on again. Holders transfer or approve by a relayed call they sign with ECDSA, or directly. A holder whose account takes real code loses only the relayed path; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xa907238a396b4de66bc234e7a95d799b81d32ece#code) runs a call for the named user only if ECDSA recovers that user from the signature.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0xa907238a396b4de66bc234e7a95d799b81d32ece#code) also accept the holder's own direct call, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction, lines 33-67) builds a MetaTransaction from the user's stored nonce, requires verify() to return true, bumps the nonce, then calls the contract itself with the user's address appended. verify (lines 89-105) requires a non-zero signer and compares it with ecrecover of the typed hash; there is no ERC-1271 branch. The guards on this path are the non-zero signer, the nonce and the inner call's success; there is no pause flag, deadline or role check, so the path is open at the block. BitRock overrides _msgSender with ContextMixin.msgSender (line 656), which reads the appended address when the caller is the contract itself, so the relayed ERC-721 transfer, approve and setApprovalForAll (ERC721.sol lines 137, 156, 181) and onlyOwner functions (Ownable line 43) act for the signer. The same functions take a direct call from the holder or the owner. The paid mints use msg.sender and msg.value directly and are not reached through the relay. Under EIP-8151 a signer whose account has real code no longer recovers, so only its relayed calls fail.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 89-105) and the ERC-1271 selector 0x1626ba7e is not in the runtime code.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (ecrecover is called with all gas, lines 97-104), and the signature is checked in the same call that uses it, so no other party holds it to rely on later.
- Ruled out: a closed path: executeMetaTransaction has no pause or deadline; the contract's owner is an account without code at the block (nonce 23), so the sales it gates can be turned on again.
- Ruled out: copies and dependents: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
