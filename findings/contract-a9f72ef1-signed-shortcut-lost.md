---
id: contract-a9f72ef1-signed-shortcut-lost
format: 2
title: ACME owner loses its signed trading switch once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the owner's signed shortcut stops; the owner can still open trading by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  code: bytecode
  code_url: https://etherscan.io/address/0xa9f72ef10661cb123d267cded58a1029e888e7f0#code
  copies: 2
  family: 7502af5b5a3b36ebd15095faf6d863c3
  upgradeable: 'no'
  admin: '0x442d8202c886b10d7f13ed3f0f04f311a613b144'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Open trading by a direct call from the owner rather than by signature once the owner's account has real
  code.
evidence_level: bytecode
checks:
- id: sel-signed
  bytecode: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  has: 63b0d425101461015957
  says: the dispatcher routes selector 0xb0d42510 to its function
  for:
  - what
- id: recover
  bytecode: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  has: 60015afa1561248b576121036120e45f51611015565b6120fd6120f76120f261191e565b61027c565b9161027c565b14611f2c56
  says: the signed function calls ecrecover with all gas and requires the result to equal the owner getter at 0x191e
  for:
  - evidence-1
  - justification
  - what
- id: ownerget
  bytecode: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  has: 5b61192661191a565b506119305f610e8b565b9056
  says: the getter at 0x191e reads storage slot 0, the owner
  for:
  - evidence-1
- id: sigopen
  bytecode: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  has: 5b61211e6121196121136010610f6e565b156102fe565b610fd4565b61214561213e737a250d5630b4cf539739df2c5dacb4c659f2488d611009565b600d611044565b
  says: after the signature check the function requires trading not yet enabled and stores the Uniswap V2 router
  for:
  - what
- id: direct
  bytecode: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  has: 5b610f44610f255f610e8b565b610f3e610f38610f33612965565b61027c565b9161027c565b14610ef0565b610f4c611354565b56
  says: the direct path requires the caller to be the owner in slot 0, then runs the open-trading code at 0x1354
  for:
  - action
  - what
- id: badsig
  call: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  data: '0xb0d42510000000000000000000000000000000000000000000000000000000000000001c52b3774c49bda26d458c0eed1e3fdb146c8c331c24bd508f6ce1effa20aec38158309bc5daaaa9ae7e6ac4087d3ae7972796ebfa6f5af696a1e1b105bab1dfa9'
  reverts_with: Invalid signature
  says: a signature that recovers an address other than the owner reverts with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: direct-ok
  call: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  data: '0x293230b8'
  from: '0x442d8202c886b10d7f13ed3f0f04f311a613b144'
  is: 0x
  says: the owner's direct call to open trading succeeds at the block
  for:
  - action
  - justification
  - what
- id: direct-no
  call: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  data: '0x293230b8'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller is refused on the direct path
  for:
  - justification
- id: pair
  call: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  fn: uniswapV2Pair()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no trading pair has been created
  for:
  - what
- id: owner
  call: '0xa9f72ef10661cb123d267cded58a1029e888e7f0'
  fn: owner()(address)
  is: '0x442d8202c886b10d7f13ed3f0f04f311a613b144'
  says: the owner at the block
  for:
  - evidence-2
- id: ownercode
  code: '0x442d8202c886b10d7f13ed3f0f04f311a613b144'
  is: delegation
  says: the owner is an EOA with an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a9f72ef1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to PQ-19 (signed shortcut lost), INFORMATIONAL, as the
    author found. The unverified token 0xa9f72ef1 opens trading through a signed function (0xb0d42510) that requires
    the recovered signer to equal the owner, and through a direct owner call (0x293230b8) that runs the same code;
    both check the same unset ''trading not yet enabled'' flag, and no pair exists yet. The owner 0x442d..b144 (224
    transactions) has an EIP-7702 delegation, which still recovers; ecrecover gets all gas, no ERC-1271. If the
    owner''s account takes real code it loses only the signed shortcut. whose is empty. Bytecode evidence only,
    so it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed 0xb0d42510 recovers vs owner slot 0 with no caller check; owner-only 0x293230b8 does the same open and succeeds at the block, pair unset, owner delegated"
  claims: "b30256be954f8a2581627cd746947c0c2446df2d773bfcb407bb134b9fb3ca01"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signed open reverts unless the signer recovers to the owner (recover, badsig), the direct open succeeds from the owner and refuses others (direct-ok, direct-no), and the owner still signs by delegation (ownercode)"
  claims: "b30256be954f8a2581627cd746947c0c2446df2d773bfcb407bb134b9fb3ca01"
related: []
---

## What happens

This ACME token opens trading once: by a direct call from its owner, or by anyone who submits the owner's ECDSA signature. Trading is not open at the block. If the owner's account takes real code, the signed path refuses it; the direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa9f72ef10661cb123d267cded58a1029e888e7f0#code) recovers the signer and reverts with Invalid signature unless it is the owner.
- The [owner](https://etherscan.io/address/0x442d8202c886b10d7f13ed3f0f04f311a613b144) holds an EIP-7702 delegation at the block, so its signatures still count today.

## Reviewer notes

### Mechanism

Unverified code. Function 0xb0d42510(uint8,bytes32,bytes32) builds an EIP-712 digest (domain typehash, the contract's chain id and address), calls the ecrecover precompile with all remaining gas, and compares the result with the owner read from slot 0; a mismatch reverts with Invalid signature. On a match it runs the open-trading code: it requires that trading is not yet enabled (flag in slot 16), sets the Uniswap V2 router, creates the pair and adds liquidity. Function 0x293230b8() runs the same open-trading code when the caller is the owner (Ownable check on msg.sender). At the block the owner is 0x442d...b144, an EOA with an EIP-7702 delegation and nonce 224; the pair is unset and a simulated owner call to 0x293230b8 succeeds, so trading has not been opened. Under EIP-8151 an owner whose account has real code no longer recovers, so only the signed path is lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery call passes GAS (all remaining gas) to the precompile.
- Ruled out: a stored-key notice (rotate before migrating): the owner keeps the same act by a direct call (0x293230b8), so the signed function is a shortcut; transferOwnership also exists.
- Ruled out: the one other address running this code is not this card's; the dossier names no copy address.
- Ruled out: no replay or real recovery is recorded for this code, and no call reached this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
