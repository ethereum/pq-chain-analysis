---
id: contract-441f8abb-signed-shortcut-lost
format: 2
title: SDGs holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Only signed delegation stops for a holder that moves to real code; the direct delegate call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  code: decompiled
  code_url: code/0x42a1583805563ece1f405f7034c780ad82142c446cdee8d0b4b71cd7e3fc1313.sol
  copies: 24
  family: 69376b382d7625c2c8c40ec0fa2ec9ac
  upgradeable: 'no'
  admin: '0x46b99cc538c40cc1f15e5ab6383702efeecea3ad'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes with a direct delegate call, not a signature, once the holder's account takes real code.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  fn: symbol()(string)
  is: SDGs
  says: the token's symbol is SDGs
  for:
  - what
- id: supply
  call: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  fn: totalSupply()(uint256)
  is: 940000000000000000000000000
  says: the token has a supply at this address, held by its holders
  for:
  - what
  - whose
- id: bysig-fn
  selector: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - justification
  - what
- id: delegate-fn
  selector: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-invalid
  bytecode: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  has: 53555348493a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'the code reverts with ''SUSHI::delegateBySig: invalid signature'' when the recovered signer is zero'
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: gas-all
  bytecode: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  has: 855afa
  says: the precompile call forwards all remaining gas (GAS then STATICCALL)
  for:
  - justification
- id: no-1271
  bytecode: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x441f8abbd87c970a998f6b58880e2e82c9492dcb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-441f8abb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SDGs token (unverified): delegateBySig ECDSA only, direct delegate acts for the caller. Supply
    9.4e8 held outside the owner. PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and decompiled lead: delegateBySig recovers via precompile 1 and reverts on no signer, no 1271; delegate acts for the caller. Candidate on bytecode; PQ-19 INFORMATIONAL fits."
  claims: "dc7cc354281795aa415c8afc9047866a1de4a98546136a3ec92d3e16d1c2152b"
related: []
---

## What happens

The SDGs token lets a holder delegate its votes with an ECDSA signature (delegateBySig) or with a direct delegate call. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x441f8abbd87c970a998f6b58880e2e82c9492dcb#code) holds delegateBySig, its "invalid signature" revert, and a direct delegate function.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompilation: a SushiToken-style capped ERC-20 with Compound-style votes. delegateBySig (selector 0xc3cda520) builds an EIP-712 digest, recovers the signer through the ecrecover precompile with all remaining gas, reverts with 'SUSHI::delegateBySig: invalid signature' when the result is zero, checks the signer's nonce and expiry, and delegates the recovered signer's votes. Under EIP-8151 the recovery of an account with real code returns nothing, so the call reverts for that holder. delegate(address) (selector 0x5c19a95c) delegates msg.sender's votes with no signature. No ERC-1271 path exists. The owner is a MasterChef-style contract (sushi() returns this token) with no pools at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile takes GAS (all remaining gas), bytecode ...855afa.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a permit function: the decompiled code has none; delegateBySig is the only signed path.
- Ruled out: other copies of this code (the family has 24 addresses): this card covers only this address and its own supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
