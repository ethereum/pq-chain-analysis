---
id: skellyeah-06c3afb9-signed-shortcut-lost
format: 2
title: Skell Yeah holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed meta-transactions stop for holders whose accounts take real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  name: SkellYeah
  code: verified
  code_url: https://etherscan.io/address/0x06c3afb91acd3e383795441f30ca39780fab65a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 27
impact: liveness
action: Tell holders to approve and transfer by direct calls once their accounts take real code; relayed meta-transactions
  stop for them.
evidence_level: source
checks:
- id: mt-verify
  source: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: mt-call
  source: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mt-selector
  selector: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay function is in the runtime code
  for:
  - what
- id: sender
  source: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: the acting user is the appended address on a self-call, else the caller
  for:
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  file: contracts/geneticchain/ERC721Sequential.sol
  line: 201
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token when the caller owns it or is approved, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-approval
  source: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  file: contracts/geneticchain/ERC721Sequential.sol
  line: 182
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll approves for the caller, with no signature
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: supply
  call: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  fn: totalSupply()(uint256)
  is: '2491'
  says: 2,491 tokens exist, held by their owners
  for:
  - whose
- id: self-held
  call: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: pub-minted
  call: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  fn: publicMinted()(uint256)
  is: '2490'
  says: 2,490 public tokens are minted
  for:
  - notes
- id: pub-max
  call: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  fn: publicMax()(uint256)
  is: '2490'
  says: the public cap, immutable, is 2,490
  for:
  - notes
- id: secure-cap
  source: '0x06c3afb91acd3e383795441f30ca39780fab65a6'
  file: contracts/GeneticChain721.sol
  line: 380
  has: require(_state._public + count <= publicMax, "exceed public supply");
  says: secureMint refuses any count past the public cap
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06c3afb9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SkellYeah (verified): executeMetaTransaction relays only when ecrecover returns the named user,
    with no ERC-1271 selector in either form; transferFrom and setApprovalForAll stay direct. The second recovery,
    secureMint against a fixed signer, is closed for good (2,490 of an immutable 2,490 public mints, the count never
    falls). No fixed gas. Migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter
    agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction verify (98-99) needs ecrecover == user; _msgSender (GeneticChain721.sol:488-494) falls back to msg.sender, so direct transferFrom/setApprovalForAll work; no 1271 selectors."
  claims: "ead85ee4d9f0fd6bd4da1eb6fd2d990b993ca3a41fec19c38c07e29c8f8a6c09"
related: []
---

## What happens

Skell Yeah is an NFT collection that runs a relayed call for a holder when the holder signs it with ECDSA. A holder whose account takes real code can no longer use that relay; transfers and approvals by direct call still work, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x06c3afb91acd3e383795441f30ca39780fab65a6#code) runs a call as the user only if ecrecover returns that user; there is no ERC-1271 path.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x06c3afb91acd3e383795441f30ca39780fab65a6#code) take the caller as the holder and need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, checks verify(): userAddress == ecrecover(EIP-712 hash, v, r, s) (lines 89-105), then calls address(this) with the user's address appended. msgSender() in ContentMixin (lines 11-22) reads that appended address when the caller is the contract itself, so approve, setApprovalForAll, transferFrom and safeTransferFrom act for the signer. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so verify fails; the same functions called directly use msg.sender (ERC721Sequential.sol lines 181-182, 195-204).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: the second recovery, secureMint, trusts a signer fixed in the code (GeneticChain721.sol line 96), but its path is closed for good: publicMinted is 2490, equal to the immutable publicMax, so the supply check (line 380) refuses any count above zero; State.set, the only function that could lower the counter, is never called.
- Ruled out: a contract holding value: it holds 0 ETH and none of its own tokens at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
