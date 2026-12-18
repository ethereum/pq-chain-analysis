---
id: altnft-3816100e-rotate-signer-before-migrating
format: 2
title: Signed mints stop if this NFT's owner moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves to real code, and the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  name: AltNFT
  code: verified
  code_url: https://etherscan.io/address/0x3816100e571cd145d82cfe3ff0e6f7af392e38b5#code
  copies: 1
  admin: '0x44988fd0c8d026afe4b1594e55dfa141a804bcc0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with setOwner before moving the owner's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC1155.sol'
  line: 54
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: the mint request's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  file: '@thirdweb-dev/contracts/extension/SignatureMintERC1155.sol'
  lines:
  - 29
  - 30
  has: success = !minted[_req.uid] && _canSignMintRequest(signer);
  says: a request is accepted only when its recovered signer may sign mint requests
  for:
  - evidence-1
  - what
- id: signer
  source: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  file: contracts/AltNFT.sol
  line: 153
  has: return _signer == owner();
  says: only the owner may sign mint requests
  for:
  - evidence-1
  - justification
  - what
- id: setowner
  source: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  file: '@thirdweb-dev/contracts/extension/Ownable.sol'
  lines:
  - 38
  - 43
  has: function setOwner(address _newOwner) external override {
  says: setOwner installs a new owner when _canSetOwner allows it
  for:
  - action
  - evidence-2
  - justification
- id: canset
  source: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  file: '@thirdweb-dev/contracts/base/ERC1155LazyMint.sol'
  lines:
  - 286
  - 288
  has: return msg.sender == owner();
  says: only the current owner can set a new owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  fn: owner()(address)
  is: '0x44988fd0c8d026afe4b1594e55dfa141a804bcc0'
  says: the owner, who signs mint requests, at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x44988fd0c8d026afe4b1594e55dfa141a804bcc0'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x44988fd0c8d026afe4b1594e55dfa141a804bcc0'
  is: 6
  says: the owner account has sent 6 transactions, a live key
  for:
  - notes
- id: next
  call: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  fn: nextTokenIdToMint()(uint256)
  is: '0'
  says: no token id has been set up for minting
  for:
  - what
- id: maxcount
  call: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  fn: maxClaimableCount(uint256)(uint256)
  args:
  - '0'
  is: '0'
  says: token 0 has no claim cap set, so a new-id signed mint would fail verifyClaim
  for:
  - notes
- id: invalid
  call: '0x3816100e571cd145d82cfe3ff0e6f7af392e38b5'
  data: '0x98a6e993000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000044988fd0c8d026afe4b1594e55dfa141a804bcc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044988fd0c8d026afe4b1594e55dfa141a804bcc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid id
  says: a signed mint request for token 0 reverts with invalid id before the signature is checked
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3816100e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: AltNFT signed mints accept only the owner''s ECDSA signature; owner can setOwner.
    Dormant (no token set up). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4ca42ec7a580bb9d565e729189822dfc5a9935df51a942a275a779eee78b1378"
related: []
---

## What happens

This NFT contract mints tokens on requests signed with ECDSA, and accepts only its owner as signer. If the owner's account moves to real code, signed mints stop; an EIP-7702 delegation keeps working. No token is set up for minting yet: a signed request for token 0 reverts.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x3816100e571cd145d82cfe3ff0e6f7af392e38b5#code) recovers the request's signer with ECDSA and accepts it only if it is the owner.
- The [owner](https://etherscan.io/address/0x44988fd0c8d026afe4b1594e55dfa141a804bcc0), an account without code, can name a new owner with setOwner.

## Reviewer notes

### Mechanism

mintWithSignature (AltNFT lines 69-118) requires quantity > 0 and a tokenId below nextTokenIdToMint (or type(uint256).max for the next id), then _processRequest calls verify: _recoverAddress recovers the EIP-712 request hash with the ECDSA library (no ERC-1271 branch), and success needs the uid unused and _canSignMintRequest(signer), which AltNFT overrides to signer == owner(). It then checks the validity window, a nonzero recipient, collects the price and, through verifyClaim, caps the receiver's balance at maxClaimableCount. No pause flag or role guards the path. setOwner (Ownable lines 38-43) is gated by _canSetOwner, msg.sender == owner(). At the block nextTokenIdToMint is 0 and maxClaimableCount(0) is 0, so a request for id 0 reverts 'invalid id' and a new-id request would fail the cap; anyone can call lazyMint (_canLazyMint returns true) to set up ids with a cap of 1, which reopens the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for the owner: verify only compares the ECDSA-recovered address with owner() (SignatureMintERC1155 lines 29-30, AltNFT line 153).
- Ruled out: a closed path: the contract is dormant (no ids set up) but not closed for good; lazyMint is open to anyone and the owner is a live account with no code (nonce 6).
- Ruled out: a direct path for the same act: claim mints lazy-minted ids for free without a signature, but nothing lets the owner have a buyer mint on the owner's signed price, URI and royalty terms without signing, so this stays a stored-key notice.
- Ruled out: value: the address holds 0 ETH and no priced tokens; whose money is at stake is not established, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
