---
id: noamaptoken-021530a5-signed-shortcut-lost
format: 2
title: Relayed signed calls stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signed shortcut is lost when an account takes real code; direct calls still do the same acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  name: noaMAPToken
  code: verified
  code_url: https://etherscan.io/address/0x021530a5aa52e8c68d7de4ce8302e2e525de035f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x937be33cc76117b967d33966099c81b2d1a9a383'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and the owner to send their own transactions once their accounts take real code; relayed signed
  calls stop for them.
evidence_level: source
checks:
- id: entry
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: executeMetaTransaction is the public entry of the relayed path
  for:
  - evidence-1
  - what
- id: verify
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV),
  says: the relayed call needs a signature that verifies for the user named in it
  for:
  - evidence-1
- id: recover
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: ecrecover(
  says: verify requires a nonzero user and that ecrecover returns that user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: after the check the contract calls itself with the user's call data
  for:
  - evidence-1
  - what
- id: mixin-relay
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: the appended user is read only when the contract calls itself
  for:
  - evidence-2
- id: mixin-direct
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on a direct call the sender is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/ERC721Tradable.sol
  line: 102
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is ContextMixin.msgSender
  for:
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: caller is not token owner nor approved");'
  says: transferFrom checks _msgSender, which is the caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-all
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for _msgSender
  for:
  - evidence-2
  - what
- id: mint
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/ERC721Tradable.sol
  line: 54
  has: function mintTo(address _to) public onlyOwner {
  says: minting is an owner-only public function the owner can call directly
  for:
  - action
  - evidence-2
  - what
- id: domain-once
  source: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  file: /Users/funami/Documents/telhi/MAP_Playable_Music/contracts/common/meta-transactions/EIP712Base.sol
  line: 31
  has: initializer
  says: the domain separator is written once, through an initializer
  for:
  - what
- id: code
  code: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  is: contract
  says: the contract is deployed at the block
  for:
  - what
- id: no-1271
  bytecode: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: domain
  call: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0xfd48ed91f937a722a9f6eef7dfa521219c976b4b0630d8a85fb540b72233b9d9'
  says: the EIP-712 domain separator is set for this address on mainnet, so signatures can verify
  for:
  - what
- id: supply
  call: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  fn: totalSupply()(uint256)
  args: []
  is: '10'
  says: ten tokens have been minted, so holders exist who can use the path
  for:
  - what
- id: owner
  call: '0x021530a5aa52e8c68d7de4ce8302e2e525de035f'
  fn: owner()(address)
  args: []
  is: '0x937be33cc76117b967d33966099c81b2d1a9a383'
  says: the owner role that can mint is held by 0x937be33cc76117b967d33966099c81b2d1a9a383
  for:
  - action
- id: owner-code
  code: '0x937be33cc76117b967d33966099c81b2d1a9a383'
  is: empty
  says: the owner is an account without code, so its signature counts today
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-021530a5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT contract with a relayed meta-transaction path checked by ecrecover against the named user;
    every relayed act stays open by a direct call, and the path is live at the block. PQ-19 migration notice, INFORMATIONAL
    (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires ecrecover to return the named user (NativeMetaTransaction.sol 89-105); relayed acts are public functions; domain separator read; live"
  claims: "fabb9edd70be1bdc29ea2060b395848ac70e46f9154b6e7f4d151fbb06c3a8ab"
related: []
---

## What happens

This NFT contract runs a relayed call for a user when the call carries that user's ECDSA signature, and the path is open at the block. An account that takes real code loses this shortcut; an EIP-7702 delegation keeps working. Direct calls to transfer, approve or mint stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x021530a5aa52e8c68d7de4ce8302e2e525de035f#code) runs the call only when ecrecover returns the user it names, and asks no ERC-1271 check.
- [msgSender](https://etherscan.io/address/0x021530a5aa52e8c68d7de4ce8302e2e525de035f#code) returns the caller on a direct call, so transfers, approvals and the owner's mint stay open.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a hash of the user's nonce, the user and the call data, and verify (lines 89-105) requires that ecrecover over the EIP-712 hash equals the user named in the call, which must not be zero. It then raises that user's nonce and calls the contract itself with the user's address appended. ContextMixin.msgSender reads that appended address when the caller is the contract itself and returns msg.sender otherwise; ERC721Tradable makes it the _msgSender used by ERC721 (OpenZeppelin 4.7.0) and Ownable. So every relayed act (transfer, approve, setApprovalForAll, and the owner's mintTo, transferOwnership, renounceOwnership) is the same public function a user can call directly. Guards on the signed path: the nonzero user, the per-user nonce, the domain separator written once by the constructor through an initializer (no setter), and the relayed function's own checks. No pause, phase or cap sits on it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify compares the recovered address only (lines 96-105), and the runtime code holds no 0x1626ba7e.
- Ruled out: PQ-16, PQ-17 or PQ-21: the recovered address is the user named in the call, and every relayed act is a public function that user can call directly.
- Ruled out: a dormant or closed path: the domain separator is set at the block, nothing can pause the path, and tokens exist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
