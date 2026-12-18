---
id: tokennetwork-5f41ff14-signature-rechecked
format: 2
title: Channel payments are lost if the paying partner's account takes real code
status: confirmed
severity: CRITICAL
justification: A partner can void payments it already made by moving to real code, and nobody can change the contract.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  name: TokenNetwork
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0x5f41ff141b64c684f224b7748413f282c5ef9428#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 32
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Ask participants of the open channels to settle them before any partner's account moves to real code.
evidence_level: source
checks:
- id: project
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  line: 1512
  has: https://github.com/raiden-network/raiden-contracts/issues/188
  says: the verified source links the Raiden Network contracts repository
  for:
  - project
- id: raiden
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  line: 255
  has: Stores and manages all the Raiden Network channels
  says: the verified source names itself a Raiden Network token network
  for:
  - what
- id: deposits
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  line: 1437
  has: participant_state.deposit = total_deposit;
  says: deposited tokens are credited to the channel participant
  for:
  - what
  - whose
- id: close-recover
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  lines:
  - 868
  - 880
  has: non_closing_participant == recovered_non_closing_participant_address,
  says: closeChannel stores a balance proof with nonce above zero only if its signature recovers to the partner
  for:
  - evidence-1
  - justification
  - what
- id: update-recover
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  lines:
  - 950
  - 957
  has: 'require(closing_participant == recovered_closing_participant, "TN/update: invalid closing sig");'
  says: updateNonClosingBalanceProof requires the closer's balance-proof signature to recover to the closer
  for:
  - evidence-2
- id: ecverify
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  lines:
  - 39
  - 42
  has: require(signature_address != address(0x0));
  says: recovery uses ecrecover and reverts when it returns no address
  for:
  - evidence-1
  - what
- id: settle-zero
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  lines:
  - 1709
  - 1715
  has: if (participant.balance_hash == 0 &&
  says: with no stored proof, settle accepts only a zero transferred amount for that side
  for:
  - what
- id: open-safe
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  lines:
  - 506
  - 510
  has: isSafe
  says: openChannel carries the deprecation guard
  for:
  - what
- id: controller-fns
  source: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  file: TokenNetwork.sol
  lines:
  - 495
  - 497
  has: safety_deprecation_switch = true;
  says: the controller can only switch on the deprecation flag here, besides removeLimits and changeController
  for:
  - justification
- id: no-proxy
  storage: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
  - justification
- id: open-5
  call: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  fn: channels(uint256)(uint256,uint8)
  args:
  - 5
  is:
  - 100
  - 1
  says: channel 5 is in state Opened
  for:
  - action
  - evidence-3
  - what
- id: open-23
  call: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  fn: channels(uint256)(uint256,uint8)
  args:
  - 23
  is:
  - 500
  - 1
  says: channel 23 is in state Opened
  for:
  - action
  - evidence-3
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  is: '32100000000000000000'
  says: the contract holds 32.1 DAI
  for:
  - what
- id: switch
  call: '0x5f41ff141b64c684f224b7748413f282c5ef9428'
  fn: safety_deprecation_switch()(bool)
  is: true
  says: 'the network is deprecated: no new channels or deposits'
  for:
  - action
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f41ff14, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'moved: Raiden TokenNetwork: settlement rechecks partners'' balance-proof signatures, no update path; moved
    to signature-rechecked, PQ-15 CRITICAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Raiden TokenNetwork: settlement rechecks partners' balance-proof signatures, no update path; moved to signature-rechecked, PQ-15 CRITICAL. Refuter agreed."
  claims: "88b7e5ce8949fc1057419af9ff2d9b1de40e9afa3a523f47e0f3a6c48fdbba2f"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: closeChannel (868-880) and update (950-957) recover the partner with plain ecrecover; the payee cannot make it vouch; switch on and channels 5 and 23 Opened are checked."
  claims: "b550645e90adcccde069cffbbb7dba1a5ca9b7868a8e33cf655b71ad6a16fa0a"
related: []
---

## What happens

This Raiden token network holds 32.1 DAI and takes no new channels. At close it checks again the partner's signature on a balance proof taken as payment, so real code at the partner's account returns those payments to it. Only the partner's own code could vouch, which the payee cannot make it do.

## Evidence

- [closeChannel](https://etherscan.io/address/0x5f41ff141b64c684f224b7748413f282c5ef9428#code) accepts a balance proof only if its signature recovers to the partner.
- [updateNonClosingBalanceProof](https://etherscan.io/address/0x5f41ff141b64c684f224b7748413f282c5ef9428#code) needs the closer's signature too, so a closer that migrates after closing blocks the update.
- The [contract](https://etherscan.io/address/0x5f41ff141b64c684f224b7748413f282c5ef9428#code) has no proxy slot or upgrade function, and channels 5 and 23 are still open.

## Reviewer notes

### Mechanism

Participants deposit DAI into a channel (setTotalDepositFor, line 1437) and pay each other off-chain with signed balance proofs. closeChannel (823-890) requires the closer's counter-signature (852-862) and, when the nonce is above zero, recovers the partner's balance-proof signature and requires it to equal the partner (868-880). updateNonClosingBalanceProof (910-990) recovers the closer's balance-proof signature and requires it to equal the closer (950-957); it is open while the channel is Closed, until settleChannel2 runs after settle_block_number (1059-1062). Recovery goes through ECVerify.ecverify (lines 10-45), which calls ecrecover and requires a non-zero result. If no proof is stored for a side, verifyBalanceHashData accepts only a zero transferred amount for it (1709-1715), so the payments that proof covered go back to the payer. Under EIP-8151, once the payer's account has real code the recovery returns nothing: a payee closing must use nonce 0, and a payer that closed with a stale proof and then migrates blocks the payee's update. An EIP-7702 delegation still recovers. State at block 26,438,999: channel_counter 24, channels 5 and 23 (among others) in state Opened, safety_deprecation_switch true, 32.1 DAI held. The switch blocks only openChannel, openChannelWithDeposit and setTotalDeposit (isSafe, 434-436); close, update, settle and unlock do not carry it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: ecverify only calls ecrecover.
- Ruled out: a stored, rotatable signer key (the earlier claim): the controller set by changeController (246-251) signs nothing; it can only deprecate (495-497) and removeLimits (1957-1963). The recovered addresses are the channel's two participants bound by getChannelIdentifier.
- Ruled out: an upgrade or admin fix: no EIP-1967 slot, no upgradeTo; the controller is an EOA, nonce 13.
- Ruled out: taken back without migrating: in an open channel a payer that closes with a stale proof is answered by the payee's update with the payer's latest proof; no timeout lets the payer alone withdraw, and setTotalWithdraw needs both participants' signatures (663-677).
- Ruled out: a separate own-signature hazard: a participant that moves to real code cannot close itself (counter-signature, 852-862); not folded in here.
- Ruled out: a fixed-gas issue: Solidity ecrecover forwards all gas; no replay exists, so evidence stays source. The dossier lists no copies of this code and no proxy pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
