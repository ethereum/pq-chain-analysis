---
id: navybase-bcee27b7-fixed-signer
format: 2
title: ETH claims stop if the fixed signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A key fixed in code signs every claim; if its account takes real code, claims revert and nothing
  replaces it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  name: NavyBase
  code: verified
  code_url: https://etherscan.io/address/0xbcee27b75fa21bb387180f3bab79f0884b4ff735#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code while claims are open, or deploy a new claim contract with
  a replaceable key.
evidence_level: source
checks:
- id: key-src
  source: '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  file: NavyBase.sol
  line: 53
  has: require(recover(hash, signature) == address(0x000c8794F857Fb1151F362Df71694F4bDA0bB88c));
  says: claim requires the recovered signer to equal a constant key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: hash-src
  source: '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  file: NavyBase.sol
  line: 52
  has: require(keccak256(abi.encodePacked(prefix, msg.sender, amount))==hash);
  says: the signed hash binds the caller and the amount
  for:
  - what
- id: recover-src
  source: '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  file: NavyBase.sol
  lines:
  - 19
  - 20
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and a zero result reverts
  for:
  - justification
  - what
- id: pay-src
  source: '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  file: NavyBase.sol
  line: 60
  has: msg.sender.send(amount);
  says: a passing claim sends ETH to the caller
  for:
  - evidence-1
  - what
- id: key-bytes
  bytecode: '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  has: 0c8794f857fb1151f362df71694f4bda0bb88c
  says: the key is a constant in the runtime code
  for:
  - evidence-1
  - what
- id: dispatch
  bytecode: '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  has: 60003560e01c80638127bcf214610036578063c884ef831461011257610034565b
  says: the dispatcher matches only claim (0x8127bcf2) and claimed (0xc884ef83), then falls to the fallback
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-code
  code: '0x000c8794f857fb1151f362df71694f4bda0bb88c'
  is: empty
  says: the key account has no code at the block
  for:
  - action
  - justification
  - what
- id: key-nonce
  nonce: '0x000c8794f857fb1151f362df71694f4bda0bb88c'
  is: 0
  says: the key account has sent no transaction
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbcee27b75fa21bb387180f3bab79f0884b4ff735'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcee27b7, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-199, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NavyBase: claim pays ETH only when the voucher recovers to a key that is a constant in the code (line
    53), with no setter, upgrade or ERC-1271 path; claimers send it and cannot make the key vouch; 0 ETH held, the
    key account has no code and nonce 0. PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17
    ruling of 2026-12-19. Refuter agrees; no corrections.'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. NavyBase: claim pays ETH only when the voucher recovers to a key that is a constant in the code (line 53), with no setter, upgrade or ERC-1271 path; cl"
  claims: "50926d98958e9f7e1c1a6a3802c6feffbef3803bdfbaf7c05cd4a1a7c71b580a"
related: []
---

## What happens

Claimers send a signed voucher to claim and get ETH only if it recovers to one key written into the code. No function replaces that key. If its account takes real code, every claim reverts and claimers cannot make it vouch; an EIP-7702 delegation keeps working. It holds no ETH at the block.

## Evidence

- [claim](https://etherscan.io/address/0xbcee27b75fa21bb387180f3bab79f0884b4ff735#code) requires the recovered signer to be the constant key 0x000c8794…b88c, then sends ETH to the caller.
- The [code](https://etherscan.io/address/0xbcee27b75fa21bb387180f3bab79f0884b4ff735#code) has two functions, claim and claimed, and no way to change the key.

## Reviewer notes

### Mechanism

claim(amount, hash, signature) (lines 50-62) requires hash to be the EIP-191 hash of the caller and amount (line 52), recovers the signature with ecrecover after s and v checks and rejects a zero result (lines 15-20), and requires the recovered address to equal the constant 0x000c8794F857Fb1151F362Df71694F4bDA0bB88c (line 53). It then pays the caller the amount above what it already claimed, capped at the balance, with send (lines 54-60). The dispatcher holds only claim and claimed, so no function changes the key and nothing else moves ETH out. The contract is not a proxy and has no owner. Under EIP-8151 a key account with real code makes ecrecover return nothing; line 20 or 53 then reverts. The claimer sends the call and cannot make the key's account vouch, so the amended text does not cover it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a key with code: the dispatcher holds only claim and claimed, and claim compares with the constant only (line 53).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas it needs (line 19); no rated gas issue.
- Ruled out: a key already with code or unset: the key account has no code and has sent no transaction at the block, so it is presumed live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
