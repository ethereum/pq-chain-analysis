---
id: usdt-6f48d563-signed-shortcut-lost
format: 2
title: 'A token named Tether USDT: holders with real code lose permit'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  name: USDT
  code: verified
  code_url: https://etherscan.io/address/0x6f48d5630f198c235262b43eec09cf5090abcda2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef8a0328660722192ab65cb1d3771fbefaea99ea'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use a direct approve call from the holding account instead of permit once that account moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  file: ERC20Permit.sol
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  file: ERC20.sol
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  fn: name()(string)
  is: Tether USDT
  says: the token's name on chain
  for:
  - what
- id: supply
  call: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  fn: totalSupply()(uint256)
  is: '999000000000000000000000000000'
  says: the total supply at the block
  for:
  - what
  - whose
- id: owner-balance
  call: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xef8a0328660722192ab65cb1d3771fbefaea99ea'
  is: '999000000000000000000000000000'
  says: the owner's account holds the whole supply
  for:
  - what
  - whose
- id: owner
  call: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  fn: owner()(address)
  is: '0xef8a0328660722192ab65cb1d3771fbefaea99ea'
  says: the contract's owner
  for:
  - what
  - whose
- id: trading
  call: '0x6f48d5630f198c235262b43eec09cf5090abcda2'
  fn: tradingEnabled()(bool)
  is: 'false'
  says: the owner has not enabled trading
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6f48d563, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is ''Fixed by: vouch'' and the card has no unfixed; the loser is the holder, whose
    account can vouch for its own permit (the spender who sends permit gains from it), so the amended text covers
    it and the card belongs in fixed/; what-2: ''loses permit'' is stated as final; under the amended text a holder
    with real code keeps permit by vouching in the transaction; title: ''Tether USDT token holders'' suggests Tether''s
    own USDT; it should say a token named Tether USDT, whose only holder is (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter''s title objection is fixed: it no longer reads as Tether''s own token. Its other objection
    is about the folder: the card carries no unfixed, so the sweep moves it to fixed/'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only; approve stays open; the owner holds the whole supply; the title doesn't claim it is Tether's token: PQ-19, INFORMATIONAL."
  claims: "11131bde858059ea89d32415314ad9f6c98f08f302a79855736d91914030d103"
related: []
---

## What happens

This token, named Tether USDT, lets a holder grant an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its owner holds the whole supply, and trading is not enabled.

## Evidence

- [permit](https://etherscan.io/address/0x6f48d5630f198c235262b43eec09cf5090abcda2#code) recovers the signer with ECDSA and requires it to equal the holder; approve takes no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67, OpenZeppelin 5.0) hashes the EIP-712 Permit struct, recovers the signer with ECDSA.recover (ECDSA.sol, line 142, ecrecover with all remaining gas, no fixed gas amount) and reverts unless the signer equals owner; it then calls _approve. There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) sets the caller's allowance with no signature, so a holder whose account has real code keeps the same act by a direct call. At the block the owner (an account with no code, nonce 25) holds all 9.99e29 units of the supply, the Uniswap V2 pair holds none, tradingEnabled is false, and the owner's permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol, lines 57-66).
- Ruled out: a fixed gas amount for the recovery: ECDSA.tryRecover calls ecrecover as a plain Solidity call with all gas (ECDSA.sol, line 142).
- Ruled out: a signature rechecked later or a locked balance: permit only sets an allowance, and transfer and approve need no signature.
- Ruled out: proxies or clones that use this code: none known from the logs up to block 26,720,000 (lead from the brief); the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
