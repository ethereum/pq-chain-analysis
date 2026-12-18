---
id: buenomembership-cd044192-sender-gas-limits
format: 2
title: Paid exports sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: 9 of 17 real exports sent here had limits 819 above the least that passes, below the 3,100 a cold
  recovery adds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  name: BuenoMembership
  code: verified
  code_url: https://etherscan.io/address/0xcd04419220bef347b409055ac4e9ad50ee1ad6d6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 325
  whose: operator
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Whoever builds export transactions (Bueno's page or buyers' wallets) should estimate gas under EIP-8151
  rules once it activates.
evidence_level: executed
checks:
- id: export
  source: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  file: contracts/Bueno.sol
  line: 36
  has: require(verify(hash, signature), "INVALID_SIGNATURE");
  says: an export needs the signer's signature
  for:
  - what
- id: verify
  source: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  file: contracts/Bueno.sol
  line: 64
  has: return signedHash.recover(signature) == signer;
  says: the recovered address must be the stored signer
  for:
  - evidence-3
  - what
- id: ecr
  source: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity ecrecover, with no fixed gas amount
  for:
  - action
  - evidence-3
- id: signer
  storage: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  slot: '0x3'
  is: '0x000000000000000000000000ad629ff98ebbe031da2670752acef39ab4d3cedc'
  says: the stored signer is 0xad629ff9
  for:
  - what
- id: signer-code
  code: '0xad629ff98ebbe031da2670752acef39ab4d3cedc'
  is: empty
  says: the signer has no code; it is recovered and cold in an export
  for:
  - justification
  - what
- id: s1
  code: '0x0b106c3b8f638e533ed71b13339de97014943fd9'
  is: empty
  says: the last tight buyer is a plain account that sets its own gas limit
  for:
  - action
- id: s2
  code: '0xa1f90ed84363d60ece328d87c6520d06c4614362'
  is: delegation
  says: another tight buyer is an EIP-7702 delegated account sending its own transactions
  for:
  - action
  - evidence-2
- id: r-today
  replay: '0x1e15536a75541aa4003a99066ade3029075d75a9c22476537bd430466204b595'
  run: today
  ok: true
  says: the export succeeds replayed as sent
  for:
  - evidence-1
  - what
- id: r-eip
  replay: '0x1e15536a75541aa4003a99066ade3029075d75a9c22476537bd430466204b595'
  run: eip8151
  ok: false
  says: under EIP-8151 the same export runs out of gas at its limit of 60,240
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'a successful recovery reads the recovered account''s code: 3,100 more gas when that account is cold, 200
    when warm'
  for:
  - justification
  - what
- id: t1
  tx: '0xe60ada50578aa333da3101136897bb514b11cb97ac9ff145402d01bb0c7d2712'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0x31a49533, limit 60,228, least that passes 59,409 (eth_call bisect at the block before)
  for:
  - justification
  - what
- id: t2
  tx: '0x4f5010846f096eea8a7ab91b79f9e4179bf4f6908b7a72b757d7020ddcbf9b18'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0xca429ea5, limit 60,240, least that passes 59,421 (eth_call bisect at the block before)
  for:
  - justification
  - what
- id: t3
  tx: '0x6b0d7692b85af8ec07cd6c7abcaaed47fae071eb1adcd477c96193c7297b6854'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0xe717c953, limit 60,228, least that passes 59,409 (eth_call bisect at the block before)
  for:
  - justification
  - what
- id: t4
  tx: '0xe9023eb16116c5cc5c1dc1e80aa00cf9b99bf8b0c5fad71b7950ab814cdd35a6'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0x69be4b80, limit 60,236, least that passes 59,417 (eth_call bisect at the block before)
  for:
  - justification
  - what
- id: t5
  tx: '0xa0be090397ec52b57a214631bbf7bf1dff4c5f2d9c96104b80ad9061477ef072'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0xd5c76405, limit 60,240, least that passes 59,421 (eth_call bisect at the block before)
  for:
  - justification
  - what
- id: t6
  tx: '0xa23368ca0037146a939330a47f67133608f03f789b0280609f0893b3150b079f'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0xa1f90ed8, limit 60,240, least that passes 59,421 (eth_call bisect at the block before)
  for:
  - justification
  - what
- id: t7
  tx: '0x5fac6a076d31f83d68087b636179fc4591d9d9fbd5909a80d83065a73bc25ee0'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0xa1f90ed8, limit 60,240, least that passes 59,421 (eth_call bisect at the block before)
  for:
  - justification
  - what
- id: t8
  tx: '0x1500662f4ffd3b8d915f45bac0c0c9c6ade015913e0ca0a8344170cec96dcb2f'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0xa1f90ed8, limit 60,260, least that passes 59,441 (eth_call bisect at the block before)
  for:
  - evidence-2
  - justification
  - what
