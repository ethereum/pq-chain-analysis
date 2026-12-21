---
id: contract-16ce106d-signed-shortcut-lost
format: 2
title: Ponyswap DAI/WETH pool permit stops working for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves to real code, and that holder can still approve with a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  project: ponyswap
  code: bytecode
  code_url: https://etherscan.io/address/0x16ce106da98a88274d9b78cffb4b9fa01abbab37#code
  copies: 4
  family: 22819ad508fb6c3c9e8ae24d14a8b5e0
  upgradeable: 'no'
value:
  usd: 187
  whose: users
  basis: held
activity:
  txs_90d: 100
impact: liveness
action: Tell holders of the pool's tokens to use a direct approve call once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-cmp
  bytecode: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  has: 855afa1580156116ce573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117045750886001600160a01b0316816001600160a01b0316145b61175557
  says: the recovery forwards all gas, then requires a non-zero recovered address equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: revert-str
  bytecode: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  has: 506f6e79737761703a20494e56414c49445f5349474e4154555245
  says: 'the code reverts with ''Ponyswap: INVALID_SIGNATURE'' when the comparison fails'
  for:
  - evidence-1
  - what
- id: permit-type
  bytecode: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  has: 5065726d69742861646472657373206f776e6572
  says: the code holds the EIP-2612 Permit type string
  for:
  - what
- id: sel-permit
  selector: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x4de25b400dd2a97c4642eeb484fd050c62d348ca'
  is: true
  says: any account can call approve directly, without a signature
  for:
  - action
  - justification
  - what
- id: name
  call: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  fn: name()(string)
  is: Ponyswap V1
  says: the pool token names itself Ponyswap V1
  for:
  - project
  - what
- id: token0
  call: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the pool's first token is DAI
  for:
  - what
  - whose
- id: token1
  call: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  fn: token1()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the pool's second token is WETH
  for:
  - what
  - whose
- id: reserves
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  is: '93607994312885679425'
  says: the pool holds about 93.6 DAI of its liquidity providers' reserves
  for:
  - whose
- id: no-proxy
  storage: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x16ce106da98a88274d9b78cffb4b9fa01abbab37'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16ce106d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified Ponyswap V1 DAI/WETH pair whose LP permit accepts only an ECDSA signature from
    the owner named, beside a direct approve: INFORMATIONAL under PQ-19 (was LOW). Bytecode, so a candidate. Refuter
    agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover output to owner and reverts 'Ponyswap: INVALID_SIGNATURE' (bytecode checks pass); direct approve works; token0/token1 DAI/WETH; no ERC-1271 selector"
  claims: "1f1dffe35958a9c0c6506327f93bd964c1030c59056ad261d82a544178ba42bf"
related: []
---

## What happens

This Ponyswap DAI/WETH pool lets a holder of its pool tokens approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the permit; approve still works, and an EIP-7702 delegation keeps the permit working.

## Evidence

- The pool's [code](https://etherscan.io/address/0x16ce106da98a88274d9b78cffb4b9fa01abbab37#code): permit recovers the signer with ecrecover and reverts unless it equals the owner named in the call.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 pair fork (selectors swap, mint, burn, skim, sync, getReserves, permit; revert strings prefixed 'Ponyswap:'). permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest of Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline), calls the ecrecover precompile forwarding all gas (DUP6 GAS STATICCALL at 0x16bb), then requires recovered != 0 and recovered == owner (0x16dc-0x1703), else reverts 'Ponyswap: INVALID_SIGNATURE'. Under EIP-8151 an owner whose account has real code recovers nothing and permit reverts; approve(spender, value), callable by the holder directly, sets the same allowance. Nothing is locked: transfer and burn need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas (GAS right before STATICCALL), so EIP-8151 breaks nothing with nobody migrating.
- Ruled out: an ERC-1271 path for owners with code: the only check after the recovery is the equality with the owner and the revert.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: the three other addresses running this code are separate rows; this card is about this address alone, which held DAI and WETH reserves at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
