---
id: batchcallandsponsor-ef3a96ec-7702-own-key-only
format: 2
title: Account's funds lock if it takes its BatchCallAndSponsor logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  name: BatchCallAndSponsor
  code: verified
  code_url: https://etherscan.io/address/0x79cd70284ed78fc78e459bdff06a06177f7375d9#code
  copies: 1130
  family: '0x4c209d7e0942a85d135b2a1799fde8927d1f3030fd2b497b15891db2445c3130'
value:
  usd: 1644
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: funds-locked
action: Tell BatchCallAndSponsor holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  is: delegation
  target: '0x79cd70284ed78fc78e459bdff06a06177f7375d9'
  says: the account's code is an EIP-7702 delegation to the verified BatchCallAndSponsor logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  is: 2
  says: 'the account has nonce 2: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  is: '910779184189795264'
  says: the account holds 0.91 ETH
  for:
  - evidence-3
- id: name
  source: '0x79cd70284ed78fc78e459bdff06a06177f7375d9'
  file: src/BatchCallAndSponsor.sol
  line: 34
  has: contract BatchCallAndSponsor {
  says: the verified logic is BatchCallAndSponsor
  for:
  - action
  - name
  - what
- id: sponsor
  source: '0x79cd70284ed78fc78e459bdff06a06177f7375d9'
  file: src/BatchCallAndSponsor.sol
  line: 77
  has: require(sponsor == address(0) || msg.sender == sponsor, "Invalid sponsor");
  says: a signed batch is sent by the sponsor it names, or by anyone when that is zero
  for:
  - what
- id: rec
  source: '0x79cd70284ed78fc78e459bdff06a06177f7375d9'
  file: src/BatchCallAndSponsor.sol
  line: 82
  has: address recovered = ECDSA.recover(digest, signature);
  says: the signed batch recovers its signer with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0x79cd70284ed78fc78e459bdff06a06177f7375d9'
  file: src/BatchCallAndSponsor.sol
  line: 83
  has: require(recovered == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: self
  source: '0x79cd70284ed78fc78e459bdff06a06177f7375d9'
  file: src/BatchCallAndSponsor.sol
  line: 95
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch runs only for the account itself
  for:
  - action
  - evidence-2
  - what
  - whose
- id: no1271
  selector: '0x79cd70284ed78fc78e459bdff06a06177f7375d9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - what
- id: nosp
  call: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  data: '0x5e8686b400000000000000000000000000000000000000000000000000000000000000600000000000000000000000002b0194cf14a743df0f07e7c590cf26b6722bd85a000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000002b0194cf14a743df0f07e7c590cf26b6722bd85a000000000000000000000000000000000000000000000000000000000a743a06000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abc7f722815fa93020b1cbb250c9411b5b2b6a339dabe4dbb344d17a96eb0e274e58af80fde532fa580cca4313a9891bd333798e4857e0a16be74cbb3a57fb221c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid sponsor
  says: a signed batch sent by a caller other than its named sponsor reverts
  for:
  - what
- id: badsig
  call: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  data: '0x5e8686b400000000000000000000000000000000000000000000000000000000000000600000000000000000000000002b0194cf14a743df0f07e7c590cf26b6722bd85a000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb0000000000000000000000002b0194cf14a743df0f07e7c590cf26b6722bd85a000000000000000000000000000000000000000000000000000000000a743a06000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abc7f722815fa93020b1cbb250c9411b5b2b6a339dabe4dbb344d17a96eb0e274e58af80fde532fa580cca4313a9891bd333798e4857e0a16be74cbb3a57fb221c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2b0194cf14a743df0f07e7c590cf26b6722bd85a'
  reverts_with: Invalid signature
  says: a used signature, sent again by its sponsor, recovers another address and reverts
  for:
  - evidence-1
  - what
- id: selfno
  call: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2b0194cf14a743df0f07e7c590cf26b6722bd85a'
  reverts_with: Invalid authority
  says: the unsigned batch reverts for a caller other than the account
  for:
  - evidence-2
  - what
- id: selfok
  call: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - evidence-2
- id: btx
  tx: '0x29e21a8f2588a501c70c95b33f90dfae9a778078250037de706d3d27e9cfb357'
  to: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  ok: true
  says: a sponsor's signed batch on the account succeeded
  for:
  - evidence-3
- id: blog
  logs: '0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e'
  topic: '0x280bb3599696acbf79fb8ffcde81a57337b52500f789600fbb1cff9b4cbaba39'
  from: 26373374
  to: 26373374
  count: 1
  says: in that block the account logged one BatchExecuted
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ef3a96ec, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on BatchCallAndSponsor v2 (0x79cd...75d9; 1,131 addresses): a signed batch
    runs only if ECDSA recovers the account itself (sent by the named sponsor or anyone), an unsigned one only on
    a self-call; no ERC-1271, no stored key. As real code the account could not move its funds (replay with the
    logic as real code reverts). 0.91 ETH here. LOW -> INFORMATIONAL PQ-20, funds-locked, users. Refuter agreed
    with no objection.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1,130, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "149b8e976d4bd068c85f678d34fa30d824754f38f4f52c07336ffe4a64f1b6b8"
related: []
---

## What happens

This account runs BatchCallAndSponsor through an EIP-7702 delegation, which keeps working. A batch runs only on a signature recovering to the account, sent by its named sponsor or, if none, anyone; or when the account calls itself. As real code it could neither sign nor send, so its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x79cd70284ed78fc78e459bdff06a06177f7375d9#code) runs a signed batch only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x79cd70284ed78fc78e459bdff06a06177f7375d9#code) runs only when the caller is the account itself.
- The [account](https://etherscan.io/address/0xef3a96ec7d730eb38adc09b1ba33f2f91fbf996e) holds 0.91 ETH and [ran a sponsored batch](https://etherscan.io/tx/0x29e21a8f2588a501c70c95b33f90dfae9a778078250037de706d3d27e9cfb357).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 2) whose code is the EIP-7702 indicator to BatchCallAndSponsor 0x79cd70284ed78fc78e459bdff06a06177f7375d9 (verified, no owner, no upgrade path; version 2 with an EIP-712 digest). execute(calls, sponsor, signature) (lines 76-86) requires msg.sender to be the named sponsor unless the sponsor is zero, builds the digest over the implementation, sponsor, the storage nonce (9 at the block) and the calls, and requires ECDSA.recover of it to equal address(this). execute(calls) (lines 94-97) requires msg.sender == address(this): the account's own transaction. Fallback is a no-op that only rejects the v1 selector; receive accepts ETH. No stored key and no ERC-1271 stand beside the own key. Sponsor 0x2b0194cf14a743df0f07e7c590cf26b6722bd85a sent transaction 0x29e21a8f...b357, a signed batch on this account (a USDT transfer), which logged BatchExecuted. As a delegation the account keeps signing under EIP-8151; as real code the recovery returns nothing for it and EIP-3607 stops its own transactions, so neither path runs and the 0.91 ETH it holds stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,130 accounts delegate to this code.
- Ruled out: erc1271 or stored key: the logic keeps only a nonce in storage and has no isValidSignature selector; the signed batch compares the recovered address with address(this) only (line 83).
- Ruled out: direct path for another party: execute(calls) reverts 'Invalid authority' for any caller but the account; a signed batch with a stale signature reverts 'Invalid signature', and one from a caller other than its named sponsor reverts 'Invalid sponsor'.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, which gives the precompile no fixed gas amount; the family's replay 0xdc6aa24d...be19 (account 0x77389c65c2da72a7770a91abeaee3f2228b0a88b) succeeds under EIP-8151 and reverts only with the logic placed as real code; the tight-limit replay 0xab05783b...e350 also succeeds under EIP-8151, so no gas row.
- Ruled out: unused-implementation: a live EOA (nonce 2) holding 0.91 ETH, not the logic; the dossier counts 1,131 accounts with this code, of which 0xa71451db672fd7039f34aafca44e25ff91a23732 is the richest; EIP-7702 accounts get no per-copy rows.
- Ruled out: consistency: the filed card on another BatchCallAndSponsor delegate (0x05c40a5b..., logic 0xab77f99a...a4d2, version 1 with two fixed relayers) is the same notice; this version names a sponsor in the signature instead of fixed relayers.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1,131 -> 1,130, every account on the delegate at block 26,438,999 (#3670).