- id: t9
  tx: '0x1e15536a75541aa4003a99066ade3029075d75a9c22476537bd430466204b595'
  to: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  ok: true
  says: export paid by 0x0b106c3b, limit 60,240, least that passes 59,421 (eth_call bisect at the block before)
  for:
  - evidence-1
  - justification
  - what
- id: price
  storage: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000000028ed6103d000'
  says: 'exportPrice is 0.000045 ETH: the balance is export fees'
  for:
  - whose
- id: payout-wallet
  storage: '0xcd04419220bef347b409055ac4e9ad50ee1ad6d6'
  slot: '0x4'
  is: '0x000000000000000000000000c358522c2eb462e4886f4c5a53e5e380a616b63a'
  says: withdraw() pays the balance to buenoWallet 0xc358522c, the operator's payout wallet
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cd044192, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: 21 exports were found in 90 days, not 17; 4 came through 0xdb9b1e94b5b69df7e401ddbede43491141047db3
    with 20,337 or more to spare. Write: ''9 of the 17 exports sent directly to it in 90 days (21 in all; 4 came
    through 0xdb9b1e94…, with ample gas), from 7 senders, had limits 819 above the least that passes; EIP-8151 adds
    3,100 to the recovery, so they run out of gas.''; action: nothing shows that buyers'' wallets set the limit.
    All 17 direct limits are exactly the node estimate E or 1.5 x E,  (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BuenoMembership: paid export recovers the stored signer (cold, +3,100) with no fixed gas; 9 of 17
    direct exports (7 senders) had limits 819 above the least that passes (author''s and refuter''s bisects); the
    last export found replays out of gas under EIP-8151; the held ETH is export fees paid out to the operator''s
    wallet (operator). LOW PQ-18, liveness, candidate (no more-gas run). Refuter''s count, action and whose fixes
    applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

BuenoMembership records a paid export when the buyer pays the price and the stored signer key signed it, checked with ECDSA. 9 of the 17 exports sent directly in 90 days, from 7 senders, had limits 819 above the least that passes; EIP-8151 adds 3,100 to the recovery, so they run out of gas.

## Evidence

- [The last export found, 9 Nov 2026](https://etherscan.io/tx/0x1e15536a75541aa4003a99066ade3029075d75a9c22476537bd430466204b595) had a limit 819 above the least that passes; replayed, it runs out of gas under EIP-8151.
- [An export on 26 Oct 2026](https://etherscan.io/tx/0x1500662f4ffd3b8d915f45bac0c0c9c6ade015913e0ca0a8344170cec96dcb2f), from another buyer, also had a limit 819 above the least that passes.
- The [contract](https://etherscan.io/address/0xcd04419220bef347b409055ac4e9ad50ee1ad6d6#code) recovers the signature with OpenZeppelin ECDSA, which calls the precompile with no fixed gas amount.

## Reviewer notes

### Mechanism

export(tokenSetId, quantity, signature) (lines 25-40) requires msg.value = quantity x exportPrice and an unpaid tokenSetId, hashes (msg.sender, tokenSetId, quantity) with the eth_sign prefix and in verify (lines 57-65) requires OpenZeppelin ECDSA.recover (Solidity ecrecover, no gas amount given) to return the stored signer 0xad629ff9 (slot 3, no code); it then marks the set paid and emits PurchaseComplete. The signer is only read from storage, so its account is cold when the recovery reads its code: 3,100 more under EIP-8151. PurchaseComplete logs over blocks 25,790,999-26,438,999 (2,000-block eth_getLogs) give 21 transactions: 17 sent here and 4 through DelegationManager 0xdb9b1e94. Of the 17, 9 (limits 60,228 to 60,260, from 7 senders) had a limit 819 above the least that passes, by eth_call bisect at the block before from each sender with the same calldata and value; the other 8 had limits 90,342 to 90,390 and left at least 30,933 gas unused (receipts; two bisected: 30,937 and 30,949 above the least). The last export found, 0x1e15536a (9 Nov 2026), is tight; its replay succeeds today and runs out of gas under EIP-8151 at its limit of 60,240.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-gas-recovery: OpenZeppelin ECDSA uses Solidity ecrecover, which forwards all but 1/64 of the gas; the code fixes no gas amount.
- Ruled out: a bundled signed step: the replayed export is a direct call with only this contract's recovery of the stored signer.
- Ruled out: the 4 exports through DelegationManager 0xdb9b1e94 (0xc918ad0d, 0x4218831e, 0xe5174012, 0x9f56fa90) had limits 176,559 to 202,138 with at least 20,337 unused; that contract carries its own gas card.
- Ruled out: the signer's migration notice is the separate card buenomembership-cd044192-rotate-signer-before-migrating, not folded here.
- Ruled out: whose: the 0.18 ETH held is export payments the admin withdraws to the Bueno wallet; the card's harm is buyers' exports failing, so whose is left unset.

### Questions

- No eip8151_more_gas run is listed for 0x1e15536a; that a higher limit lets the export pass under EIP-8151 rests on the recovery forwarding all but 1/64 of the gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
