---
id: tokenmetadataregistry-9071044e-entry-by-own-signature-only
format: 2
title: Document writers can no longer sign entries once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the writer moves to real code; the token owner sends and loses the write, so it calls the wallet first.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  name: TokenMetadataRegistry
  code: verified
  code_url: https://etherscan.io/address/0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28558ba4343feb2709ed7a9531b72402a7794d8d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell writers to have token owners submit their signed documents before the writer's account takes real code.
evidence_level: source
checks:
- id: gate
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/TokenMetadataRegistry.sol
  line: 55
  has: require(mintableErc1155.ownerOf(tokenId) == owner, 'do not have permission to write docs');
  says: the gate requires the address it is given to own the token
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: caller
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/TokenMetadataRegistry.sol
  line: 59
  has: onlyTokenOwner(tokenId, msg.sender)
  says: the signed write passes its caller to that gate, so the token's owner sends it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/TokenMetadataRegistry.sol
  line: 64
  has: require(verifySignedDocument(signedText) == true, 'invalid signature');
  says: each entry needs a valid signature of its writer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/TokenMetadataRegistry.sol
  line: 65
  has: Document(signedText.writer, signedText.text, block.timestamp)
  says: the document is stored under the signing writer
  for:
  - justification
  - what
- id: match
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/TokenMetadataRegistry.sol
  line: 51
  has: return isSigned(signedText.writer, signedHash, v, r, s);
  says: the signature is checked against the writer named in the entry
  for:
  - action
  - justification
  - what
- id: recover
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/mixin/MixinSignature.sol
  line: 24
  has: return ecrecover(messageHash, v, r, s) == _address;
  says: the recovered address must equal the writer; no other way to check is there
  for:
  - action
  - justification
  - what
- id: direct
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/TokenMetadataRegistry.sol
  line: 75
  has: Document(msg.sender, text, block.timestamp)
  says: the unsigned write stores its caller as the writer
  for:
  - evidence-3
  - what
- id: direct-gate
  source: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  file: contracts/TokenMetadataRegistry.sol
  line: 70
  has: function writeDocuments(uint256 tokenId, string[] memory keys, string[] memory texts) public onlyTokenOwner(tokenId,
    msg.sender)
  says: the unsigned write has the same token-owner gate
  for:
  - evidence-3
- id: tx
  tx: '0xf2083c3df56356c1756a3c84ee2dd74cfadb67035526705c505ccf11bf8f7972'
  to: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  ok: true
  says: a signed write to this contract succeeded
  for:
  - evidence-2
- id: token-owner
  call: '0xe18a32192ed95b0fe9d70d19e5025f103475d7ba'
  fn: ownerOf(uint256)(address)
  args:
  - '57896044618658097711785492504343953927655839433583097410118915826251869454390'
  is: '0xcc5ddc8ccd5b1e90bc42f998ec864ead0090a12b'
  says: the token of that write belongs to the account that sent it
  for:
  - evidence-2
- id: stored
  call: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  fn: tokenIdToDocumentMap(uint256,string)(address,string,uint256)
  args:
  - '57896044618658097711785492504343953927655839433583097410118915826251869454390'
  - metadataCID
  is:
  - '0x9428ca8b5fe52c33bd0bd7222d719d788b6467f4'
  - bafkreidkslosrsj7ksblfpjd6zrqgia7cb7tytnwezvfrg4zyqwfl5d5om
  - 1624758417
  says: the stored document names a different account as its writer, and was stored in June 2021
  for:
  - evidence-2
- id: sigok
  call: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  data: '0x8a9ddc4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000009428ca8b5fe52c33bd0bd7222d719d788b6467f400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000060d6362200000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000003b6261666b726569646b736c6f7372736a376b73626c66706a64367a7271676961376362377479746e77657a76667267347a797177666c3564356f6d000000000000000000000000000000000000000000000000000000000000000000000000414fb344c3bdb0b1e29ffe47df68c49d0ae32b9b43255cef02b8ff08a25d03bb5c6efc9b013b434e3c269c4b113194fa96b7ded4b1c83ae91a934331bcbeb845831c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the writer's signature from that transaction still verifies at the block
  for:
  - evidence-2
- id: linked
  call: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  fn: mintableErc1155()(address)
  is: '0xe18a32192ed95b0fe9d70d19e5025f103475d7ba'
  says: the token whose owners may write here
  for:
  - notes
