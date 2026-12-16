---
id: creature-e68a3ce8-signed-shortcut-lost
format: 2
title: Element NFT relay stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the relayed path; the direct calls stay open, so nothing
  locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0xe68a3ce8bea4883f340c7121428882a2a210cd38#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbb3da31029cd22bcec9615322c43663741b510fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call the contract directly once their account takes real code; the relayed path stops and
  the direct calls need no change.
evidence_level: source
checks:
- id: code-here
  code: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  is: contract
  bytes: 8747
  says: the address holds 8,747 bytes of contract code, so the card speaks of code that runs there
  for:
  - notes
- id: relay-selector
  selector: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay's entry function is in the deployed runtime code
  for:
  - what
- id: relay-verify
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: NativeMetaTransaction.sol
  lines:
  - 40
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: a relayer passes a user's address, a call and a signature, and the relay requires the signature to verify
    for that user
  for:
  - evidence-1
  - what
- id: ecrecover-match
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: NativeMetaTransaction.sol
  lines:
  - 96
  - 105
  has: signer == ecrecover(
  says: the signature is accepted only when ecrecover recovers exactly the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: nonce-consumed
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: NativeMetaTransaction.sol
  lines:
  - 51
  - 52
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: each relayed call consumes one of the user's nonces, so a signature cannot be reused
  for:
  - notes
- id: relay-tail
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: ContentMixin.sol
  lines:
  - 11
  - 23
  has: if (msg.sender == address(this))
  says: in the relay's inner call the contract reads the user's address appended to the calldata
  for:
  - notes
- id: msgsender-override
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: ERC721Tradable.sol
  lines:
  - 117
  - 124
  has: return ContextMixin.msgSender();
  says: the token functions take the actor from that override, not from msg.sender
  for:
  - notes
- id: direct-mint
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: ERC721Tradable.sol
  lines:
  - 75
  - 80
  has: _safeMint(msg.sender, currentTokenId)
  says: the public mint function mints to whoever calls it directly and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-authority
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: ERC721.sol
  lines:
  - 150
  - 157
  has: 'ERC721: transfer caller is not owner nor approved'
  says: token transfers act by the caller's own authority as owner or approved address, with no signature
  for:
  - action
  - what
- id: approve-authority
  source: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  file: ERC721.sol
  lines:
  - 112
  - 121
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approvals act by the caller's own authority as owner or approved-for-all, with no signature
  for:
  - action
  - what
- id: token-name
  call: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  fn: name()(string)
  is: Element
  says: the collection's token name at the block, which the card's title uses
  for:
  - notes
- id: mint-price
  call: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  fn: getPrice()(uint256)
  is: 60000000000000000
  says: the mint's price at the block, set by the owner, so the direct mint is open to anyone who pays it
  for:
  - evidence-3
  - what
- id: supply-one
  call: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  fn: totalSupply()(uint256)
  is: 1
  says: one token has been minted at the block
  for:
  - evidence-3
- id: token-holder
  call: '0xe68a3ce8bea4883f340c7121428882a2a210cd38'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x7ec04f8f4966288ca58d87125611f9bc62e54c3b'
  says: the minted token's holder is an address other than the contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe68a3ce8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Element NFT collection: its meta-transaction relay accepts a call only when ecrecover recovers
    exactly the user named in it (no ERC-1271 selector in the 8,747-byte code, so no second signed path), so a user
    whose account takes real code loses the relayed path while mint at the owner-set 0.06 ETH price, transfer and
    approve all stay open by direct call; an EIP-7702 delegation still recovers. PQ-19 (signed-shortcut-lost) re-rated
    LOW to INFORMATIONAL as a migration notice. Live enough to matter: one token exists at the block with its holder,
    the price is 0.06 ETH, and the owner is set. The card does not claim the relay''s mint path works (a relayed
    mint would mint to the contract itself and revert, noted as ruled out); the owner''s own 2,300-gas withdraw
    is a separate migration consequence this notice does not cover. Author and refuter agree; no correction was
    needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled: the relay's verify() needs ecrecover to match the named user (NativeMetaTransaction.sol:47,98-99) and mint, transfer, approve take no signature; no other finding covers this address."
  claims: "3c1eb6ebd24bf8d44148f90492e63761b8dc92f9e4674c251b79a2ccc4f1050c"
related: []
---

## What happens

A user can act through a relayer by signing a meta-transaction. The signature must recover to the named user, so an account that takes real code loses this path; an EIP-7702 delegation still recovers. The same acts stay open by a direct call; minting is open to anyone who pays the owner's price.

## Evidence

- The [relayed call](https://etherscan.io/address/0xe68a3ce8bea4883f340c7121428882a2a210cd38#code) verifies the signature with ecrecover and requires it to recover to the user named in the call.
- The [mint](https://etherscan.io/address/0xe68a3ce8bea4883f340c7121428882a2a210cd38#code) mints to whoever calls it directly and needs no signature.
- One token is minted and [minting](https://etherscan.io/address/0xe68a3ce8bea4883f340c7121428882a2a210cd38) costs a price the owner sets.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) takes a userAddress, a function signature and v, r, s; it hashes MetaTransaction(nonce, from, functionSignature) under the EIP-712 domain fixed in the constructor and requires verify(userAddress, ...): userAddress must equal ecrecover(toTypedMessageHash(hash), v, r, s) (lines 96-105). It then calls address(this) with the signature bytes and the 20-byte userAddress appended; _msgSender (ERC721Tradable.sol, lines 117-124) reads that suffix through ContextMixin (ContentMixin.sol, lines 11-23) when msg.sender is the contract itself, so approve, setApprovalForAll, transferFrom and safeTransferFrom (ERC721.sol, lines 112-183) act for the named user. mintNft (ERC721Tradable.sol, lines 75-80) reads raw msg.sender, so a relayed mint would mint to the contract itself and fail; the direct mint mints to the caller. Guards on the signed path at block 26,438,999: the zero-address check, the signature match and a per-user nonce (lines 51-52); no pause, phase or flag can close the path. State: totalSupply() is 1, held at 0x7ec04f8f4966288ca58d87125611f9bc62e54c3b; the mint's price is 0.06 ether, set by the owner; the code is one verified 8,747-byte contract, no proxy. Under EIP-8151, ecrecover returns nothing for an account with real code, so the comparison fails and the relayed call reverts for that user; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 or code-aware fallback for a signer with code: verify() only compares ecrecover's answer with the named user (lines 96-105), and nothing else in the contract reads a signature.
- Ruled out: The signature is checked and consumed in the same call that runs the act, so no other party holds it for a later on-chain check: this stays a migration notice, not a rechecked-signature issue.
- Ruled out: Nothing fails with nobody migrating: the ecrecover precompile is called with all gas forwarded, the relay is callable now (no pause or phase), and the study's replay record lists no transaction of this contract's family.
- Ruled out: This address is the collection contract itself, not an unused implementation: one token is minted to an external address and the dossier lists no copies of this code.
- Ruled out: mintNft reads msg.sender rather than the relayed user's address, so a relayed mint mints to the contract itself and fails its receiver check; the card's direct-path claim rests on the direct functions, which take no signature.
- Ruled out: The owner's key (0xbb3da31029cd22bcec9615322c43663741b510fd) guards only mintTo, setPrice, withdraw and the ownership functions, none of which runs through the signature check; the owner's withdraw pays out with a 2,300-gas transfer, a separate migration consequence, not this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
