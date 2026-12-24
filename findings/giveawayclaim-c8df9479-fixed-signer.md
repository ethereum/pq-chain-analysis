---
id: giveawayclaim-c8df9479-fixed-signer
format: 2
title: Sevens giveaway claims stop if the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8df9479d31994eba04c38c947478f0d674ad700'
  name: GiveawayClaim
  code: verified
  code_url: https://etherscan.io/address/0xc8df9479d31994eba04c38c947478f0d674ad700#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d3febb416dffbac458788f05262beaf6678583d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new claim contract with another signer before the fixed signer's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xc8df9479d31994eba04c38c947478f0d674ad700'
  file: GiveawayClaim.sol
  line: 1737
  has: .recover(v, r, s) != SIGNER) revert InvalidSignature();
  says: the recovered address must equal the constant SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  source: '0xc8df9479d31994eba04c38c947478f0d674ad700'
  file: GiveawayClaim.sol
  line: 1701
  has: address constant SIGNER = 0xd0F071258DA42A8736Ca728E0ad129Ff09dfB6ab;
  says: the signer is a compile-time constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xc8df9479d31994eba04c38c947478f0d674ad700'
  file: GiveawayClaim.sol
  lines:
  - 1718
  - 1722
  has: _verifySignature(msg.sender, maxAmount, v, r, s);
  says: claim checks the signature before handing out tokens
  for:
  - what
- id: mint
  source: '0xc8df9479d31994eba04c38c947478f0d674ad700'
  file: GiveawayClaim.sol
  line: 1745
  has: EVE.transferFrom(TOKEN_HOLDER, to, id);
  says: the NFTs come from the holder account, not from this contract
  for:
  - what
  - whose
- id: signer-code
  code: '0xd0f071258da42a8736ca728e0ad129ff09dfb6ab'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: holder-owns
  call: '0xc3cd69649394bf1a18a7a0c7f90e4d0e4f1a9758'
  fn: ownerOf(uint256)(address)
  args:
  - 10536
  is: '0xe612fe75fF429f66dd8C59B1890aC00A84CA8003'
  says: the next token to hand out belongs to the holder account
  for:
  - what
  - whose
- id: approval
  call: '0xc3cd69649394bf1a18a7a0c7f90e4d0e4f1a9758'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xe612fe75fF429f66dd8C59B1890aC00A84CA8003'
  - '0xc8df9479d31994eba04c38c947478f0d674ad700'
  is: false
  says: the holder has not approved this contract to move its NFTs
  for:
  - what
- id: holder-code
  code: '0xe612fe75ff429f66dd8c59b1890ac00a84ca8003'
  is: empty
  says: the holder is a plain account that can approve again
  for:
  - what
- id: who-sends
  source: '0xc8df9479d31994eba04c38c947478f0d674ad700'
  file: 'GiveawayClaim.sol'
  line: 1720
  has: '_verifySignature(msg.sender, maxAmount, v, r, s);'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-c8df9479, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GiveawayClaim (verified): claim accepts only signatures from SIGNER, a constant with no setter,
    recovered with all gas. Claims are dormant (the holder account has not approved this contract), and the live
    holder can approve again. Re-rated from MEDIUM to INFORMATIONAL PQ-17; the NFTs sit with the holder (whose operator),
    the contract holds nothing. The refuter agreed and found the action backed (a new claim contract needs only
    the holder''s approval).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SIGNER is a constant (GiveawayClaim.sol:1701) required by _verifySignature (1737) on claim; the owner only toggles pause and sets _nextId; node checks all pass"
  claims: "cb649e8ae8747ed6a4ccba3b575657b9920ac95f74bd77f4bf04fe02f654dbde"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "0e05b81a27b9ca9223621a4afce0dfc38620e54691c79380d6a393bd04bedd3a"
related: []
---

## What happens

It hands out Eve NFTs from the team's holder account on a claim signed by one key. That key is fixed in the code; if its account takes real code, every claim fails. Claims are dormant: the holder has not approved this contract, though it could again. Claimants can't make the key vouch.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xc8df9479d31994eba04c38c947478f0d674ad700#code) requires the recovered address to equal the constant SIGNER.

## Reviewer notes

### Mechanism

claim(amount, maxAmount, v, r, s) (line 1718) caps amountClaimed per caller, then _verifySignature (line 1737) recovers keccak(user, maxAmount) as an eth-signed message with OpenZeppelin ECDSA (Solidity ecrecover, all gas) and requires the constant SIGNER 0xd0F0...b6ab (line 1701). _mint (lines 1740-1748) calls EVE.transferFrom(TOKEN_HOLDER, to, id) from _nextId. The owner can only toggle the pause and set _nextId; no function changes SIGNER and the contract is not upgradeable. At the block: not paused, _nextId 10536 is owned by TOKEN_HOLDER, but isApprovedForAll(TOKEN_HOLDER, this) is false and token 10536 has no approval, so claims revert until the holder (an EOA, nonce 66) approves again. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for SIGNER: none, the recovered address is compared directly (line 1737).
- Ruled out: fixed gas: recovery uses Solidity ecrecover, which forwards all gas.
- Ruled out: path closed for good: TOKEN_HOLDER is a live EOA that can re-approve, and the pause is owner-toggled.
- Ruled out: key unset: SIGNER is a non-zero constant; its account has no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
