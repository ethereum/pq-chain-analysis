---
id: signedtextmetadatawriter-a66fe01a-entry-by-own-signature-only
format: 2
title: Writers whose accounts take real code cannot sign their text here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a writer with real code; the token''s owner sends and loses the record, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  name: SignedTextMetadataWriter
  code: verified
  code_url: https://etherscan.io/address/0xa66fe01a6b76fd00cc390c0953495a0f011310b7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell writers to finish signing text here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: only-owner
  source: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  file: contracts/SignedTextMetadataWriter.sol
  lines:
  - 48
  - 51
  has: require(mintableErc1155.ownerOf(tokenId) == owner, 'do not have permission to write docs');
  says: only the token owner may call writeDocuments
  for:
  - evidence-2
  - justification
  - what
- id: write-docs
  source: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  file: contracts/SignedTextMetadataWriter.sol
  line: 63
  has: function writeDocuments(uint256 tokenId, string[] memory keys, SignedText[] memory signedTexts) public payable
    nonReentrant() onlyTokenOwner(tokenId, msg.sender) {
  says: writeDocuments is the writer path and requires the token owner as caller
  for:
  - evidence-2
  - what
- id: verify
  source: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  file: contracts/SignedTextMetadataWriter.sol
  lines:
  - 57
  - 60
  has: return isSigned(signedText.writer, signedHash, v, r, s);
  says: verifySignedDocument checks the signed text against signedText.writer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require-verify
  source: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  file: contracts/SignedTextMetadataWriter.sol
  line: 71
  has: require(verifySignedDocument(signedText) == true, 'invalid signature');
  says: writeDocuments requires each signed text to verify
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  file: contracts/mixin/MixinSignature.sol
  line: 26
  has: return ecrecover(messageHash, v, r, s) == _address;
  says: isSigned compares ecrecover with the writer address
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: is-signed
  source: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  file: contracts/mixin/MixinSignature.sol
  lines:
  - 19
  - 21
  has: return _isSigned(_address, messageHash, v, r, s) || _isSignedPrefixed(_address, messageHash, v, r, s);
  says: isSigned tries the bare and prefixed hashes with ecrecover
  for:
  - evidence-3
  - what
- id: fee
  source: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  file: contracts/SignedTextMetadataWriter.sol
  line: 75
  has: 'signedText.writer.call{value: signedText.fee }("");'
  says: writeDocuments pays the fee to the writer address
  for:
  - evidence-2
- id: no-1271
  selector: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: code
  code: '0xa66fe01a6b76fd00cc390c0953495a0f011310b7'
  is: contract
  bytes: 7049
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 446 recoveries on this code, the last at block 14,181,080
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a66fe01a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SignedTextMetadataWriter 0xa66fe01a: writeDocuments (contracts/SignedTextMetadataWriter.sol 63-80)
    is onlyTokenOwner(tokenId, msg.sender) (48-51) and requires verifySignedDocument for each SignedText (57-61,
    71), which calls isSigned(signedText.writer, ...) (MixinSignature.sol 19-21, 26: ecrecover(messageHash, v, r,
    s) == writer). Passing pays the fee to the writer (75) and writes the text via metadataRegistry (78). PQ-21
    entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a writer whose account takes real code
    cannot sign its text; the token owner sends writeDocuments and the writer''s account is never called before
    the check, so the writer cannot vouch; unfixed: no-vouch (lead ruling #4197). No ERC-1271 path; contract holds
    0 ETH. Refuter r-a66fe01a agreed; draft and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: writeDocuments is onlyTokenOwner, verifySignedDocument compares ecrecover with the writer address, the fee goes to the writer, there is no ERC-1271 path, and the token owner sends the call."
  claims: "e7bc1667b7ccae12d278dc05d0590b6ea46d07267f15d0f1419eb8ca1e471135"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the token's owner sends the call and loses the record when the writer's signature fails, so it calls the writer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The token's owner sends the call and loses the record if the writer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "d51d9f65fe187b202a1991091bf7955ccc35b99aa009b081f6b8950024525ff4"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only-owner and fee show the token's owner sends writeDocuments, is paid the fee, and loses the record when the writer's signature fails: covered"
  claims: "d51d9f65fe187b202a1991091bf7955ccc35b99aa009b081f6b8950024525ff4"
related: []
---

## What happens

writeDocuments records a signed text on a token when the token's owner sends it; ecrecover must return the text's writer. The token's owner sends the call and loses the record if that signature fails, so it can call the writer's wallet first, which vouches.

## Evidence

- [writer](https://etherscan.io/address/0xa66fe01a6b76fd00cc390c0953495a0f011310b7#code) recovers the writer with ecrecover and requires it to equal signedText.writer; no ERC-1271 path.
- [writeDocuments](https://etherscan.io/address/0xa66fe01a6b76fd00cc390c0953495a0f011310b7#code) requires the token owner as caller and pays the writer's fee, so the writer is not the caller.
- [MixinSignature.sol](https://etherscan.io/address/0xa66fe01a6b76fd00cc390c0953495a0f011310b7#code) compares ecrecover(messageHash, v, r, s) with the writer address, so a signer with real code fails.

## Reviewer notes

### Mechanism

writeDocuments (contracts/SignedTextMetadataWriter.sol 63-80) is onlyTokenOwner(tokenId, msg.sender) (48-51: mintableErc1155.ownerOf(tokenId) == msg.sender). For each SignedText it calls verifySignedDocument (57-61), which hashes writer, text, txHash, fee and createdAt (54), splits the 65-byte signature (MixinSignature.sol 5-17) and calls isSigned(signedText.writer, ...) (60). isSigned (MixinSignature.sol 19-21) tries ecrecover over the bare hash and the prefixed hash (26), and requires the result to equal the writer address; an empty recovery (address(0)) does not equal a writer address, so the require at 71 reverts. Neither ERC-1271 selector is in the runtime code. The loop then pays signedText.fee to signedText.writer (75) and writes the text through metadataRegistry (78). The token's owner sends the call and loses the record when the writer's signature fails, so it can call the writer's wallet first, whose code vouches. The contract holds 0 ETH at the block. The census records 446 recoveries on this code, the last at block 14,181,080.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for writers with real code: the runtime code has neither isValidSignature selector and isSigned recovers with ecrecover only.
- Ruled out: a direct call for the writer: writeDocuments is the only function that writes text and every text needs verifySignedDocument (71).
- Ruled out: the writer is the caller: writeDocuments is onlyTokenOwner(tokenId, msg.sender) (48-51, 63), so the token owner sends and the writer is not the caller.
- Ruled out: the writer is called first: writeDocuments checks ownerOf (49) and the signature (71) before calling the writer at 75.
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (MixinSignature.sol 26).
- Ruled out: a closed path: the contract is not a proxy and has no pause; the census records 446 recoveries, the last at block 14,181,080.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
