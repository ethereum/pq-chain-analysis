---
id: contract-449e1f00-signed-shortcut-lost
format: 2
title: Liquidity holders whose accounts take real code lose this pair's permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and it can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  code: bytecode
  code_url: https://etherscan.io/address/0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders whose accounts will take real code to call approve directly instead of signing a
  permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: typehash
  bytecode: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 permit typehash
  for:
  - what
- id: recover
  bytecode: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  has: 60015afa15610de357610314926119cd73ffffffffffffffffffffffffffffffffffffffff6000511680151590816119d2575b5061223c565b612e95565b905073ffffffffffffffffffffffffffffffffffffffff831614386119c756
  says: permit calls the precompile with all remaining gas, requires a nonzero result equal to the owner, then sets
    the allowance
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - action
  - justification
  - what
- id: approve-direct
  bytecode: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  has: 6105d96105cf610244565b6024359033612e95565b602060405160018152f3
  says: approve sets the caller's allowance through the same routine permit uses, with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  fn: totalSupply()(uint256)
  args: []
  is: 1000
  says: the liquidity token's supply is 1,000 units
  for:
  - what
- id: burned
  call: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 units, the minimum liquidity, sit at the zero address
  for:
  - what
- id: code-here-notes
  code: '0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. The refuter''s only open point was the $0 holding, which it could not re-read from the cache-only gateway;
    value.usd is the tool''s header fact and the card makes no holdings claim. Card check ran on the final text.
    Reader added a code check so the reviewer notes are backed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "9f2f7ee83e7e2beebc83387f6fe0c603493b6b11f054ce0e88017bddc00383b8"
related: []
---

## What happens

This pair's liquidity token lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its only liquidity is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x449e1f00abeb3a9ba87945041b31e8ac9e1110b6#code) recovers the signer with ECDSA and requires it to be the owner; nothing asks a signer through ERC-1271.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf, entry 0x17cb) checks the deadline, hashes the EIP-2612 permit typehash with the owner's nonce (slot 4, incremented) and the stored domain separator (slot 3), calls the precompile 0x01 with all remaining gas (0x1995, PUSH1 1 GAS STATICCALL), requires the result to be nonzero and equal to the owner (0x19bd-0x19ec, else 'UniswapV2: INVALID_SIGNATURE'), then sets the allowance (0x2e95). approve (0x095ea7b3, 0x0595) sets the same allowance for CALLER with no signature. It is the only recovery in the code. Storage: totalSupply slot 0, balanceOf slot 1, allowance slot 2, factory() slot 7, token0 slot 8, token1 slot 9. The constructor writes Uniswap V2's factory address 0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f into slot 7 itself and the deployer into slots 5 and 6; initialize (0x485cc955) is gated on slot 5, not on the factory. At the block totalSupply is 1,000 and the zero address holds all of it: no holder has liquidity, and anyone can add some through mint, so the path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime holds neither 0x1626ba7e nor 0x20c13b0b, and permit goes from the recovery straight to the owner comparison.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (PUSH1 0x01 GAS STATICCALL), so the higher price alone breaks nothing.
- Ruled out: a second signed path: the code has one call to the precompile; swap, mint, burn, skim and sync take no signature.
- Ruled out: deployer-only paths, not on the card: rec(address) (0x9bc5d0ef) lets the slot-5 address set the slot-6 address; 0x44d931c2 lets the slot-6 address flag an account in mapping slot 15; swap picks between two code paths by that flag for tx.origin, a pseudo-random value and block-builder checks. initialize is gated on slot 5. None of these involves a signature.
- Ruled out: that this is Uniswap's pair: factory() reads a constant the constructor wrote, not a factory that created it; getPair was not read, so the card does not call the pair Uniswap's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
