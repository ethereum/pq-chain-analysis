---
id: channelmastercopy-675e4813-signature-rechecked
format: 2
title: Channel participant loses its balance if the other's account takes real code
status: candidate
severity: CRITICAL
justification: 'No update path: once one participant''s account takes real code, the other, who relied on its signature,
  loses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0x675e4813e92b607c4d3ff0850dd187ae00d7be2b#code
  proxy_of: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  copies: 2
  family: 356434880283283fb67b67b84dd58f13
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Ask both participants to withdraw the balance with both signatures before either account takes real code;
  the code cannot change.
evidence_level: source
checks:
- id: clone
  code: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  is: contract
  says: the address holds the 45-byte clone code the tool reads as a clone of ChannelMastercopy
  for:
  - justification
  - what
- id: dispute-sig
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 395
  - 402
  has: '"CMCAdjudicator: INVALID_BOB_SIG"'
  says: a disputed channel state needs both alice's and bob's signatures
  for:
  - evidence-1
  - justification
  - what
- id: wd-sig
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 92
  - 99
  has: '"CMCWithdraw: INVALID_BOB_SIG"'
  says: a withdrawal needs both participants' signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/lib/LibChannelCrypto.sol
  lines:
  - 19
  - 28
  has: return ECDSA.recover(digest, signature);
  says: each signature is recovered with ECDSA and compared with the participant
  for:
  - action
  - justification
  - what
- id: alice
  call: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  fn: getAlice()(address)
  args: []
  is: '0xad24ab5f45e8f52dc867d3a4932eaf4cc9d0af6a'
  says: alice is set
  for:
  - what
  - whose
- id: bob
  call: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  fn: getBob()(address)
  args: []
  is: '0xeb127aeac6de4a6ee22b688b4dc1ac16f7daad35'
  says: bob is set
  for:
  - what
  - whose
- id: alice-eoa
  code: '0xad24ab5f45e8f52dc867d3a4932eaf4cc9d0af6a'
  is: empty
  says: alice's account has no code
  for:
  - action
  - whose
- id: bob-eoa
  code: '0xeb127aeac6de4a6ee22b688b4dc1ac16f7daad35'
  is: empty
  says: bob's account has no code
  for:
  - action
  - whose
- id: author
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCWithdraw.sol
  line: 15
  has: '@author Connext <support@connext.network>'
  says: the verified source of the channel code names Connext as its author
  for:
  - project
- id: new-dispute
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 114
  - 137
  has: channelDispute.nonce < ccs.nonce
  says: a new dispute stores a state only after both signatures on it pass
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  is: '5'
  says: the channel holds 5 wei of ETH
  for:
  - evidence-3
  - notes
- id: defund-phase
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCAdjudicator.sol
  line: 177
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: a stored state pays out only in the defund phase that follows a dispute
  for:
  - notes
- id: reset
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 86
  - 98
  has: 'delete channelDispute;'
  says: anyone can clear a dispute once its defund phase is over
  for:
  - notes
- id: no-exit-alice
  call: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xad24ab5f45e8f52dc867d3a4932eaf4cc9d0af6a'
  is: '0'
  says: alice has no ETH registered as exitable
  for:
  - evidence-3
  - notes
- id: no-exit-bob
  call: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xeb127aeac6de4a6ee22b688b4dc1ac16f7daad35'
  is: '0'
  says: bob has no ETH registered as exitable
  for:
  - evidence-3
  - notes
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is after both dispute expiries, so the defund phase is over
  for:
  - evidence-3
  - notes
- id: past-dispute
  storage: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  slot: '0x8'
  is: '0x000000000000000000000000000000000000000000000000000000000001634c'
  says: the last dispute stored a state at nonce 90,956
  for:
  - evidence-3
  - notes
- id: past-expiry
  storage: '0x675e4813e92b607c4d3ff0850dd187ae00d7be2b'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000066a76b37'
  says: its defund phase ended in July 2024, so no dispute is open at the block
  for:
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "skylenet:T-01a2bdbf-3570-7270-af83-b1cc2c0808c3, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: disputeChannel and withdraw need both ECDSA signatures; the July 2024 dispute is past both windows with nothing to exit; the 45-byte clone holds 5 wei."
  claims: "8c24c55cefcaac1bf0fbe4dad72baaf5d14434c3cf134d4c2daf74d0bdb0b79c"
related:
- channelmastercopy-f83e14ab-signature-rechecked
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor answer an old dispute, and loses. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [disputeChannel](https://etherscan.io/address/0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea#code) requires both alice's and bob's signatures on the channel state.
- [withdraw](https://etherscan.io/address/0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea#code) requires both signatures on the withdrawal data.
- The [channel](https://etherscan.io/address/0x675e4813e92b607c4d3ff0850dd187ae00d7be2b)'s July 2024 dispute at nonce 90,956 is past both windows with nothing exitable, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone that delegates to ChannelMastercopy 0x8407ef1b…, with no upgrade path. disputeChannel (CMCAdjudicator 114-150) checks alice's and bob's signatures on the channel state (verifySignaturesOnChannelStateHash 386-403) before storing it; defundChannel then makes balances exitable from that stored state, and exit pays them. withdraw (CMCWithdraw 52-62, 85-100) needs both signatures on the withdrawal data too. checkSignature compares ECDSA.recover over a channel-prefixed hash with the stored participant (LibChannelCrypto 19-28). Each party holds the other's signature on the latest state and relies on it to get its balance out; if one participant's account takes real code, EIP-8151 makes its recovery return no address, so withdraw and disputeChannel revert for every state it signed, including the newer state the other holds off chain. State at the block: alice and bob are accounts without code; the channel holds 5 wei of ETH; a dispute at nonce 90,956 stored a state whose defund window ended on 2024-07-29, and nothing is exitable; a new dispute needs a newer state both signed, and resetDispute only clears the old one. So once either account stops recovering, neither way out is left. The code is that of 0xf83e14ab (card channelmastercopy-f83e14ab-signature-rechecked).

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (alice, bob) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History
- 2026-12-28: back to candidate: its parent `channelmastercopy-f83e14ab` is a candidate, and a copy card never claims more than its parent (COPIES-FOLLOW-PARENT).

- 2026-12-24: Written by script from the reviewed card of the same code (channelmastercopy-f83e14ab-signature-rechecked), by tools/copies.py; no reader has read this address.
- 2026-12-28: read at this address after a reader's objection (#6034, batch 3): the past dispute, its expiry, the balance and the missing exits are now checks of their own.
