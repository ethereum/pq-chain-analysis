---
id: contract-e271711e-rotate-signer-before-migrating
format: 2
title: Deposit pool stops accepting attested calls if its attestor key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the owner can set a new one first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe271711e126077f393330bd2b520fc8c19596d2c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe271711e126077f393330bd2b520fc8c19596d2c#code
  proxy_of: "0x613dd6d1f1179a01464b1410dbf647319670dfae"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd820bb6fe07f3207cdd23d8f84f871d2f899cf6e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new attestor with setAttestor before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xe271711e126077f393330bd2b520fc8c19596d2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000613dd6d1f1179a01464b1410dbf647319670dfae'
  says: the EIP-1967 slot names the logic 0x613dd6d1
  for:
  - what
- id: signer
  call: '0xe271711e126077f393330bd2b520fc8c19596d2c'
  fn: attestor()(address)
  is: '0xd820bb6fe07f3207cdd23d8f84f871d2f899cf6e'
  says: the contract stores one attestor, 0xd820...cf6e
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0xd820bb6fe07f3207cdd23d8f84f871d2f899cf6e'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0x613dd6d1f1179a01464b1410dbf647319670dfae'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L6634
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: set-who
  call: '0xe271711e126077f393330bd2b520fc8c19596d2c'
  fn: setAttestor(address)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xd820bb6fe07f3207cdd23d8f84f871d2f899cf6e'
  is: []
  says: the owner can replace the key with setAttestor
  for:
  - justification
  - action
  - evidence-2
- id: set-other
  call: '0xe271711e126077f393330bd2b520fc8c19596d2c'
  fn: setAttestor(address)()
  args: *id001
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: claim-entry
  bytecode: '0x613dd6d1f1179a01464b1410dbf647319670dfae'
  has: 638b3cb555
  says: the logic has the attested claim entry 0x8b3cb555
  for:
  - notes
- id: upgrade-fn
  selector: '0x613dd6d1f1179a01464b1410dbf647319670dfae'
  fn: upgradeToAndCall(address,bytes)
  says: the logic has an upgrade entry, upgradeToAndCall
  for:
  - upgradeable
- id: upgrade-gate
  call: '0xe271711e126077f393330bd2b520fc8c19596d2c'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x613dd6d1f1179a01464b1410dbf647319670dfae'
  - 0x
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: a stranger's upgrade call is refused
  for:
  - upgradeable
- id: upgrade-owner
  call: '0xe271711e126077f393330bd2b520fc8c19596d2c'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x613dd6d1f1179a01464b1410dbf647319670dfae'
  - 0x
  from: '0xd820bb6fe07f3207cdd23d8f84f871d2f899cf6e'
  is: []
  says: the owner's upgrade call completes
  for:
  - upgradeable
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim entry named from the decompiled logic (same logic as 0x1bb7ec07); owner-gated upgrade probed; card matches."
  claims: "f53e3084b48175cb31e871f81686bca6939272d8ddcd6b8f9d6a1a85fc8cb52d"
related: []
---

## What happens

This pool (with deposit, isCurator and totalLiabilities) trusts one stored attestor key, its owner's own account, recovered with ECDSA. If that key's account takes real code, the calls it signs stop until the owner sets another key. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0x613dd6d1f1179a01464b1410dbf647319670dfae#code) compares an ecrecover result with the stored attestor 0xd820...cf6e, with no ERC-1271 path.
- The owner 0xd820...cf6e can replace the key on the [contract](https://etherscan.io/address/0xe271711e126077f393330bd2b520fc8c19596d2c#code); others are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0x613dd6d1. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is attestor (0xd820...cf6e). The logic has no isValidSignature call. The attestor signs an attested claim entry, selector 0x8b3cb555: it takes a payload, a recipient and a deadline, reverts AttestationExpired once the deadline passes, rejects payloads whose version byte is not 0x01, records the claim in a used map and pays out, guarded by TransferFailed. The ecrecover sits in a helper reached only by dynamic jumps, so static reachability does not pin it; the comparison with the attestor comes from the #524 sweep. This logic is byte-for-byte the same as 0x1bb7ec07 (the logic of 0x97ff750c768c8f1cbc6839b0c59e31c2ae35fe6b) except its embedded self-address. No signed transaction was found to trace in the 20,000 blocks before the block. The logic is upgradeable: upgradeToAndCall answers only the owner. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x613dd6d1f1179a01464b1410dbf647319670dfae
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xd820bb6fe07f3207cdd23d8f84f871d2f899cf6e
- Sourcify/Blockscout for 0xe271711e126077f393330bd2b520fc8c19596d2c: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x613dd6d1f1179a01464b1410dbf647319670dfae: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; attestor 0xd820...cf6e has no code.
- upgradeToAndCall probes at block 26,590,000: a stranger's call reverts OwnableUnauthorizedAccount(0x...beef); the owner's call, re-targeting the present logic, completes.
- Disassembled the logic: the attested claim entry 0x8b3cb555 carries the AttestationExpired, InvalidClaim and TransferFailed errors, a version-byte check and a used map; the ecrecover helper is reached only by dynamic jumps. The logic differs from 0x1bb7ec07 only at the embedded self-address.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 192).
- 2026-12-10: confirmed on a second reading; named the attested claim entry from the decompiled logic and read the owner-gated upgrade path, probed at block 26590000 (task #849).
