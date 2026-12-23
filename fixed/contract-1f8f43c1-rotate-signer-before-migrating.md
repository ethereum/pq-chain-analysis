---
id: contract-1f8f43c1-rotate-signer-before-migrating
format: 2
title: IDO contract's signed contributions stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the owner can set a new one first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1f8f43c1b5a7dd250680869d06b586e14da47642"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1f8f43c1b5a7dd250680869d06b586e14da47642#code
  proxy_of: "0xafa366d1264f2bb93fd490e311e1b148d7286ed3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x290bb1075202dd647426f537b50a78335a24f791"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new IDO signer with its setter before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x1f8f43c1b5a7dd250680869d06b586e14da47642'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000afa366d1264f2bb93fd490e311e1b148d7286ed3'
  says: the EIP-1967 slot names the logic 0xafa366d1
  for:
  - what
- id: signer
  call: '0x1f8f43c1b5a7dd250680869d06b586e14da47642'
  data: '0x4a62c95e'
  is: '0x00000000000000000000000074f8dbd01143dc3b5ec4fa2cc1b9fdc777b85ab2'
  says: the contract stores one IDO signer, 0x74f8...5ab2
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x74f8dbd01143dc3b5ec4fa2cc1b9fdc777b85ab2'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0xafa366d1264f2bb93fd490e311e1b148d7286ed3'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L3323
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: signer-slot
  storage: '0x1f8f43c1b5a7dd250680869d06b586e14da47642'
  slot: '0x02'
  is: '0x00000000000000000000000074f8dbd01143dc3b5ec4fa2cc1b9fdc777b85ab2'
  says: slot 2, what the signed path compares against, holds the IDO signer 0x74f8...5ab2
  for:
  - what
  - evidence-1
- id: typehash-in-code
  bytecode: '0xafa366d1264f2bb93fd490e311e1b148d7286ed3'
  has: adb56f6cd662508a573dc80e7f0e3778bbe9c177ee48890d3ae5e1ba8cb2198c
  says: the contribution typehash is hashed in the signed contribution path
  for:
  - what
  - evidence-1
  - evidence-2
- id: contribute-arm
  bytecode: '0xafa366d1264f2bb93fd490e311e1b148d7286ed3'
  has: 630229a0ad14
  says: selector 0x0229a0ad, the signed contribution, is dispatched in the logic
  for:
  - what
  - evidence-1
- id: set-who
  call: '0x1f8f43c1b5a7dd250680869d06b586e14da47642'
  data: '0xb28bbe4a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0efb938d388f068a472fd15cf25b1bb93bcba053'
  is: 0x
  says: the owner can replace the key with 0xb28bbe4a
  for:
  - justification
  - action
  - evidence-3
- id: set-other
  call: '0x1f8f43c1b5a7dd250680869d06b586e14da47642'
  data: '0xb28bbe4a000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - action
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Node reads at the block settle it: signer in slot 2 has no code, the typehash and 0x0229a0ad dispatch are in the logic, the owner's setter succeeds and others revert."
  claims: "95632f1c70e8a061127e941e015dd853c7047e5260e35b42ffef67aaa36753ba"
related: []
---

## What happens

This USDT IDO contract (with tiers, contributions and a recipient) trusts one stored IDO signer key, recovered with ECDSA. If that key's account takes real code, the calls it signs stop until the owner sets another key. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xafa366d1264f2bb93fd490e311e1b148d7286ed3#code) compares an ecrecover result with the stored IDO signer 0x74f8...5ab2 (slot 2), with no ERC-1271 path.
- The signed [contribution](https://etherscan.io/address/0xafa366d1264f2bb93fd490e311e1b148d7286ed3#code) hashes a typehash over buyer, tier and amount; a wrong signer is refused.
- The owner 0x0efb...a053 can replace the key on the [contract](https://etherscan.io/address/0x1f8f43c1b5a7dd250680869d06b586e14da47642#code); others are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xafa366d1. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is IDO signer (0x74f8...5ab2, storage slot 2). The signed entry is selector 0x0229a0ad (seven calldata words: uint8 tier, uint256 quantity, uint256 amount, uint256 deadline, v, r, s). It checks the deadline first ("IDO authorization expired"), then hashes keccak256(abi.encode(typehash 0xadb56f6c...2198c, msg.sender, tier, quantity, amount, signerVersion())) where signerVersion() reads slot 3, recovers through the internal helper at 0x0e5a (real ecrecover), and reverts unless the recovered address equals slot 2 (what the signer getter 0x4a62c95e returns). On success it records the contribution (contributions[caller] += amount, tier totals), pulls USDT from the buyer to the recipient (slot 1) and emits its event. The logic has no isValidSignature call. No signed contribution was found among live calls in the 20,000 blocks before the block. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 1,059 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xafa366d1264f2bb93fd490e311e1b148d7286ed3
- EIP-1967 admin slot at block 26,590,000: 0x290bb1075202dd647426f537b50a78335a24f791
- Sourcify/Blockscout for 0x1f8f43c1b5a7dd250680869d06b586e14da47642: not verified
- Sourcify/Blockscout for 0xafa366d1264f2bb93fd490e311e1b148d7286ed3: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; IDO signer 0x74f8...5ab2 has no code.
- eth_getStorageAt(slot 2) at block 26,590,000: 0x74f8dbd01143dc3b5ec4fa2cc1b9fdc777b85ab2.
- Disassembly of the runtime bytecode: the dispatcher sends selector 0x0229a0ad to the contribution body, which checks the deadline, hashes the typehash 0xadb56f6c...2198c with the buyer, tier, quantity, amount and signerVersion, recovers through the internal helper with a real ecrecover staticcall, and compares with slot 2.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 145).
- 2026-12-10: read the signed contribution path from bytecode; confirmed by parithosh:01a25b36-9d47 (Zhipu (GLM)).
