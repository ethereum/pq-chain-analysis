---
id: contract-15b9c475-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  code: bytecode
  code_url: https://etherscan.io/address/0x15b9c47524d3211772ce47b85f350787b2f13c1a#code
  copies: 2
  family: 0ee7a23171e990605255f08cf0838c34
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly, not permit, once the account holding the pool's shares takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  has: 6001600160a01b03811615801590611e1c5750886001600160a01b0316816001600160a01b0316145b611e6d57
  says: the recovered address must be non-zero and equal to the owner argument, else permit reverts INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-code
  bytecode: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  has: 5b6000610d6b338484612a6e56
  says: approve passes the caller as owner straight to the internal approve, with no signature
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: no-upgrade
  selector: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: slot7-gate
  bytecode: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  has: 5b6007546001600160a01b03163314610e6a57600080fd
  says: selector 0x47c10225 runs only for the address stored in slot 7
  for:
  - notes
- id: tokens0
  call: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: token0()(address)
  is: '0x89ae8667d920dff37cdc8a0d5520ec26ef673fa9'
  says: the pool's first token
  for:
  - notes
- id: tokens1
  call: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: reserves
  call: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 10000000000000501253132833
  - 1000
  - 1743067655
  says: the pool holds 1e25 units of its first token and 1,000 wei of WETH; its reserves last changed at timestamp
    1743067655 (2025-03-27)
  for:
  - what
- id: supply
  call: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: totalSupply()(uint256)
  is: 100000000000000000000
  says: 100 pool shares exist
  for:
  - what
- id: locked-min
  call: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: 1,000 units of shares are locked at the zero address
  for:
  - what
- id: slot7
  storage: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  slot: '0x7'
  is: '0x000000000000000000000000608582dce48cb4d2b39ab143845cdc678d456f03'
  says: slot 7 holds 0x608582dce48cb4d2b39ab143845cdc678d456f03, the address that may call initialize and 0x47c10225
  for:
  - what
- id: holder7
  call: '0x15b9c47524d3211772ce47b85f350787b2f13c1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x608582dce48cb4d2b39ab143845cdc678d456f03'
  is: 99999999999999999000
  says: the address in slot 7 holds every share beyond the 1,000 locked units
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15b9c475, the row's refuter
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
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. Supply beyond
    the minimum sits with the pool''s controlling address; whose empty. Refuter agreed.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to return the owner, approve direct, no 1271 selector; supply beyond the minimum sits with the slot-7 address, as stated"
  claims: "1438662833dc6a1136f8a623d5798289df878845b170c4b092b0792e055f90db"
related: []
---

## What happens

This WETH pool's shares, apart from 1,000 locked units, all belong to the address that runs it; its reserves last changed in March 2025. Permit takes only an ECDSA signature from the holder, so a holder whose account takes real code loses it; approve and EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x15b9c47524d3211772ce47b85f350787b2f13c1a#code) reverts with INVALID_SIGNATURE unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0x15b9c47524d3211772ce47b85f350787b2f13c1a#code) takes no signature: a holder calls it from its own account.

## Reviewer notes

### Mechanism

Unverified bytecode of a modified Uniswap V2 style pool (name() returns the constant "Uniswap V2"; one revert string says Pancake). permit (0xd505accf) checks the deadline (EXPIRED), builds the EIP-712 digest from 0x1901, the stored DOMAIN_SEPARATOR (slot 3), the standard PERMIT_TYPEHASH, owner, spender, value, nonces[owner]++ and deadline, calls the recovery with all remaining gas (offset 0x1dd4 GAS STATICCALL), then requires the result to be non-zero and equal to the owner argument (offsets 0x1df4-0x1e20), else reverts INVALID_SIGNATURE; on success it runs the internal approve (0x2a6e). approve (0x095ea7b3) calls the same internal approve with the caller as owner and no signature. The code has no ERC-1271 call. Beside the standard pair functions, the code has functions gated on the address in slot 7 (initialize(address,address,address,uint256,uint256) and selector 0x47c10225, which sends the pool's token balances to that caller and resyncs reserves), and swap pays some outputs to that address; none of them touches the permit path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a proxy or upgrade: the code has no upgradeTo and no DELEGATECALL opcode, so the permit cannot change; a notice needs no change.
- Ruled out: a fixed gas amount: the recovery gets all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: not in use: the pool is initialized (token0 and token1 set) and 100 shares exist, of which 1,000 units sit at the zero address and the rest at the address in slot 7; it had no calls in the 90 days to the block, so the card states the dormancy.
- Ruled out: other copies: one more address runs this code; it has its own holders and is not this card.
- Ruled out: a sweep: selector 0x47c10225 lets the address in slot 7 take the pool's tokens without a signature; it does not touch permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
