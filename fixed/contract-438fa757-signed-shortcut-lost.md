---
id: contract-438fa757-signed-shortcut-lost
format: 2
title: A fan's session key loses its signed payments once it has real code
status: confirmed
severity: INFORMATIONAL
justification: The key and the fan can still pay a site by a direct call; only the payment order that others submit stops.
category: migration-notice
pattern: PQ-19
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x438fa757def8840924c87322d25059ebe8fd465d'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/5af59d7e29d59ae735d31bbaaa5c360c85ed8a725949ddf96275b7f5f5c61ba1.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Have session keys with real code pay by a direct call, or call their own wallet first so that it can vouch.
evidence_level: bytecode
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a21d-4113-736b-bf6f-1d8aed7f446f, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The order recovers the fan's session key and a third-party sender can submit it; the key and fan pay directly, and the fan withdraws with code at its account, so the signer can vouch and the amended EIP-8151 covers the signed path."
  claims: "6caae31c4da848f5dfa7fb2038c8664bb3f0f0700778b8b52dfa1a1c5524b078"
- who: "skylenet:T-01a2a21d-4113-736b-bf6f-1d8aed7f446f, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the session key can call its own wallet first so its code vouches, then submit the order itself; the fan can also withdraw and pay directly at any time, so nothing is lost.'
related: []
checks:
- id: opened
  tx: '0x249311b494aa20d2d14db4e89d84e0246729e98a33ba7583c535acfca254ba69'
  to: '0x438fa757def8840924c87322d25059ebe8fd465d'
  ok: true
  says: a fan deposited ETH for a site and named a session key
  for:
  - what
  - evidence-1
  - whose
  - notes
- id: order
  call: '0x438fa757def8840924c87322d25059ebe8fd465d'
  data: '0xd2766d75000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006aaa9c79000000000000000000000000000000000000000000000000000000006aaaa83b000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000417ef5ee0688861db64212d14e3f79d6dd58563f35dffbb39ef9bebe7811988ade5bedf4ed370adea2b9742627107cc221a812d9c5a28f410e6695d90131e41d6a1c00000000000000000000000000000000000000000000000000000000000000'
  at: 25990400
  is: 0x
  from: '0x1111111111111111111111111111111111111122'
  override: &id001
    '0x438fa757def8840924c87322d25059ebe8fd465d':
      stateDiff:
        '0x4160cd38046b8b6b5dcb1ca7ba66184e81139f5286774c97591702ed4ea5cca5': '0x00000000000000000000000089a22c86411889141caac542fb65bb9e7460667f'
  says: with a test key as that fan's session key, a payment order it signed passes when a third-party sender submits it
  for:
  - what
  - evidence-2
  - notes
- id: altered
  call: '0x438fa757def8840924c87322d25059ebe8fd465d'
  data: '0xd2766d75000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006aaa9c79000000000000000000000000000000000000000000000000000000006aaaa83b000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000410ef5ee0688861db64212d14e3f79d6dd58563f35dffbb39ef9bebe7811988ade5bedf4ed370adea2b9742627107cc221a812d9c5a28f410e6695d90131e41d6a1c00000000000000000000000000000000000000000000000000000000000000'
  at: 25990400
  reverts_with: '0xea8e4eb5'
  from: '0x1111111111111111111111111111111111111122'
  override: *id001
  says: the same order with one digit of its signature changed is refused
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: digest
  call: '0x438fa757def8840924c87322d25059ebe8fd465d'
  data: '0x34028138000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006aaa9c79000000000000000000000000000000000000000000000000000000006aaaa83b'
  at: 25990400
  is: '0x50542b66806b23dea3301adcf3ef721bfb56001bda5ba9b18ee257e4060d2e43'
  says: the contract gives the digest that order signs
  for:
  - notes
