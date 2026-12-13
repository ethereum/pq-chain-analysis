---
id: contract-3983acb9-signed-shortcut-lost
format: 2
title: ANI token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder whose account takes real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba#code
  copies: 3
  family: 3de5530fba014f03fbcbf0d0c91cf518
  upgradeable: 'no'
  admin: '0x96286c03d0c1b678525842830e919db350e3af80'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly, not permit, once an account takes real code; an EIP-7702 delegation keeps permit working.
evidence_level: bytecode
checks:
- id: code
  code: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  is: contract
  bytes: 10308
  says: the address holds 10,308 bytes of contract code
  for:
  - evidence-1
- id: fullname
  call: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: name()(string)
  is: Artificial INvidia
  says: the token's name on chain is Artificial INvidia
  for:
  - what
- id: name
  call: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: symbol()(string)
  is: ANI
  says: the token's symbol on chain is ANI
  for:
  - what
- id: permit
  selector: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonces
  selector: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: nonces(address)
  says: the code keeps permit nonces
  for:
  - evidence-1
  - what
- id: approve
  selector: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-err
  bytecode: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  has: f645eedf
  says: the code carries OpenZeppelin's ECDSAInvalidSignature error, from its ecrecover-based signature check
  for:
  - justification
  - what
- id: signer-err
  bytecode: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  has: 4b800e46
  says: 'the code carries OpenZeppelin''s ERC2612InvalidSigner error: permit compares the recovered signer with
    the owner'
  for:
  - what
- id: no1271
  selector: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-oz
  bytecode: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  has: 0b135d3f
  absent: true
  says: the code lacks the shifted ERC-1271 selector OpenZeppelin 5.6 compiles
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: totalSupply()(uint256)
  is: '999006164500000000000000000'
  says: the supply is 999,006,164.5 ANI
  for:
  - whose
- id: owner
  call: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: owner()(address)
  is: '0x96286c03d0c1b678525842830e919db350e3af80'
  says: the token's owner
  for:
  - whose
- id: owner-bal
  call: '0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96286c03d0c1b678525842830e919db350e3af80'
  is: '693019290048376190367810293'
  says: the owner holds about 69% of the supply; other holders hold the rest
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3983acb9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ANI (unverified, read from bytecode, stays a candidate): permit has the only ecrecover, and a
    bad signature reverts with ERC2612InvalidSigner at the block; no ERC-1271 selector in either form; approve from
    a holder returns true; all gas forwarded. whose mixed (owner about 693M of 999M). Migration notice under PQ-19,
    INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit, nonces, approve selectors present with OZ5 ECDSAInvalidSignature and ERC2612InvalidSigner errors; 1626ba7e and 0b135d3f absent"
  claims: "19d69c188058e68dd22d558aa6e37c386359ad8dd350a7ac8c29a757fbfed1ec"
related: []
---

## What happens

The Artificial INvidia (ANI) token lets a holder approve a spender with a permit signature, checked with ECDSA, or with a direct approve call. A holder whose account takes real code can no longer use permit, and has no ERC-1271 path; approve still works.

## Evidence

- The token's [unverified code](https://etherscan.io/address/0x3983acb9c19f099dbc86f8157d7d2e9a1e42d1ba#code) has permit, nonces and approve, and no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified bytecode (10,308 bytes) of an ERC-20 with ERC-2612 permit, burn, Ownable and a Uniswap V2 router and pair. Its function table holds permit (0xd505accf), nonces (0x7ecebe00), DOMAIN_SEPARATOR, eip712Domain and approve (0x095ea7b3). The code carries the OpenZeppelin 5 error selectors ECDSAInvalidSignature, ECDSAInvalidSignatureLength, ECDSAInvalidSignatureS, ERC2612InvalidSigner and ERC2612ExpiredSignature, so permit recovers the signer with ecrecover and compares it with the owner argument. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; approve from the owner's own address is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e and its OpenZeppelin 5.6 encoding 0x0b135d3f are both absent from the code.
- Ruled out: a fixed gas amount for the recovery: the scanner found no gas constant at the ecrecover call (ec_gas_const empty), and OpenZeppelin's ECDSA forwards all gas; no replay of this code is listed.
- Ruled out: a proxy: the code is not a proxy and has no delegatecall (scanner), and the tool reads it as not upgradeable.
- Ruled out: the state at the block: owner() is 0x96286c03d0c1b678525842830e919db350e3af80, which holds 693,019,290 of the 999,006,164 ANI supply; the Uniswap V2 pair 0xe2f3cc0bc8668e561c2b8879b5ea4db2fba720bf holds 14,146,198 base units, so liquidity is nearly empty. The dossier lists no calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
