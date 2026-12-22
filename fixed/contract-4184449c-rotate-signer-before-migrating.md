---
id: contract-4184449c-rotate-signer-before-migrating
format: 2
title: Wallet clone stops accepting its account key once that key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a key holder moves its account to real code; the wallet can replace its keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  code: decompiled
  code_url: code/0x75238ded1175fcd6c19d105da6537222020ea51b7c25556392977a9e173bab30.sol
  proxy_of: '0x30e3da29d03702ef45d2765feaa6e98b89195241'
  copies: 24
  family: a45132c25f1e0e091ad74a844dfddac5
  upgradeable: 'no'
value:
  usd: 70678
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the account key through the wallet's own key setter before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  has: 7330e3da29d03702ef45d2765feaa6e98b891952415af4
  says: the address is a minimal clone delegating to 0x30e3da29d03702ef45d2765feaa6e98b89195241
  for:
  - what
- id: ecrecover
  bytecode: '0x30e3da29d03702ef45d2765feaa6e98b89195241'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: slot1
  storage: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  slot: '0x1'
  is: '0x000000000000000000000000cf07452f7166027eb22d35367e15e9ee215f4894'
  says: the first stored key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot2
  storage: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  slot: '0x2'
  is: '0x0000000000000000000000005f92a10520292a5c4f3ecbd627d6b53c32c49fcd'
  says: the second stored key
  for:
  - evidence-1
  - what
- id: code-k1
  code: '0xcf07452f7166027eb22d35367e15e9ee215f4894'
  is: empty
  says: the first key has no code
  for:
  - notes
- id: code-k2
  code: '0x5f92a10520292a5c4f3ecbd627d6b53c32c49fcd'
  is: empty
  says: the second key has no code
  for:
  - notes
- id: setter-other
  call: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  data: '0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '!wallet'
  says: any caller but the wallet is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-self
  call: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  data: '0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  is: 0x
  says: the wallet itself may call it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-writes
  bytecode: '0x30e3da29d03702ef45d2765feaa6e98b89195241'
  has: 6001805473ffffffffffffffffffffffffffffffffffffffff8481167fffffffffffffffffffffffff0000000000000000000000000000000000000000928316811790935560028054918516919092168117909155
  says: after the self-call guard, the function writes new addresses to slots 1 and 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayer
  call: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  data: '0xacf854fc000000000000000000000000e2a0313854bc3ec0bb2ef4b725e60665213cba15'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account that sent the 2024 transaction is in the wallet's relayer map
  for:
  - what
- id: tx
  tx: '0x789dfb890a4e26d10e31a8c0b17e2d7f3c255d1dbef30ebbd4147ed6ae5b617f'
  to: '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  ok: true
  says: a relayed transaction to this wallet succeeded
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4184449cd85cdfd4836fd282214174850d5fca9c'
  is: 39166320000000000000
  says: the wallet holds 39.17 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4184449c, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified wallet (24 copies): the claim of a key fixed in code is wrong: selector 0x72494bd6, callable
    only by the wallet itself, rewrites both stored keys. Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL.
    Candidate (decompiled reading), with questions on the signed relay and the second key; whose not shown. Refuter
    agreed with no objection.'
related: []
---

## What happens

This wallet clone holds 39.17 ETH and checks signatures with ecrecover against two stored keys; a listed relayer submits them. A key whose account takes real code stops counting (an EIP-7702 delegation still counts); a function only the wallet itself may call rewrites both keys.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x30e3da29d03702ef45d2765feaa6e98b89195241#code) calls ecrecover and stores two keys; selector 0x72494bd6 rewrites both and refuses any caller but the wallet.
- [A relayed transaction](https://etherscan.io/tx/0x789dfb890a4e26d10e31a8c0b17e2d7f3c255d1dbef30ebbd4147ed6ae5b617f) to this wallet succeeded in 2024.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x30e3da29d03702ef45d2765feaa6e98b89195241 (unverified). Storage slot 1 holds 0xcf07452f7166027eb22d35367e15e9ee215f4894 and slot 2 0x5f92a10520292a5c4f3ecbd627d6b53c32c49fcd (the decompiler names them accountKey and backupKey); both have no code and nonce 0. The relayed function 0x4867ba15 requires msg.sender to be in the wallet's relayer map ("!key"), and the code recovers signers through the ecrecover precompile with all remaining gas (GAS STATICCALL to address 1). The study's table shows the 2024 transaction recovered 0xcf07..., the slot-1 key. Selector 0x72494bd6 decodes its arguments, requires msg.sender == address(this) ("!wallet"), and writes slot 1 and slot 2; setDestination and transferEth use the same self-call guard, so the wallet's own signed calls are how these run. Under EIP-8151 ecrecover returns nothing for a key whose account has real code, so the signed path stops accepting it.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: the old claim that the key is fixed in code: selector 0x72494bd6, callable only by the wallet itself, rewrites both stored keys.
- Ruled out: a fixed gas amount for ecrecover: the precompile call forwards all remaining gas.
- Ruled out: that this card speaks for the other 23 clones of this code: each has its own keys and balance.

### Questions

- Can the relayed signed function 0x4867ba15 call the wallet itself (destination = the wallet), so that a signed batch reaches the key setter 0x72494bd6? Bytecode not verified.
- Does the slot-2 key (backupKey) also authorise spends, or only the slot-1 key? If only slot 1, the wallet locks when that key moves to real code without first being replaced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