- id: paid
  tx: '0x4c3a8ed334eb3eb1e4e2988ee32c8ebfa0436cef6c3df686b4f16d34e5ecd3e6'
  to: '0x438fa757def8840924c87322d25059ebe8fd465d'
  ok: true
  says: the session key paid the site by a direct call
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: direct-key
  call: '0x438fa757def8840924c87322d25059ebe8fd465d'
  data: '0x37709124000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000001'
  at: 25990400
  is: 0x
  from: '0x9c783238b8baa7eccde80513896841d8ac803104'
  says: a direct payment by the session key passes
  for:
  - what
  - justification
  - action
  - notes
- id: direct-fan
  call: '0x438fa757def8840924c87322d25059ebe8fd465d'
  data: '0x37709124000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000001'
  at: 25990400
  is: 0x
  from: '0xe57c9725e13326078d2e41f4d7df7719c8c465fe'
  says: a direct payment by the fan passes
  for:
  - what
  - justification
  - notes
- id: direct-other
  call: '0x438fa757def8840924c87322d25059ebe8fd465d'
  data: '0x37709124000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000000000000000000000000000000000e8d4a5100000000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000001'
  at: 25990400
  reverts_with: '0xea8e4eb5'
  from: '0x1111111111111111111111111111111111111122'
  says: the same payment by anyone else is refused
  for:
  - notes
- id: withdraw
  call: '0x438fa757def8840924c87322d25059ebe8fd465d'
  data: '0x09cae2c8000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe'
  at: 25990400
  is: 0x
  from: '0xe57c9725e13326078d2e41f4d7df7719c8c465fe'
  override:
    '0xe57c9725e13326078d2e41f4d7df7719c8c465fe':
      code: '0x00'
  says: with code at the fan, it can withdraw its balance while the session runs
  for:
  - what
  - justification
  - whose
  - notes
- id: no-1271
  bytecode: '0x438fa757def8840924c87322d25059ebe8fd465d'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: no-owner
  selector: '0x438fa757def8840924c87322d25059ebe8fd465d'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

A fan deposits ETH for one site and names a session key. That key pays the site by a direct call, or by a signed order a third party can submit. If the key's account takes real code, the signed order is refused unless its own code vouches. The key and the fan can still pay directly.

## Evidence

- [A fan](https://etherscan.io/tx/0x249311b494aa20d2d14db4e89d84e0246729e98a33ba7583c535acfca254ba69) deposited ETH here for a site and named a session key.
- The [decompiled contract](code/5af59d7e29d59ae735d31bbaaa5c360c85ed8a725949ddf96275b7f5f5c61ba1.sol) accepts a payment order signed by that key; run with a test key, it passes, and is refused with one digit changed.
- The [session key itself](https://etherscan.io/tx/0x4c3a8ed334eb3eb1e4e2988ee32c8ebfa0436cef6c3df686b4f16d34e5ecd3e6) has paid the site by a direct call, which needs no signature.

## Reviewer notes

### Mechanism

A balance per (fan, site): 0xc7c0ba05 deposits and names a session key, its expiry and its limits. pay(address,address,uint256,uint256,bytes32) (0x37709124) accepts the fan or the stored session key as caller. 0xd2766d75 takes the same payment as an EIP-712 order (digest by 0x34028138) from a third-party sender and compares the recovered address with the fan or the stored key; there is no ERC-1271 path. Not PQ-15: the fan can withdraw its balance (withdrawAll, 0x09cae2c8) at any time, also during a session, so a site that holds a signed order relies on nothing that the key's migration would take away. The signed order is a shortcut beside the direct call: PQ-19.

### Checks

- eth_getCode at block 26,680,000: 9,620 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x438fa757def8840924c87322d25059ebe8fd465d: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Every call in XATU's traces from the deployment to block 26,690,000: one deposit and three direct payments by the session key. No signed order was ever submitted.
- The order was run at block 25,990,400, in the open session, with only the stored session key replaced by a test key.
- Whose: the balance is the fan's until it is paid to the site.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4781, as a contract by the deployer of contract-dd1d54e4.
