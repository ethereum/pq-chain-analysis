---
id: proofofstake-pages-0169e986-fixed-signer
format: 2
title: Pages mint stops if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0169e986d953f98ca3033678d4e7b374a00480c3'
  name: ProofOfStake_Pages
  code: verified
  code_url: https://etherscan.io/address/0x0169e986d953f98ca3033678d4e7b374a00480c3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb010ca9be09c382a9f31b79493bb232bcc319f01'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new contract with a replaceable signer if mints must go on after the signer's account takes real
  code.
evidence_level: source
checks:
- id: fixed
  source: '0x0169e986d953f98ca3033678d4e7b374a00480c3'
  file: contracts/ProofOfStake_Pages.sol
  line: 57
  has: address internal immutable vitalik = 0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045;
  says: the signer is an immutable address fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0169e986d953f98ca3033678d4e7b374a00480c3'
  file: contracts/ProofOfStake_Pages.sol
  lines:
  - 147
  - 149
  has: 'require(signer == vitalik, "MyFunction: invalid signature");'
  says: the recovered address must equal the fixed signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintsig
  source: '0x0169e986d953f98ca3033678d4e7b374a00480c3'
  file: contracts/ProofOfStake_Pages.sol
  lines:
  - 119
  - 164
  has: _mint(msg.sender, id);
  says: a passing signature mints one token to the caller
  for:
  - what
  - whose
- id: delegated
  code: '0xd8da6bf26964af9d7eed9e03e53415d37aa96045'
  is: delegation
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: supply
  call: '0x0169e986d953f98ca3033678d4e7b374a00480c3'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted
  for:
  - justification
  - what
- id: "who-sends"
  source: "0x0169e986d953f98ca3033678d4e7b374a00480c3"
  file: "contracts/ProofOfStake_Pages.sol"
  line: 164
  has: "_mint(msg.sender, id);"
  says: "mintIfSigned acts for its sender: minters send it with the signature"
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
- who: r-0169e986, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProofOfStake_Pages (verified): a mint goes through only when the recovered signer equals an immutable
    address set at deployment (line 57, checked at 149), no setter, no ERC-1271 path, no other mint path. Re-rated
    from MEDIUM to INFORMATIONAL PQ-17. The signer''s account holds an EIP-7702 delegation today, which still recovers;
    nothing minted, holds 0 ETH. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintIfSigned requires ecrecover == immutable vitalik (ProofOfStake_Pages.sol:57,147-149); _mint at line 164 is the only mint and nothing writes the signer"
  claims: "fb1ca34e5bde6584c9c4bfe660ddbc08d2f07e65c87025a55ba5327e756a28bc"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "6056abd55ceac904ccce6ab79e7a1d8a6c657714a7f3ac9327d2bc83d73c0fe6"
related: []
---

## What happens

This soulbound NFT mints to a caller only with a signature that recovers to one address fixed in the code. No function replaces it. If that account takes real code, no mint passes. Minters cannot make it vouch; a 7702 delegation still works. No token has been minted and the contract holds nothing.

## Evidence

- [mintIfSigned](https://etherscan.io/address/0x0169e986d953f98ca3033678d4e7b374a00480c3#code) recovers the signer and requires it to equal the immutable signer address.

## Reviewer notes

### Mechanism

mintIfSigned (lines 119-165) builds an EIP-712 hash over the immutable vitalik address, msg.sender and three strings, recovers it with ecrecover (line 147) and requires signer == vitalik (line 149), then mints one token to the caller. vitalik is an immutable set at line 57; no function writes it. The contract is not upgradeable. pledge() only forwards ETH to two fixed payees and is gated by pledgeOpen (false at the block); it is not the mint path. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: mintIfSigned has none (lines 119-165).
- Ruled out: a direct mint path: no other function calls _mint.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards the available gas.
- Ruled out: held value: the contract holds no ETH or tokens at the block, and totalSupply is 0, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
