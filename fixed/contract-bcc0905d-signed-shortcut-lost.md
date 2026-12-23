---
id: contract-bcc0905d-signed-shortcut-lost
format: 2
title: Noodleswap LP token permits stop working for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit breaks for a holder whose account takes real code; approve by a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  code: bytecode
  code_url: https://etherscan.io/address/0xbcc0905dc20aea247c8df89ab36f4b271996fba6#code
  copies: 2
  family: 9dfe36fec847b640abea29107b87d756
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve
  selector: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
- id: cmp
  bytecode: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  has: 5afa158015
  says: the ecrecover call forwards all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: cmp2
  bytecode: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  has: 8116158015906117a25750886001600160a01b0316816001600160a01b031614
  says: after the recovery, the code requires the recovered address to be nonzero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  has: 4e6f6f646c655377617076323a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason NoodleSwapv2: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: permit-call
  call: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'NoodleSwapv2: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the named owner is rejected
  for:
  - evidence-1
- id: approve-call
  call: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: any account can set an allowance by calling approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: typehash
  call: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit signs the standard EIP-2612 Permit struct
  for:
  - what
- id: supply
  call: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: token0
  call: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: token0()(address)
  is: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  says: token0 is wstETH
  for:
  - what
- id: token1
  call: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: token1()(address)
  is: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  says: token1 is stETH
  for:
  - what
- id: pair
  call: '0xe7eef33e828055cd6d6449280a1c305dcf1b7828'
  fn: getPair(address,address)(address)
  args:
  - '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  - '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  is: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  says: the factory lists this address as its pair for these two tokens
  for:
  - what
- id: name
  call: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: name()(string)
  is: Noodleswap V2
  says: the LP token is named Noodleswap V2
  for:
  - what
- id: no1271
  selector: '0xbcc0905dc20aea247c8df89ab36f4b271996fba6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcc0905d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Noodleswap V2 wstETH/stETH pair (unverified): permit accepts only an ECDSA signature equal to
    the owner, no ERC-1271; approve stays direct. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode;
    totalSupply 0. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires recovered signer == owner (cmp2 bytes, INVALID_SIGNATURE revert on a bad signature) and approve works by direct call; factory getPair lists this pair"
  claims: "c789cca742f830c989cc699937f2db0ec6811db245dc2792da1355169d20ebfe"
related: []
---

## What happens

This Noodleswap pair of wstETH and stETH issues LP tokens with a signed permit: the recovered address must equal the owner named in the call. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation keeps working. No LP tokens exist at this block.

## Evidence

- The [code](https://etherscan.io/address/0xbcc0905dc20aea247c8df89ab36f4b271996fba6#code) rejects a permit unless the recovered signer is nonzero and equals the owner, with the error INVALID_SIGNATURE.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (name Noodleswap V2, symbol NOODZ-V2). permit(owner,spender,value,deadline,v,r,s) checks the deadline, increments nonces[owner], hashes the EIP-2612 Permit struct with PERMIT_TYPEHASH under the domain separator, calls the ecrecover precompile with all remaining gas (GAS STATICCALL), then requires the result to be nonzero and equal to owner, else reverts 'NoodleSwapv2: INVALID_SIGNATURE'; on success it sets the allowance. approve(spender,value) sets the caller's allowance directly. Under EIP-8151 an owner whose account has real code recovers nothing, so its permit reverts; the same allowance is still set by approve from that account. The gas is forwarded, not fixed. The factory 0xe7eef33e828055cd6d6449280a1c305dcf1b7828 lists this address as its wstETH/stETH pair; totalSupply is 0, so no holder exists at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the code holds no isValidSignature selector (0x1626ba7e).
- Ruled out: a fixed gas amount to the precompile: the call passes GAS to STATICCALL, so all remaining gas is forwarded.
- Ruled out: an unused implementation: the factory's getPair returns this address for its two tokens, so the pair is the live one for that market, even though no LP tokens exist yet.
- Ruled out: the other address running this code (0xec50c3941aab202b688d101fd369f5c5d660ca68 per the study's family value) is a separate pair with its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
