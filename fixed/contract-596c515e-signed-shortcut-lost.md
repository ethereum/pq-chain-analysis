---
id: contract-596c515e-signed-shortcut-lost
format: 2
title: LP token holders whose accounts take real code lose permit and keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  code: bytecode
  code_url: https://etherscan.io/address/0x596c515e8137f8e436bed2750e9b31617ec71701#code
  copies: 2
  family: 7f7a64252c951d0b5eaf14aa7dc0cb7d
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has a permit function
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  fn: approve(address,uint256)
  says: the contract has a direct approve function
  for:
  - justification
  - what
- id: ecdsa-gas
  bytecode: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  has: 60015afa1561068c57
  says: the ecrecover STATICCALL to address 1 forwards all gas and reverts if the call fails
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  has: 73ffffffffffffffffffffffffffffffffffffffff855116908115159182610682575b50501561062457
  says: the recovered address must be non-zero and (at 0x0682) equal the owner argument
  for:
  - evidence-1
  - what
- id: permit-approve
  bytecode: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  has: 5b5050156106245761062192612b68565b80f3
  says: on a matching signature permit jumps to the internal approve at 0x2b68
  for:
  - what
- id: bad-sig
  bytecode: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  has: 7f556e697377617056323a20494e56414c49445f5349474e415455524500000000
  says: 'a signature that does not match reverts with UniswapV2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: approve-code
  bytecode: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  has: 5b6024359033612b6856
  says: approve passes msg.sender to the same internal approve with no signature
  for:
  - action
  - justification
  - what
- id: approve-direct
  call: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  fn: totalSupply()(uint256)
  is: '38729833462074168851'
  says: total supply is the slot-5 address's balance plus the 1,000-unit minimum
  for:
  - evidence-2
  - whose
- id: zero-lp
  call: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the 1,000-unit minimum liquidity sits at the zero address
  for:
  - evidence-2
  - whose
- id: opr
  storage: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  slot: '0x5'
  is: '0x00000000000000000000000023dfdaf227ee54d9596263775785bbbe9ea0917d'
  says: the address stored in slot 5
  for:
  - evidence-2
  - whose
- id: opr-lp
  call: '0x596c515e8137f8e436bed2750e9b31617ec71701'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23dfdaf227ee54d9596263775785bbbe9ea0917d'
  is: '38729833462074167851'
  says: the slot-5 address holds all LP supply above the 1,000-unit minimum
  for:
  - evidence-2
  - whose
- id: code-here-notes
  code: '0x596c515e8137f8e436bed2750e9b31617ec71701'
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
- who: r-596c515e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2 (and check opr''s says): skim is callable by anyone and only pays the slot-5 address
    (0x8bb-0x8ef compares slot 5 with the `to` argument); the card should say the slot-5 address is the only one
    that may burn or sync and the only one skim pays (the card was edited after this answer)'
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); one address holds all supply above the minimum, whose
    operator, backed by its balance check. Refuter objection resolved: evidence-2 now states only what its checks
    show. Reader added a code check so the reviewer notes are backed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover must equal owner (owner-eq, bad-sig) and approve passes CALLER to the same internal approve (approve-code, approve-direct true); supply checks sum exactly"
  claims: "affc3ea6c52ee63563449785e7004e33cdd9baa91e7f75fff0a8ee1546e3f2a3"
related: []
---

## What happens

This pair token's permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- The [bytecode](https://etherscan.io/address/0x596c515e8137f8e436bed2750e9b31617ec71701#code) recovers the permit signature, requires it to equal the owner, else reverts INVALID_SIGNATURE.
- One address, the one stored in slot 5, holds all of the [token's](https://etherscan.io/address/0x596c515e8137f8e436bed2750e9b31617ec71701#code) supply above the 1,000-unit minimum.

## Reviewer notes

### Mechanism

A UniswapV2-style pair (LP symbol UNI-V2, revert strings 'UniswapV2: ...') with four extra functions (0x44d931c2, 0x47af5fad, 0xbdb89ed0, 0xdad8ca75). permit (0xd505accf, entry 0x0454) checks the deadline, builds the EIP-712 digest (0x1901 prefix, PERMIT_TYPEHASH 0x6e71edae..., DOMAIN_SEPARATOR slot 3, nonces slot 4), STATICCALLs the ecrecover precompile with all gas (pc 0x05e6-0x05e9), then requires recovered != 0 and recovered == owner (pc 0x05ef-0x0618 and 0x0682), else reverts 'UniswapV2: INVALID_SIGNATURE'; on success it jumps to the internal approve (0x2b68), which writes allowance (slot 2) and emits Approval. approve (0x095ea7b3, entry 0x1b37) passes CALLER to the same internal approve with no signature and no other guard. Layout differs from the canonical pair: factory() reads slot 7, token0() slot 8, token1() slot 9; slot 5 holds another address that alone may call burn, sync and skim (revert 'OPR'), initialize and the four extra functions (revert 'UniswapV2: FORBIDDEN'). The extra functions set an allowlist (mapping at slot 0x11), an address at slot 6 and a flag and address packed in slot 0x0f; the LP transfer path consults these and an external call to the slot-6 address (selector 0x186c2e5f). None of them touches permit or approve. At the block slot 5 holds 0x23dfdaf2...917d, which holds 38,729,833,462,074,167,851 of 38,729,833,462,074,168,851 LP units; the other 1,000 units are the minimum at the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none; after the recovery it only compares with the owner argument (pc 0x05ef-0x0618, 0x0682).
- Ruled out: a fixed gas amount: the STATICCALL to the precompile passes GAS (pc 0x05e8), so the price change breaks nothing by itself.
- Ruled out: a signed path elsewhere in the code: the only STATICCALL to address 1 is the one in permit; the other STATICCALLs are to token and slot-6 addresses.
- Ruled out: burn, sync, skim, initialize and the four extra functions: callable only by the address in slot 5; they do not affect the signed path and stay off the card.
- Ruled out: the code's other copy (family of 2 addresses): not named in the dossier; this card is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
