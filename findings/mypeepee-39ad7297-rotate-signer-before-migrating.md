---
id: mypeepee-39ad7297-rotate-signer-before-migrating
format: 2
title: My Pee Pee whitelist signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints stop if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  name: MyPeePee
  code: verified
  code_url: https://etherscan.io/address/0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd#code
  copies: 1
  admin: '0x83329ac33d413f80ee5989cb3829809e57715be4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setSignerAddress before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  file: src/MyPeePee.sol
  lines:
  - 136
  - 145
  has: signerAddress == keccak256(abi.encodePacked(
  says: verifySignature recovers the signature with ECDSA and compares it with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: wlmint
  source: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  file: src/MyPeePee.sol
  line: 103
  has: if (!verifySignature(signature_, "Whitelist")) revert WrongSignature();
  says: whitelistMint reverts unless the signature matches the signer
  for:
  - what
- id: rotate
  source: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  file: src/MyPeePee.sol
  lines:
  - 256
  - 259
  has: function setSignerAddress(address signerAddress_) public onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  fn: owner()(address)
  is: '0x83329ac33d413f80ee5989cb3829809e57715be4'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x83329ac33d413f80ee5989cb3829809e57715be4'
  is: 15
  says: the owner account has sent transactions
  for:
  - action
  - what
- id: ownercode
  code: '0x83329ac33d413f80ee5989cb3829809e57715be4'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: signer
  call: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  fn: signerAddress()(address)
  is: '0x62eca1dc239593171fb63a759c4751c25863185a'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0x62eca1dc239593171fb63a759c4751c25863185a'
  is: empty
  says: the signer account has no code yet
  for:
  - what
- id: state
  call: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  fn: saleState()(uint8)
  is: '1'
  says: the sale state is Whitelist
  for:
  - what
- id: minted
  call: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  fn: totalSupply()(uint256)
  is: '425'
  says: 425 tokens minted
  for:
  - what
- id: wlsupply
  call: '0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd'
  fn: whitelistSupply()(uint256)
  is: '6800'
  says: the whitelist cap is 6,800, above what is minted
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
- who: r-39ad7297, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyPeePee: the open whitelist mint accepts only a signature that ECDSA recovers to the stored
    signerAddress, with no ERC-1271 path; the owner, a live account without code, can replace it with setSignerAddress.
    A migration notice: LOW re-rated INFORMATIONAL, impact liveness. The whitelist sale is open at the block (425
    of 6,800). The signer has never sent a transaction, so it is presumed live. The refuter agreed, with no objections.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: whitelistMint (MyPeePee.sol:103) needs verifySignature (136-145) to match stored signerAddress; no ERC-1271 path; setSignerAddress (256) onlyOwner; Whitelist live at block, 425 of 6800 minted."
  claims: "daaecbbe82725daaaef797107fa71488a1f01ef19684b7c4c83985eb43407bcc"
related: []
---

## What happens

This NFT collection lets a buyer mint in the whitelist sale only with a signature from one stored signer key, and its whitelist sale is open. If that signer's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd#code) recovers the signature with ECDSA and compares it with the stored signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x39ad7297610c65bc209a8e6a7c0e72fa46ab45bd#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

whitelistMint (MyPeePee.sol, lines 99-115) runs only in the Whitelist sale state and only for calls where msg.sender is tx.origin, and reverts unless verifySignature (lines 136-145) returns true: it recovers the signature over the sender and the word Whitelist with OpenZeppelin ECDSA and compares the result with the stored signerAddress. setSignerAddress (lines 256-259, onlyOwner) replaces that key. At the block the sale state is Whitelist (1), 425 tokens are minted of a whitelist supply of 6,800, the signer is an account with no code and nonce 0, and the owner is an account with no code and nonce 15.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature compares only the ECDSA recovery (lines 136-145).
- Ruled out: a closed path: saleState() is 1 (Whitelist) and totalSupply() 425 is below whitelistSupply() 6800 at the block.
- Ruled out: an unset or already migrated key: signerAddress() is a nonzero account with no code.
- Ruled out: a dead owner: owner() is an account with no code that has sent 15 transactions.
- Ruled out: a fixed gas amount: the recovery uses OpenZeppelin ECDSA.recover through Solidity's ecrecover, which forwards all gas.
- Ruled out: a direct path: publicMint needs no signature but runs only if the owner sets the Public state; it is not open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
