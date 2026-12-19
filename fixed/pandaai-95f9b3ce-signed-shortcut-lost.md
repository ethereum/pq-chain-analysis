---
id: pandaai-95f9b3ce-signed-shortcut-lost
format: 2
title: Panda Ai holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  name: PandaAi
  code: verified
  code_url: https://etherscan.io/address/0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bf1d34abc033fc05a4f372baa9689308dd5852a'
value:
  usd: 32
  basis: held
activity: {}
impact: liveness
action: Tell Panda holders that permit stops once their account takes real code; they can still call approve directly.
evidence_level: source
checks:
- id: name
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: name()(string)
  is: Panda Ai
  says: the token's name is Panda Ai
  for:
  - what
- id: symbol
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: symbol()(string)
  is: Panda
  says: the token's symbol is Panda
  for:
  - what
- id: supply
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: totalSupply()(uint256)
  is: '111111111000000000000000000'
  says: 111,111,111 Panda exist at the block
  for:
  - what
- id: trade-on
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: tradeStatus()(bool)
  is: 'true'
  says: trading is enabled, so holders move Panda freely
  for:
  - what
- id: sale-set
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: saleContract()(address)
  is: '0x1fb058ae435e365ca6d9ba739d153e6173754e87'
  says: the sale contract is 0x1fb058ae...4e87
  for:
  - what
- id: sale-bal
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fb058ae435e365ca6d9ba739d153e6173754e87'
  is: '1207019395403590050445878'
  says: the sale contract holds 1,207,019 Panda to sell
  for:
  - notes
- id: buy-tx
  tx: '0xd8a17f5ef46171b5981084a3939afb226fd5c40d4dad6456389505744133275a'
  to: '0x1fb058ae435e365ca6d9ba739d153e6173754e87'
  ok: true
  says: a buyer paid the sale contract in block 26,437,580 and the call succeeded
  for:
  - evidence-3
- id: buy-log
  logs: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000001fb058ae435e365ca6d9ba739d153e6173754e87'
  - '0x000000000000000000000000c84adcf303f3293002c50d5c7b9e52ab380ca861'
  from: 26437580
  to: 26437580
  count: 1
  says: the sale contract sent Panda to the buyer 0xc84adcf3 in block 26,437,580
  for:
  - evidence-3
- id: buyer-bal
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc84adcf303f3293002c50d5c7b9e52ab380ca861'
  is: '117570460677854557420'
  says: the buyer holds 117.57 Panda at the block
  for:
  - evidence-3
- id: buyer-code
  code: '0xc84adcf303f3293002c50d5c7b9e52ab380ca861'
  is: empty
  says: the buyer is a plain account
  for:
  - evidence-3
- id: permit-recover
  source: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 61
  has: revert ERC2612InvalidSigner(signer, owner);
  says: the recovered address must be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve-direct
  source: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - '1'
  from: '0xc84adcf303f3293002c50d5c7b9e52ab380ca861'
  is: true
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-zero
  source: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-95f9b3ce, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Copy row added in this review (Panda Ai in use; family row 0x60e69429 removed): OZ5 permit ECDSA
    only beside approve; trading on and the sale is live. INFORMATIONAL PQ-19, liveness, whose unset (USDT stuck
    at the token''s own address). Refuter agreed.'
related: []
---

## What happens

The Panda Ai token (111,111,111 Panda, trading on, sold through a sale contract) lets a holder approve a spender by an ECDSA signature (permit) or by calling approve itself. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09#code) recovers the signer with ECDSA and reverts unless it is the holder named in the call; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x95f9b3ce8073ea49e895e8d14759ecca5e5a0d09#code) sets the caller's own allowance and takes no signature.
- [A buyer bought Panda from the sale contract](https://etherscan.io/tx/0xd8a17f5ef46171b5981084a3939afb226fd5c40d4dad6456389505744133275a) in block 26,437,580 and holds it in a plain account.

## Reviewer notes

### Mechanism

PandaAi (Main2_V2.sol) is OpenZeppelin 5 ERC20 with ERC20Burnable, ERC20Permit and Ownable; it mints 111,111,111 Panda to the deployer (line 33) and overrides only transfer and transferFrom, which need tradeStatus unless the owner or the sale contract is a party (lines 44-63). permit (ERC20Permit.sol 59-64) recovers the signer with ECDSA.recover (ecrecover at ECDSA.sol 190, a zero result is an error), reverts unless it equals the owner named in the call and sets that owner's allowance. approve (ERC20.sol 120-124) sets the caller's own allowance with no signature and no trading check. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts for that holder; approve keeps working. At the block trading is on and the sale contract 0x1fb058ae...4e87 is set and selling: a buyer received 117.57 Panda from it in block 26,437,580.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code; permit calls only ECDSA.recover.
- Ruled out: another signed function: Main2_V2.sol adds only enableTrading, setSaleContract and the trading rule, with no recovery.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin's ECDSA uses Solidity's plain ecrecover.
- Ruled out: the owner 0x1bf1d34a as a key that matters here: it can only enable trading (already on, one way) and set the sale contract once (already set); it has no power over permit.
- Ruled out: an unused address: trading is on, the sale contract holds 1,207,019 Panda and sold 117.57 Panda to a plain account in block 26,437,580.
- Ruled out: the $32 the token's own address holds: tokens sent to the token contract, which has no function to move them; whose is left unset.
- Ruled out: the family's other copy 0x60e69429...7d11: removed in this review as not in use (the owner holds its whole supply, trading off).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