- id: writer-refused
  call: '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  fn: writeDocuments(uint256,string[],string[])
  args:
  - '57896044618658097711785492504343953927655839433583097410118915826251869454390'
  - - metadataCID
  - - x
  from: '0x9428ca8b5fe52c33bd0bd7222d719d788b6467f4'
  reverts_with: do not have permission to write docs
  says: that writer cannot write for the token by a direct call
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9071044e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token metadata registry; PQ-21, INFORMATIONAL. A writer who does not own the token is recorded only
    with its own ECDSA signature in a call the token''s owner sends; the direct call serves only an owner. unfixed:
    no-vouch under the ruling of 2026-12-21 on #209: the signer is the one who loses, and someone else sends the
    checking call. The refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: writeAndVerifyDocuments needs the token's owner as sender (55, 59) and ecrecover equal to the named writer (51, 64); writeDocuments records only a caller who owns the token (70, 75)."
  claims: "6d2f83e90effbff4603e62a3ef2ef9cd30e61a0705783cc1219b469d49b6636d"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the token's owner sends writeAndVerifyDocuments and loses the write if the writer's signature fails, so it can call the writer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the token's owner sends writeAndVerifyDocuments and loses the write if the signature fails, so it can call the writer's wallet first; checks ok on node"
  claims: "54e425776db2c7794cd2e915c6ab4bea1718114efbfc79bff2f51d22a1225230"
related: []
---

## What happens

Token owners store documents here under the name of the writer who signed them. The token's owner sends the write and loses it if the writer's signature fails, so it can call the writer's wallet first. A writer whose account takes real code can then still be recorded.

## Evidence

- [writeAndVerifyDocuments](https://etherscan.io/address/0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa#code) accepts a call from the token's owner and requires the named writer's signature.
- [A real write](https://etherscan.io/tx/0xf2083c3df56356c1756a3c84ee2dd74cfadb67035526705c505ccf11bf8f7972) in June 2021: the token's owner stored a text signed by another account.
- [writeDocuments](https://etherscan.io/address/0x9071044edcafb1693b5e8b9734b7943f3ae9f6aa#code) needs no signature, but it records the caller, who must own the token, as the writer.

## Reviewer notes

### Mechanism

writeAndVerifyDocuments(tokenId, keys, signedTexts) runs behind onlyTokenOwner(tokenId, msg.sender): the linked ERC-1155 token's ownerOf(tokenId) must be the caller. For each entry it calls verifySignedDocument, which hashes writer, text and salt, splits the 65-byte signature and calls isSigned. isSigned accepts when ecrecover, over the plain hash or the prefixed hash, returns the writer named in the entry. The document is then stored with that writer. Once the writer's account has real code, ecrecover returns no address, neither comparison matches the writer, and the call reverts with 'invalid signature'. The token's owner sends the write and loses it if the signature fails (the write reverts and the document is not stored (checks caller, verify, store)); under the owner's sender ruling it can call the writer's wallet first, whose code vouches: covered by the amended EIP-8151. writeDocuments takes no signature but stores msg.sender as the writer behind the same gate: it serves a writer that owns the token, not another one. The writer loses the ability to be recorded; the token's owner can still store the same text under its own name.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for writers with real code: isSigned only compares two ecrecover results with the writer. A writer with an EIP-7702 delegation still recovers.
- Ruled out: a direct call for the writer: writeDocuments records the caller but requires it to own the token. At the block, the 2021 entry's writer is refused by that gate.
- Covered by the amended text: the token's owner sends writeAndVerifyDocuments and loses the write if the writer's signature fails (checks caller, verify, store), so it can call the writer's wallet first.
- Ruled out: a closed path: neither write function has a pause, window or cap. The linked token has code and ownerOf answers for the 2021 token at the block. The contract's owner has no function over documents.
- Ruled out: funds at stake: the contract's source has no function that takes or pays out ETH or tokens; its ETH balance is 0 at the block.
- Ruled out: a signature checked again later: each write checks the signature once, in the call that stores the document; stored documents are not checked again.
- Ruled out: a separate gas-limit issue: the 2021 transaction used its whole gas limit (77,282), so it has no room for a dearer recovery. No replay of it is on record, so it is not claimed here.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the token's owner sends and loses the write; covered by the amended text, moves to fixed/.
