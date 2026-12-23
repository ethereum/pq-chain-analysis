---
id: lastdragonsgen1-324ba493-signed-shortcut-lost
format: 2
title: LastDragons Gen1 holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path stops for an account with real code; its direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  name: LastDragonsGen1
  code: verified
  code_url: https://etherscan.io/address/0x324ba493795b3347095d6edaecfdf5462df3dd57#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12cfbaa32ec9cea0971941321411b2979ce46bb7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Tell holders whose accounts move to real code to send transfers and approvals directly; relayed calls stop
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  file: LastDragonsGen1.sol
  lines:
  - 240
  - 251
  has: signer ==
  says: verify() accepts a meta-transaction only when ecrecover of its EIP-712 hash equals the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  file: LastDragonsGen1.sol
  line: 221
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction calls the contract itself with the signed function and the user's address appended
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  file: LastDragonsGen1.sol
  line: 121
  has: if (msg.sender == address(this)) {
  says: the appended user is taken as sender only on a self-call from the relay
  for:
  - justification
- id: direct-sender
  source: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  file: LastDragonsGen1.sol
  line: 131
  has: sender = payable(msg.sender);
  says: on a direct call the sender is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-guard
  source: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  file: LastDragonsGen1.sol
  line: 402
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token for its holder or an approved operator, by sender and without a signature
  for:
  - action
  - evidence-2
  - what
  - whose
- id: approve-all
  source: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  file: LastDragonsGen1.sol
  line: 396
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the sender, so a direct call needs no signature
  for:
  - evidence-2
- id: supply
  call: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  fn: totalSupply()(uint256)
  is: '798'
  says: 798 tokens have been minted at the block
  for:
  - what
  - whose
- id: owner
  call: '0x324ba493795b3347095d6edaecfdf5462df3dd57'
  fn: owner()(address)
  is: '0x12cfbaa32ec9cea0971941321411b2979ce46bb7'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x12cfbaa32ec9cea0971941321411b2979ce46bb7'
  is: empty
  says: the owner holds no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x12cfbaa32ec9cea0971941321411b2979ce46bb7'
  is: 888
  says: the owner has sent 888 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-324ba493, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LastDragonsGen1: relayed calls recover the named user with ECDSA only (verify, lines 240-251),
    no ERC-1271; every relayed function also works as a direct call (line 131). PQ-19 notice, INFORMATIONAL (was
    LOW). Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires ecrecover == user (lines 240-251); direct calls act as their own sender; checks pass"
  claims: "90312e87dcd905e5f27295fb31527265066fe69e781591d848ac7b7a2d0b44dd"
related: []
---

## What happens

This NFT collection, with 798 tokens minted, lets a relayer run any of its functions for a user who signs the call with ECDSA. A user whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x324ba493795b3347095d6edaecfdf5462df3dd57#code) requires the ECDSA-recovered address to equal the user named in the call.
- In the [verified source](https://etherscan.io/address/0x324ba493795b3347095d6edaecfdf5462df3dd57#code), a direct call acts as its own sender, so transfers and approvals need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 208-225) builds a MetaTransaction with the user's nonce, requires verify() (lines 240-251: signer != 0 and signer == ecrecover(EIP-712 hash, v, r, s)), bumps the nonce and calls itself with the user's address appended. ContextMixin.msgSender (lines 120-134) reads that appended address when msg.sender is the contract itself, else returns msg.sender; _msgSender is overridden to it (line 586). transferFrom, safeTransferFrom, approve and setApprovalForAll all use _msgSender, so each is open to the holder's direct call. mintTo is public and payable for anyone. onlyOwner functions also use _msgSender, so the owner (an account without code at the block, nonce 888) can act directly too. No ERC-1271 path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: verify() (lines 240-251) has none, so a user with real code loses the relayed path.
- Ruled out: a gas amount fixed in the code: ecrecover is the Solidity builtin with all gas forwarded; the scanner found no constant gas for the recovery.
- Ruled out: funds locked: the contract holds no ETH at the block, and every relayed act is also a direct call through _msgSender.
- Ruled out: a signature another party holds and acts on later: each meta-transaction is checked once when relayed and its nonce consumed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
