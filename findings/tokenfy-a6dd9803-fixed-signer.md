---
id: tokenfy-a6dd9803-fixed-signer
format: 2
title: 'Tokenfy: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  name: Tokenfy
  code: verified
  code_url: https://etherscan.io/address/0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x269fb5d729ba03710c522b0b4644ca2414f72f79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 188
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  file: Tokenfy.sol
  line: 113
  has: return ecrecover(digest, v, r, s) == signerAddress;
  says: signerValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  file: Tokenfy.sol
  line: 73
  has: signerAddress = _signerAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  fn: signerAddress()(address)
  is: '0xb6614ef9e2797043273d22c898b63bc524e68389'
  says: A signer fixed at deployment is 0xb6614ef9e2797043273d22c898b63bc524e68389 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb6614ef9e2797043273d22c898b63bc524e68389'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  file: Tokenfy.sol
  line: 81
  has: 'require(claimLive, "Tokenfy: claim is not live");'
  says: 'claim requires claimLive before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  fn: 'claimLive()(bool)'
  is: false
  says: 'claimLive is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  file: Tokenfy.sol
  line: 119
  has: 'function setClaimLive(bool live) external onlyOwner {'
  says: 'Only the owner can turn claimLive back on with setClaimLive'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7'
  fn: 'owner()(address)'
  is: '0x269fb5d729ba03710c522b0b4644ca2414f72f79'
  says: 'The owner can turn the switch on'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x269fb5d729ba03710c522b0b4644ca2414f72f79'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x269fb5d729ba03710c522b0b4644ca2414f72f79'
  min: 1
  says: 'The owner has sent transactions, so its key can still call setClaimLive'
  for:
  - notes
- id: "who-sends"
  source: "0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7"
  file: "Tokenfy.sol"
  line: 91
  has: "_mint(msg.sender, amount);"
  says: "claim acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: cap-guard
  source: "0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7"
  file: "Tokenfy.sol"
  line: 86
  has: "require(total <= MAX_SUPPLY, \"Tokenfy: > max supply\");"
  says: "claim stops once the supply would pass MAX_SUPPLY"
  for:
  - notes
- id: cap-room
  call: "0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7"
  fn: totalSupply()(uint256)
  is: "991757762824924472892319364"
  says: "the supply is about 8.2 million tokens below the 1 billion MAX_SUPPLY at the block, so the cap leaves room for claims"
  for:
  - notes
- id: treasury-done
  call: "0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7"
  fn: treasuryMint()(bool)
  is: true
  says: "the unclaimed airdrop was already minted to the treasury, which needs claimLive off; setClaimLive does not read treasuryMint"
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs claimLive (false); owner's setClaimLive reopens; signerAddress set only in constructor (line 73); signer has no code; no 1271"
  claims: "f5a36f663633664440e1420c8a1df14577a86e3b9cc925692b06dba676762843"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Tokenfy.sol:113 checks the deploy-time signerAddress with no other write or 1271 path; claimLive off but owner (EOA, nonce 37) can reopen, cap has room"
  claims: "273ea700e3d0d626807c568baa84333865a1730f000df1dc76bcc134d6141f72"
related: []
---

## What happens

Tokenfy's claim is dormant: claimLive is off. The owner can turn it on with setClaimLive; then calls need the fixed signer's ECDSA signature, and fail if that signer takes real code. Claimants cannot make it vouch; an EIP-7702 delegation keeps working. The signer cannot be replaced.

## Evidence

- [claim](https://etherscan.io/address/0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7#code) requires claimLive, then checks an ECDSA signature against the stored signer.
- [setClaimLive](https://etherscan.io/address/0xa6dd98031551c23bb4a2fbe2c4d524e8f737c6f7#code) turns claimLive back on; only the owner can call it.
- claimLive is off at the block; the owner is [0x269f…2f79](https://etherscan.io/address/0x269fb5d729ba03710c522b0b4644ca2414f72f79), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

signerValid (Tokenfy.sol, line 104) recovers a signer on line 113 and tests it on line 113 against a signer fixed at deployment (signerAddress() returns 0xb6614ef9e2797043273d22c898b63bc524e68389). Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 73 of Tokenfy.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimLive is off at the block and claim (line 81) requires it. The owner, an account without code that has sent transactions, can turn it on with setClaimLive (line 119); the path is not closed for good. The supply cap (line 86) still leaves about 8.2 million tokens of room at the block, and transferToTreasury has already run (treasuryMint is true), which does not stop setClaimLive.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states claimLive off at the block and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-29: confirmed; the supply cap's room and the treasury mint read at the block (#6335).
