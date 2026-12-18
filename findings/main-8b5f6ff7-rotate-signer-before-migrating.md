---
id: main-8b5f6ff7-rotate-signer-before-migrating
format: 2
title: Whitelist mints stop if the verifier key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no verifier is set; one whose account takes real code stops whitelist mints until the owner
  replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  name: main
  code: verified
  code_url: https://etherscan.io/address/0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa#code
  copies: 2
  family: 4e1a987ca0f6d4bb4cc4096cd78a00f2
  upgradeable: 'no'
  admin: '0x35e2201fd264dd0e099c0543cdc7fbde9f9eb9c5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set as verifier only a key that stays without real code, or replace it with setVerify before its account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  file: main.sol
  line: 72
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - justification
  - what
- id: compare
  source: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  file: main.sol
  line: 127
  has: if(getSignatory(sign_hash,v,r,s) == verifyAddress){
  says: the recovered address must equal the stored verifyAddress
  for:
  - evidence-1
  - justification
  - what
- id: mintwhite
  source: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  file: main.sol
  line: 203
  has: require(verify(tokenAddr, payer, v, _r, _s),"invalid white");
  says: mintWhite requires the verifier's signature
  for:
  - evidence-1
  - what
- id: white-only
  source: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  file: main.sol
  line: 184
  has: require(!isWhiteList[tokenAddr],"whiteList required");
  says: the unsigned mint refuses whitelisted tokens
  for:
  - what
- id: setverify
  source: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  file: main.sol
  lines:
  - 107
  - 109
  has: function setVerify(address _verify) public onlyOwner{
  says: the owner replaces the verifier key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  fn: owner()(address)
  is: '0x35e2201fd264dd0e099c0543cdc7fbde9f9eb9c5'
  says: the owner who can call setVerify
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x35e2201fd264dd0e099c0543cdc7fbde9f9eb9c5'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x35e2201fd264dd0e099c0543cdc7fbde9f9eb9c5'
  is: 12
  says: the owner has sent 12 transactions, so its key is live
  for:
  - notes
- id: verify-zero
  call: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  fn: verifyAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no verifier key is set at the block
  for:
  - justification
  - what
- id: nonzero
  source: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  file: main.sol
  line: 74
  has: require(signatory != address(0), "INVALID_SIG");
  says: a recovery of address zero is refused, so a zero verifier matches no signature
  for:
  - what
- id: self-nonce
  nonce: '0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa'
  is: 1
  says: the contract's nonce is still 1, so it has created no token contract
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
- who: r-8b5f6ff7, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: mintWhite accepts a whitelisted mint with an ECDSA signature from the stored
    verifier key (no ERC-1271), which the owner sets with setVerify; the owner at the block is 0x35e2201fd264dd0e099c0543cdc7fbde9f9eb9c5,
    an account without code with 12 transactions. Dormant: no verifier set and no token created. Refuter agreed
    on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhite (main.sol:203) needs ecrecover to equal verifyAddress (127), owner-only setVerify (107); node: verifyAddress 0, nonce 1, so dormant as stated"
  claims: "896e8a0e56a2f1aa467733862c84203e242e53d6a73e5b3e85caf8a470f3864f"
related: []
---

## What happens

This token launcher lets buyers of whitelisted tokens mint only with an ECDSA signature from one verifier key, which the owner sets. A verifier whose account takes real code stops counting; an EIP-7702 delegation keeps working. It is dormant: no verifier is set and it has created no token.

## Evidence

- [mintWhite](https://etherscan.io/address/0x8b5f6ff7a051ed14f5e2b3e46c5c87ab55f78efa#code) needs a signature that recovers to verifyAddress, which the owner sets with setVerify.

## Reviewer notes

### Mechanism

mintWhite (main.sol, lines 196-213) requires verify(tokenAddr, payer, v, r, s) and msg.sender == payer. verify (lines 118-133) hashes the token and payer, and getSignatory (lines 64-76) recovers the signer with ecrecover and refuses address zero; verify returns true only when the recovered address equals verifyAddress. mint (lines 177-193) refuses whitelisted tokens (line 184), so for them the signed path is the way to mint. setVerify (lines 107-109) is onlyOwner; the owner at the block is an account without code with 12 transactions. At the block verifyAddress is zero, so no signature matches, swapRouter is zero, and the contract's own nonce is 1, so it has created no token.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with real code: verify compares the ecrecover result only (lines 118-133).
- Ruled out: a path closed for good: the owner is an account without code that has sent transactions and can set a verifier with setVerify.
- Ruled out: a gas amount fixed in code: ecrecover is called as a Solidity builtin with all gas forwarded (line 72).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
