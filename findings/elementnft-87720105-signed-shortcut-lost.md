---
id: elementnft-87720105-signed-shortcut-lost
format: 2
title: Element NFT meta-transactions stop for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signer loses relayed calls only by moving to real code; direct calls and EIP-7702 delegations keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  name: ElementNft
  code: verified
  code_url: https://etherscan.io/address/0x87720105ec237b560dafa36793f8c758c79b7a52#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa94bee17fd3ef69c072338e187ba9b49cc02098a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the owner and holders that signed meta-transactions stop once their account takes real code, and to
  call the contract directly.
evidence_level: source
checks:
- id: recover
  source: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  file: ElementNft.sol
  lines:
  - 1573
  - 1582
  has: ecrecover(
  says: verify requires a non-zero user and compares it with the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  file: ElementNft.sol
  lines:
  - 1538
  - 1539
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender-self
  source: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  file: ElementNft.sol
  line: 1367
  has: if (msg.sender == address(this)) {
  says: the appended user is taken only when the contract calls itself
  for:
  - evidence-2
  - justification
  - what
- id: sender-direct
  source: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  file: ElementNft.sol
  line: 1378
  has: sender = payable(msg.sender);
  says: otherwise the direct caller is the sender, so every function stays open to a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  fn: name()(string)
  is: Element
  says: the token's name is Element
  for:
  - what
- id: paused
  call: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  fn: getPaused()(bool)
  is: 'true'
  says: minting is paused at the block
  for:
  - what
- id: supply
  call: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token id was ever minted
  for:
  - what
- id: supply-fn
  source: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  file: ElementNft.sol
  line: 1768
  has: return _nextTokenId.current() - 1;
  says: totalSupply counts token ids ever minted, from 1, not tokens that exist
  for:
  - what
- id: burned
  call: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  reverts_with: 'ERC721: owner query for nonexistent token'
  says: token 1, the only one ever minted, no longer exists
  for:
  - what
- id: setpaused
  source: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  file: ElementNft.sol
  lines:
  - 1671
  - 1672
  has: function setPaused(bool _paused) public onlyOwner {
  says: the owner can lift the pause
  for:
  - what
- id: owner
  call: '0x87720105ec237b560dafa36793f8c758c79b7a52'
  fn: owner()(address)
  is: '0xa94bee17fd3ef69c072338e187ba9b49cc02098a'
  says: owner() returns 0xa94bee17fd3ef69c072338e187ba9b49cc02098a
  for:
  - action
  - what
- id: owner-code
  code: '0xa94bee17fd3ef69c072338e187ba9b49cc02098a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xa94bee17fd3ef69c072338e187ba9b49cc02098a'
  is: 65
  says: the owner has sent 65 transactions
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
- who: r-87720105, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Element NFT: the meta-transaction relay accepts only ecrecover == user (no ERC-1271); direct
    calls stay open. Minting paused and no token exists, but the owner (no code, nonce 65) can lift the pause: dormant.
    LOW to INFORMATIONAL PQ-19. Refuter agrees; no corrections. Not settled here: anything outside the signed path.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "871ef19a163ffb901e75b35aa10416a0cd361855468e15aacdaf1e803f888974"
related: []
---

## What happens

Element NFT runs its functions for a user who signs an ECDSA meta-transaction, or who calls it directly. Minting is paused and no token exists; its owner, an account without code, can restart minting. A signer whose account takes real code loses the signed path and keeps direct calls.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x87720105ec237b560dafa36793f8c758c79b7a52#code) runs a call for a user only if ecrecover returns that user; it has no ERC-1271 branch.
- [_msgSender](https://etherscan.io/address/0x87720105ec237b560dafa36793f8c758c79b7a52#code) takes the user appended by the relay, else the caller, so the same functions stay open to a direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1510-1544) builds the MetaTransaction with the user's nonce, requires verify (lines 1566-1583), which requires a non-zero user and compares it with ecrecover over the EIP-712 digest, then increments the nonce and calls address(this) with the user appended (lines 1538-1539). msgSender (lines 1362-1381) returns the appended user when the caller is the contract itself, else msg.sender. approve, setApprovalForAll, transferFrom, safeTransferFrom, mintTo and every onlyOwner function (line 1044) use _msgSender, so a user or the owner may act by signature or by a direct call. mintNft uses msg.sender and is not relayable. At the block getPaused() is true, totalSupply() is 1 (one token id ever minted, line 1768) and ownerOf(1) reverts as nonexistent, so no token exists. owner() is 0xa94bee17fd3ef69c072338e187ba9b49cc02098a, an account without code and nonce 65, which can call setPaused (line 1671). The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 1566-1583).
- Ruled out: a fixed gas amount: verify calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a path closed for good: minting is paused, but the owner is a live account without code (nonce 65) and setPaused is onlyOwner.
- Ruled out: a signature another party holds and relies on later: the meta-transaction is checked and used in the same call, and its nonce is spent at once.
- Ruled out: proxies or copies: the dossier lists none, and the address is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
