---
id: spaceport-e1e8f7c0-sender-gas-limits
format: 2
title: SpacePort onboardings sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Tight gas limits run out under EIP-8151; the recovery gets all remaining gas, so the sender's limit
  decides.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  name: SpacePort
  code: verified
  code_url: https://etherscan.io/address/0xe1e8f7c0f15e8d5f9f09023695368981b27d7357#code
  copies: 2
  family: 1b4dd5e3bda2fdc3e623d6eca986164c
value:
  usd: 0
  basis: held
activity:
  txs_90d: 669
impact: liveness
action: Have basket inviters re-estimate onboarding gas limits under EIP-8151; real onboardings ran out of gas at
  limits set before it.
evidence_level: executed
checks:
- id: access
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: src/SpacePort.sol
  lines:
  - 274
  - 277
  has: if (msg.sender != c.inviter &&
  says: only the basket's inviter, the space owner or its management proxy may onboard
  for:
  - action
  - what
- id: recover
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: src/SpacePort.sol
  line: 646
  has: address signer = ECDSA.recover(digest, signature);
  says: onboardExistingUrbitID recovers the signer of the onboarding message
  for:
  - evidence-1
  - what
- id: match
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: src/SpacePort.sol
  lines:
  - 647
  - 649
  has: bool ok = (signer == i_azimuth.getOwner(existingUrbitId)) ||
  says: the signer must be the Urbit ID's Azimuth owner or management proxy
  for:
  - evidence-1
  - what
- id: pay
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: src/SpacePort.sol
  line: 660
  has: IERC20(i_urbitToken).safeTransfer(recipient, INVITE_PRICE);
  says: the recipient is then paid INVITE_PRICE (1 URBIT) from escrow
  for:
  - evidence-1
- id: ecr
  source: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: tx1
  tx: '0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c'
  to: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  ok: true
  says: a real onboarding sent directly to this address succeeded
  for:
  - evidence-2
  - what
- id: inviter1
  call: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  fn: getBasket(bytes32,uint32)(address,uint256,uint32,uint32,uint256,bool)
  args:
  - '0xbbe78b7e6557d83848f6d9f5aaf3396f72b0cf488f00e5bb01784b4f4a1ddba4'
  - 0
  is:
  - '0x59f4fc42410fb183126d0448f2ea861a05916e1b'
  - 0
  - 0
  - 1
  - 0
  - true
  says: the first transaction's sender is the inviter of that space's basket 0
  for:
  - action
  - evidence-2
- id: r1-today
  replay: '0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c'
  run: today
  ok: true
  says: replayed today it reproduces its receipt (148,921 gas)
  for:
  - evidence-2
  - what
- id: r1-8151
  replay: '0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 159,788 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0x201595ead92246e1a40c01c20bc805ca730321bfce2c30d1f76a50ab4bce8ffa'
  to: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  ok: true
  says: another real onboarding sent directly to this address succeeded
  for:
  - evidence-3
  - what
- id: inviter2
  call: '0xe1e8f7c0f15e8d5f9f09023695368981b27d7357'
  fn: getBasket(bytes32,uint32)(address,uint256,uint32,uint32,uint256,bool)
  args:
  - '0x62a3276b988e9d9c73324fe89a3d63f1e36d04a4bd02b22eb326d2af0243c8b7'
  - 0
  is:
  - '0x504fc9344b9bbf7a91c2bf1a277602b5fd2a210f'
  - 0
  - 39
  - 90
  - '39000000000000000000'
  - true
  says: the second sender is the inviter of a basket with 39 invites and 39 URBIT escrow left
  for:
  - action
  - evidence-3
- id: r2-today
  replay: '0x201595ead92246e1a40c01c20bc805ca730321bfce2c30d1f76a50ab4bce8ffa'
  run: today
  ok: true
  says: replayed today it reproduces its receipt (136,633 gas)
  for:
  - evidence-3
  - what
- id: r2-8151
  replay: '0x201595ead92246e1a40c01c20bc805ca730321bfce2c30d1f76a50ab4bce8ffa'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 142,144 limit
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e1e8f7c0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SpacePort: onboardExistingUrbitID calls ecrecover with all remaining gas; two real onboardings (limits
    159,788 and 142,144, signers without code) run out of gas under EIP-8151 at their senders'' limits. LOW PQ-18,
    kept a candidate (no eip8151_more_gas replay). Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both onboarding replays run out of gas at their own limits under EIP-8151 in the dossier; the recovery fixes no gas amount"
  claims: "c698a9a002b87f1af0a6c9417a67237ea3e40b249367421473fe7539448d9022"
related: []
---

## What happens

SpacePort adds an existing Urbit ID to a space when the basket's inviter sends the ID owner's signature; it recovers the signer with ecrecover given all remaining gas. Under EIP-8151 real onboardings run out of gas at the tight limits their senders set.

## Evidence

- [onboardExistingUrbitID](https://etherscan.io/address/0xe1e8f7c0f15e8d5f9f09023695368981b27d7357#code) recovers the owner's signature with ecrecover, no gas amount set in code, then pays 1 URBIT.
- [A real onboarding](https://etherscan.io/tx/0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c) sent by its basket's inviter runs out of gas when replayed under EIP-8151.
- [Another onboarding](https://etherscan.io/tx/0x201595ead92246e1a40c01c20bc805ca730321bfce2c30d1f76a50ab4bce8ffa), sent by the inviter of a basket that still has 39 invites, also runs out of gas under EIP-8151.

## Reviewer notes

### Mechanism

onboardExistingUrbitID (SpacePort.sol 607-669) may be sent only by the basket's inviter or the space owner or its management proxy (274-277). It builds the Onboard digest, recovers the signer with OpenZeppelin ECDSA.recover (646), a plain ecrecover given all remaining gas (ECDSA.sol 148), requires it to be the Urbit ID's Azimuth owner or management proxy (647-649), then pays the recipient 1 URBIT from the basket's escrow (660). Both replayed transactions call this address directly (selector 0x2ed2c5c6), each with one recovery; the other steps are Azimuth reads and the URBIT transfer, which check no signer. 0xad6c...e3c (block 26,374,384): sender 0x59f4...6e1b, inviter of basket 0 of space 0xbbe7...dba4; limit 159,788, used 148,921 today; under EIP-8151 it runs out of gas at its limit. 0x2015...8ffa (block 26,343,415): sender 0x504f...210f, inviter of basket 0 of space 0x62a3...c8b7; limit 142,144, used 136,633; runs out of gas under EIP-8151. Both senders are accounts without code. At the block the address was called in 669 transactions over 90 days; basket 0 of 0x62a3...c8b7 has 39 invites and 39 URBIT escrow left, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: ECDSA.sol line 148 is a plain ecrecover with no gas argument, and the call to the library is internal.
- Ruled out: a bundled step that checks the same signer: both transactions call this address directly and recover one signature; the other calls are Azimuth reads and the URBIT transfer.
- Ruled out: a closed path: the space 0x62a3...c8b7 is not destroyed and its basket 0 still has 39 invites at the block; its inviter 0x504f...210f has sent 51 transactions.
- Ruled out: the signer migration effect (the eip8151_signer_code run of 0xad6c...e3c reverts): an Urbit ID owner whose account takes real code is no longer recovered; that is a separate notice row on this address, not folded here.
- Ruled out: copies: the study counts 2 addresses with this code; the dossier names no other copy, so this card covers this address only.

### Questions

- No replay with more gas (eip8151_more_gas) of 0xad6c4f6ddb160e3abf20a8a906d6ab40bf4674b1d61188beecd8d5e4b868db3c or 0x201595ead92246e1a40c01c20bc805ca730321bfce2c30d1f76a50ab4bce8ffa is in the dossier: does either pass under EIP-8151 with 300,000 more gas, and how much more gas does it use? Until then the claim that a higher limit fixes it rests on the code forwarding all gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
