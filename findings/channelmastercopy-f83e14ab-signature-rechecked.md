---
id: channelmastercopy-f83e14ab-signature-rechecked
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
  address: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea#code
  proxy_of: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  copies: 2
  family: 356434880283283fb67b67b84dd58f13
  upgradeable: 'no'
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Ask both participants to withdraw the balance with both signatures before either account takes real code; the code
  cannot change.
evidence_level: source
checks:
- id: clone
  code: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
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
  call: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
  fn: getAlice()(address)
  args: []
  is: '0xad24ab5f45e8f52dc867d3a4932eaf4cc9d0af6a'
  says: alice is set
  for:
  - what
  - whose
- id: bob
  call: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
  fn: getBob()(address)
  args: []
  is: '0x79e0367295139f82e710ec6a21952ee69ea9f158'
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
  - evidence-3
  - whose
- id: bob-eoa
  code: '0x79e0367295139f82e710ec6a21952ee69ea9f158'
  is: empty
  says: bob's account has no code
  for:
  - action
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
  is: '5457640000000000'
  says: the channel holds 0.00546 ETH
  for:
  - evidence-3
  - notes
- id: author
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCWithdraw.sol
  line: 15
  has: '@author Connext <support@connext.network>'
  says: the verified source of the channel code names Connext as its author
  for:
  - project
- id: defund-phase
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCAdjudicator.sol
  line: 177
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: a stored state pays out only in the defund phase that follows a dispute
  for:
  - notes
- id: new-dispute
  source: '0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 114
  - 137
  has: 'channelDispute.nonce < ccs.nonce'
  says: a new dispute stores a state only after both signatures on it pass
  for:
  - what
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
  call: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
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
  call: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x79e0367295139f82e710ec6a21952ee69ea9f158'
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
  storage: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
  slot: '0x8'
  is: '0x00000000000000000000000000000000000000000000000000000000000000aa'
  says: the last dispute stored a state at nonce 170
  for:
  - evidence-3
  - notes
- id: past-expiry
  storage: '0xf83e14ab0ccb59d7715d3101f93c363302820fd8'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000066a76beb'
  says: its defund phase ended in July 2024, so no dispute is open at the block
  for:
  - evidence-3
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-f83e14ab, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty; it should tell alice and bob to co-sign a withdrawal (or dispute+defund) of the
    remaining 0.00546 ETH before either account takes code (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 're-rated: Connext Vector channel (45-byte clone of ChannelMastercopy): disputeChannel and withdraw both
    need alice''s and bob''s ECDSA signatures, with no update path. If either account takes real code, nobody can
    move the channel''s 0.00546 ETH. Re-rated CRITICAL to HIGH, funds-locked: the migrating party cannot take the
    funds either, and the last dispute (nonce 170) ended in July 2024. Refuter agreed with the rating and objected
    only to the empty action; the reader added it (co-sign a withdrawal before either migrates), backed by the withdraw
    and EOA checks.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 2, which matches the family's published in-use list"
  claims: "5bc556fdb78a20838ae84989ea1f0db0865777ee45754f6df7b9890f0f714431"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All ten checks re-run ok; the new author check (CMCWithdraw.sol line 15, @author Connext) backs project: connext; claims otherwise unchanged"
  claims: "7a4b8e4a15e512326cdf66f5f1bc195c4b24ae375234c876a1360e612278e889"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures; only the migrated participant's code could vouch. No dispute open, nothing exitable; the newer-state question stays."
  claims: "d2bf39b8861c9db39335919afb52adfc33bc6f777d0f5317868718c32e5e2a21"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures; main's checks and the Connext author check all re-ran; claims are both sides' text, unchanged, after the merge."
  claims: "d257dd6e54470ace52d2301a50ac870a7bc3a9d444b0012ec0ae99f0e58eab3e"
- who: "skylenet:T-01a2a005-68db-715e-ab33-ae6cd41c1838, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both exits need both ECDSA signatures; the nonce-170 windows passed with nothing exitable, and a new dispute needs a newer state both signed, so the other party loses; no timeout exit exists."
  claims: "ef806c79330b30c8cd60f84712ddf4839fe49e2a439ea988b3a22b3959c0389a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures; nothing is exitable after the nonce-170 windows, so the other party loses if one migrates. The Connext author line backs project."
  claims: "9e53b64429cf11bc7bb78c81c22f7d6e6344015a272f51587732bd278064305f"
related: []
---

## What happens

This channel pays out only on both participants' ECDSA signatures. If either account takes real code, the other can neither withdraw nor answer an old dispute, and loses. Neither amended rule helps: only that account's code can vouch, not the other's; warming it only lowers the price.

## Evidence

- [disputeChannel](https://etherscan.io/address/0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea#code) requires both alice's and bob's signatures on the channel state.
- [withdraw](https://etherscan.io/address/0x8407ef1bc244b3b70a3c61abb7653eb4e571ceea#code) requires both signatures on the withdrawal data.
- The [channel](https://etherscan.io/address/0xf83e14ab0ccb59d7715d3101f93c363302820fd8) holds 0.00546 ETH; its July 2024 dispute at nonce 170 is past both windows with nothing exitable, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal clone that delegates to ChannelMastercopy 0x8407ef1b…, with no upgrade path. disputeChannel (CMCAdjudicator 114-150) checks alice's and bob's signatures on the channel state (verifySignaturesOnChannelStateHash 386-403) before storing it; defundChannel then makes balances exitable from that stored state, and exit pays them. withdraw (CMCWithdraw 52-62, 85-100) needs both signatures on the withdrawal data too. checkSignature compares ECDSA.recover over a channel-prefixed hash with the stored participant (LibChannelCrypto 19-28). Each party holds the other's signature on the latest state and relies on it to get its balance out; if one participant's account takes real code, EIP-8151 makes its recovery return no address, so withdraw and disputeChannel revert for every state it signed, including the newer state the other holds off chain. State at the block: alice and bob are accounts without code; the channel holds 0.00546 ETH; a dispute at nonce 170 stored a state whose consensus window ended 2024-07-27 and defund window 2024-07-29, and nothing is exitable; a new dispute needs a newer state both signed, and resetDispute only clears the old one. No call in the 90 days before the block; the last recorded recovery was at block 20,397,314.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: checkSignature only compares ECDSA.recover with the participant (LibChannelCrypto 19-28).
- Ruled out: a one-party exit: exit pays only exitable amounts, set by defundChannel or withdraw, both behind the two signatures; neither participant can take the balance back alone.
- Ruled out: taken back without migrating: the nonce-170 dispute's windows passed and nothing is exitable; defundChannel runs only in the defund phase, a new dispute needs a newer state both signed, and resetDispute moves nothing, so neither takes the balance alone.
- Ruled out: an update path: the address is a fixed minimal clone of the mastercopy.
- Ruled out: other copies of this code: each is its own row.

### Questions

- Does either participant hold a co-signed state newer than nonce 170 that would pay out the 0.00546 ETH left? Only the participants' off-chain records show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3750: added the author check that backs `project: connext`.
- 2026-12-22: #4646: says why the amended EIP-8151 does not help; no dispute is open.
- 2026-12-22: #4666: re-read beside the eight Connext channels under the lead's 2026-12-19 ruling (#3673); rated CRITICAL, funds-loss: the nonce-170 windows passed with nothing exitable, and a new dispute needs a newer state both signed, so the timeout exception does not apply.
