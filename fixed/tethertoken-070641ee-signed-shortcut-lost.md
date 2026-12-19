---
id: tethertoken-070641ee-signed-shortcut-lost
format: 2
title: TetherToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval path, and only by moving its account to real code; direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  name: TetherToken
  code: verified
  code_url: https://etherscan.io/address/0x070641ee3c21841f0a83a005dabe2b9646376c51#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that a direct approve call still
  works.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  file: TetherToken.sol
  line: 4172
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer from the signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  file: TetherToken.sol
  line: 4173
  has: if (signer != owner) {
  says: permit requires the recovered address to equal the named owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  file: TetherToken.sol
  line: 4177
  has: _approve(owner, spender, value);
  says: on a matching signature permit sets the owner's allowance
  for:
  - what
- id: ecrecover
  source: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  file: TetherToken.sol
  line: 1379
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers through the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: approve-direct
  source: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  file: TetherToken.sol
  lines:
  - 433
  - 436
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-selector
  selector: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - notes
- id: approve-selector
  selector: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  fn: approve(address,uint256)
  says: the deployed code exposes a direct approve
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  fn: totalSupply()(uint256)
  is: 1000000000000
  says: the token has a total supply of 1,000,000 tokens at this address
  for:
  - evidence-3
  - what
- id: paused
  call: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  fn: paused()(bool)
  is: false
  says: the token's pause flag is off at the block
  for:
  - notes
- id: code
  code: '0x070641ee3c21841f0a83a005dabe2b9646376c51'
  is: contract
  bytes: 10738
  says: the address holds the contract code, 10,738 bytes
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-070641ee, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: TetherToken ERC20Permit recovers with ECDSA and requires signer==owner,
    direct approve stays open; no ERC-1271 selector, supply 1,000,000 tokens'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; permit uses ECDSA.recover against owner with no ERC-1271 selector, approve is direct, supply is 1,000,000 tokens."
  claims: "8c9821f07d62b7c90b6b01b398e9291d1a51b197c6f78f71108081ac0e99dd56"
related: []
---

## What happens

This TetherToken has a total supply of 1,000,000 tokens and lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x070641ee3c21841f0a83a005dabe2b9646376c51#code) recovers the signer with ECDSA and requires the result to equal the named owner.
- [approve](https://etherscan.io/address/0x070641ee3c21841f0a83a005dabe2b9646376c51#code) sets the caller's own allowance with no signature.
- At the block the [token](https://etherscan.io/address/0x070641ee3c21841f0a83a005dabe2b9646376c51) has a total supply of 1,000,000 tokens.

## Reviewer notes

### Mechanism

TetherToken inherits OpenZeppelin ERC20Permit (TetherToken.sol). permit (line 4155) checks the deadline, consumes the owner's nonce, builds the EIP-712 digest and calls ECDSA.recover (line 4172), which calls the ecrecover precompile (line 1379). It reverts ERC2612InvalidSigner unless the recovered signer equals the owner (line 4173), then sets the allowance with _approve (line 4177). ERC20.approve (line 433) sets the caller's own allowance directly. Nothing calls the owner's account: the code has neither ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such an owner; a 7702 delegation still recovers. The address is not a proxy and holds no ETH or priced tokens at the block; its total supply is 1,000,000 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 fallback: the runtime code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b), and permit has no call to the owner's account.
- Ruled out: Another signed function: the only ecrecover in the source is the ECDSA library call that permit uses; no other function recovers a signature.
- Ruled out: An unused token: totalSupply() at this address is 1,000,000 tokens (1e12 base units, 6 decimals) at the block.
- Ruled out: A proxy or upgrade path: the EIP-1967 slots are empty and the code has no upgrade function; the verified source is the code at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
