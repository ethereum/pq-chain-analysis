---
id: contract-01053627-signed-shortcut-lost
format: 2
title: VBIT-LP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  code: bytecode
  code_url: https://etherscan.io/address/0x0105362708a24f0591b07bdeb72dfa709a27177a#code
  copies: 18
  family: 4388e93135fd8bab89d08c52168f8433
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell liquidity providers to call approve directly, not sign permits, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sig
  call: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNATURE
  says: permit with a signature that does not recover to the named holder reverts with INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  has: 6001600160a01b038116158015906117565750886001600160a01b0316816001600160a01b0316145b6117a757
  says: after the recovery the code requires the recovered address to be non-zero and equal to the owner argument,
    else it reverts INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve
  call: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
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
- id: no-1271
  bytecode: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: tokens0
  call: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: token0()(address)
  is: '0x4a220e6096b25eadb88358cb44068a3248254675'
  says: the pool's first token is QNT (Quant)
  for:
  - what
  - whose
- id: tokens1
  call: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: token1()(address)
  is: '0xb8366948b4a3f07bcbf14eb1739daa42a26b07c4'
  says: the pool's second token is VBIT (VALOBIT)
  for:
  - what
  - whose
- id: reserves
  call: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 846960151724726
  - 1311426881022794193176595
  - 1790735171
  says: the pool holds reserves of both tokens, owed to the holders of its shares
  for:
  - whose
- id: no-1271-legacy
  bytecode: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: no-proxy
  storage: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: locked-min
  call: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: 1,000 units of shares are locked at the zero address
  for:
  - notes
- id: supply
  call: '0x0105362708a24f0591b07bdeb72dfa709a27177a'
  fn: totalSupply()(uint256)
  is: 32977264895682297927
  says: about 33 pool shares exist, held by liquidity providers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01053627, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style pair (QNT/VBIT, VBIT-LP): permit by ECDSA only; approve works directly.
    INFORMATIONAL PQ-19 notice, not LOW. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNATURE on a non-holder signature (eth_call) and requires recovered == owner (bytecode); approve from a holder returns true with no signature; QNT/VBIT tokens"
  claims: "c054e06964d676d316a195bcdf1c1933985029b8f36f674694df11caa04e9d69"
related: []
---

## What happens

This QNT and VBIT pool token lets a holder approve a spender directly or by a signed permit. Permit accepts only an ECDSA signature that recovers to the holder, so a holder whose account takes real code loses it; approve and EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x0105362708a24f0591b07bdeb72dfa709a27177a#code) reverts with INVALID_SIGNATURE unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0x0105362708a24f0591b07bdeb72dfa709a27177a#code) takes no signature: a holder calls it from its own account.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 style pair (Pancake revert strings). permit (0xd505accf) checks the deadline (EXPIRED), builds the EIP-712 digest (0x1901, DOMAIN_SEPARATOR, PERMIT_TYPEHASH, owner, spender, value, nonces[owner]++, deadline), calls the ecrecover precompile with all gas (offset 0x170e GAS STATICCALL), then requires the result to be non-zero and equal to the owner argument (offsets 0x172e-0x1755), else reverts INVALID_SIGNATURE; on success it calls the internal approve. approve (0x095ea7b3) sets the caller's own allowance without a signature. The code has no ERC-1271 call and no other ecrecover. Nothing is locked: a holder whose account takes real code keeps approve and transfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a proxy or upgrade: the code has no upgradeTo and the EIP-1967 implementation slot is empty, so the permit cannot be changed; it needs no change for a notice.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: not in use: the pool has a supply of about 33 shares beyond the 1,000 units locked at the zero address, and reserves of both tokens.
- Ruled out: other copies: 17 more addresses run this code (pairs of factory 0x7442e27e913d83ccb73c86801b4c02c7ce6afada, which lists 18 pairs); each has its own holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
