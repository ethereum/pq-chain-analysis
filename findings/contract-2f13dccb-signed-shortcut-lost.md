---
id: contract-2f13dccb-signed-shortcut-lost
format: 2
title: LP holders of this pair lose permit if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f13dccbfdaebc380c7c765c680b1b9f0797bede#code
  copies: 4
  family: 452cffb038658de500200f99750a3b18
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders who move their accounts to real code to approve spenders directly instead of signing permits.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: recover
  bytecode: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  has: 60ff89166101828501526101a284018890526101c28401879052519193926101e280820193601f1981019281900390910190855afa
  says: permit passes the digest, v, r and s to a STATICCALL that forwards all remaining gas (the ecrecover precompile)
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  has: 6001600160a01b038116158015906118c25750886001600160a01b0316816001600160a01b0316145b611913
  says: permit continues only when the recovered address is non-zero and equal to the owner argument, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig-text
  bytecode: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'the revert reason of a failed recovery is UniswapV2: INVALID_SIGNATURE'
  for:
  - notes
- id: permit-approve
  bytecode: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  has: 5b61191e898989611f03565b
  says: after a matching signature permit calls the internal approve with the owner, spender and value
  for:
  - notes
- id: approve-caller
  bytecode: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  has: 5b6000610d21338484611f03565b5060015b
  says: approve passes msg.sender as the owner to the internal approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token0
  call: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  fn: token0()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: 'the pair is initialized: token0 is USDT'
  for:
  - what
- id: token1
  call: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  fn: token1()(address)
  is: '0xEcDBe2054968ACf76039c4C28C41E8aCc27f77aF'
  says: token1 of the pair is 0xecdbe205...77af
  for:
  - what
- id: supply
  call: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP supply is 1,000 units
  for:
  - what
- id: zero-bal
  call: '0x2f13dccbfdaebc380c7c765c680b1b9f0797bede'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds the 1,000-unit minimum locked by the first mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f13dccb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); deployer-only paths are in the reviewer notes, not
    on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with checks.
    Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; totalSupply and balanceOf(0x0) show only the minimum"
  claims: "65aedf843ecc5a12826f3658ac565a1fd2c04d8df55ea80d43f1a9647ab434b2"
related: []
---

## What happens

This pair's LP token lets a holder approve directly or by an ECDSA-signed permit. Permit needs a signature that recovers to the holder, so a holder whose account takes real code loses it; approve and EIP-7702 delegations still work. Its only LP supply is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x2f13dccbfdaebc380c7c765c680b1b9f0797bede#code) needs ecrecover to return the named owner, with no ERC-1271 path; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf) reverts with UniswapV2: EXPIRED when the deadline has passed (0x1727-0x1770), builds the EIP-712 digest from the stored domain separator (slot 3), the Permit typehash and the owner's nonce, which it increments, and calls the ecrecover precompile forwarding all remaining gas (0x187a). It requires the result to be non-zero and equal to the owner argument, else reverts with UniswapV2: INVALID_SIGNATURE (0x1890-0x1912), and on success calls the internal approve at 0x1f03 with that owner (0x1913-0x191d). approve (0x095ea7b3, body at 0xd14) calls the same internal approve with CALLER and no signature. Neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code. The code is a V2-style pair of USDT and 0xecdbe2054968acf76039c4c28c41e8acc27f77af (token0, token1, getReserves, mint, burn, swap, skim, sync, factory at slot 5); swap also reads two unnamed values from the factory (selectors 0x76a44048 and 0x5ee7f42c). Its constructor sets the domain name 'Uniswap V2'; whether the pair is Uniswap's own is not established and the card does not say so. At the block totalSupply is 1,000 units, all at the zero address (the minimum locked by the first mint), so no LP holder exists; the pair keeps its mint function, so anyone who adds liquidity again holds LP tokens with this permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code, and nothing between the STATICCALL at 0x187b and the comparison at 0x1890-0x1912 reads EXTCODESIZE.
- Ruled out: a break with nobody migrating: the recovery forwards all remaining gas (GAS before STATICCALL at 0x187a), and the dossier lists no replays for this code family.
- Ruled out: a locked balance: approve (0xd14) and transfer need no signature, so a holder that moves to real code keeps full control of its LP tokens.
- Ruled out: deployer-only paths: initialize(address,address) (0x485cc955) is the factory's call that sets the two tokens; it is not a holder's path and is not on the card.
- Ruled out: the other 3 addresses running this code (the dossier lists no copy addresses) are not described here; this card speaks for this address only.
- Ruled out: a pair with no use at all: the dossier's public table records one recovery by this address at block 23,190,465 (tx 0x4a6b239fa88957e451b7f8a0f2f29e1c749e57268ab3bd63228dc609ed9334be, recovered 0xbd4a41ba5ed4a21529b150dbb526c2748de8ff10), a lead not read here; no call in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
