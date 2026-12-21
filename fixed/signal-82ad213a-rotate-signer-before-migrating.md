---
id: signal-82ad213a-rotate-signer-before-migrating
format: 2
title: Signal NFT stops linking ordinals if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  name: Signal
  code: verified
  code_url: https://etherscan.io/address/0x82ad213aa462117802faa8067488ca28ffe047ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a48fdd530376960fa5ed15ea5458d9a93d218f6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer key with setSignatureVerifier before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  file: contracts/Signal.sol
  line: 48
  has: if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizableHash();
  says: the recovered signer must equal the stored signatureVerifier, with no other way to sign
  for:
  - evidence-1
  - justification
  - what
- id: link
  source: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  file: contracts/Signal.sol
  lines:
  - 100
  - 104
  has: hasValidSignature(_signature, abi.encodePacked(msg.sender, _ordinal.inscriptionId, _tokenId))
  says: a token's owner links its ordinal and traits only with a signature of the stored signer
  for:
  - what
  - whose
- id: verifier
  storage: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  slot: 16
  is: '0x0000000000000000000000004f7ae159ff99a18198c7249126d7f202c0650f6b'
  says: the stored signer key is 0x4f7ae159ff99a18198c7249126d7f202c0650f6b
  for:
  - evidence-1
  - what
- id: signereoa
  code: '0x4f7ae159ff99a18198c7249126d7f202c0650f6b'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: setter
  source: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  file: contracts/Signal.sol
  lines:
  - 203
  - 208
  has: signatureVerifier = _signatureVerifier;
  says: setSignatureVerifier, onlyOwner, replaces the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  fn: owner()(address)
  is: '0x3a48fdd530376960fa5ed15ea5458d9a93d218f6'
  says: the owner that can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x3a48fdd530376960fa5ed15ea5458d9a93d218f6'
  min: 118
  says: the owner account has sent transactions; it is not a dead address
  for:
  - justification
- id: ownerpath
  source: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  file: contracts/Signal.sol
  lines:
  - 181
  - 187
  has: function ownerSetTokenIdToOrdinalAndTraits(
  says: the owner can set a token's ordinal and traits without a signature
  for:
  - what
- id: supply
  call: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  fn: totalSupply()(uint256)
  is: 1000
  says: 1,000 tokens exist
  for:
  - what
- id: max
  call: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  fn: MAX_SUPPLY()(uint256)
  is: 1000
  says: the cap is 1,000, so minting is over
  for:
  - what
- id: unlinked
  call: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  fn: tokenIdToOrdinal(uint256)(string,uint256)
  args:
  - 9
  is:
  - ''
  - 0
  says: token 9 has no ordinal linked yet
  for:
  - what
- id: paused
  call: '0x82ad213aa462117802faa8067488ca28ffe047ee'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82ad213a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice: one stored signer key gates token-to-ordinal linking, replaceable by
    a live owner with setSignatureVerifier; refuter agreed.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored signer key replaceable by a live owner, a migration notice at INFORMATIONAL as the rules say."
  claims: "8b54677768b17f9d6ee593a027df1a83d0c3a04ac67a254457b9b8dba0bfb338"
related: []
---

## What happens

Holders link a Signal token to a Bitcoin ordinal only with a signature from one stored signer key. All 1,000 tokens are minted; some, like token 9, are not linked yet, and it is not paused. If the signer's account takes real code, only the owner can link; an EIP-7702 delegation keeps working.

## Evidence

- [hasValidSignature](https://etherscan.io/address/0x82ad213aa462117802faa8067488ca28ffe047ee#code) recovers the signer with ECDSA and reverts unless it equals the stored signatureVerifier.
- [setSignatureVerifier](https://etherscan.io/address/0x82ad213aa462117802faa8067488ca28ffe047ee#code) lets the owner replace the signer key at any time.

## Reviewer notes

### Mechanism

setTokenIdToOrdinalAndTraits (Signal.sol lines 100-108) runs the hasValidSignature modifier (lines 46-53): it hashes the packed message as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA and reverts with UnrecognizableHash unless it equals signatureVerifier (storage slot 16, 0x4f7ae159ff99a18198c7249126d7f202c0650f6b at the block, an account with no code and nonce 0). It then checks the caller owns the token and writes the ordinal and traits once per token. mint (lines 79-98) uses the same check but is closed: totalSupply equals MAX_SUPPLY of 1,000, and ownerMintToAddress is capped the same way. setSignatureVerifier (lines 203-208) is onlyOwner; the owner is 0x3a48fdd530376960fa5ed15ea5458d9a93d218f6, an account with no code and nonce 118. The owner can also set a token's ordinal and traits directly with ownerSetTokenIdToOrdinalAndTraits (lines 181-187), with no signature. The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: hasValidSignature calls only ECDSA.recover (line 48).
- Ruled out: a fixed gas amount for the precompile: OpenZeppelin ECDSA uses Solidity's ecrecover, which forwards the gas it needs; the scanner found no constant gas amount.
- Ruled out: the signed path being closed for good: the contract is not paused, and token 9 still has no ordinal, so a holder can still use it; minting is closed (supply 1,000 of 1,000).
- Ruled out: the recent calls in the 90 days to the block: the three latest traced ones made no recovery here; the last known recoveries (up to block 22,022,498) returned the stored signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
