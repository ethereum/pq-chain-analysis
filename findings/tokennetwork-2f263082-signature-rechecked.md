---
id: tokennetwork-2f263082-signature-rechecked
format: 2
title: New channel payments are lost if the paying partner moves to real code
status: confirmed
severity: LOW
justification: No channel exists yet, and the controller can stop new ones with one setting.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  name: TokenNetwork
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0x2f2630825e4244efff4369d262e4f46a3467d04a#code
  copies: 2
  family: 60e162121be0d8d2b318d3dd23214188
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Call deprecate from the controller to stop new channels, since none was ever opened here.
evidence_level: source
checks:
- id: project
  source: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  file: TokenNetwork.sol
  line: 1512
  has: https://github.com/raiden-network/raiden-contracts/issues/188
  says: the verified source links the Raiden Network contracts repository
  for:
  - project
- id: raiden
  source: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  file: TokenNetwork.sol
  line: 255
  has: Stores and manages all the Raiden Network channels
  says: the verified source names itself a Raiden Network token network
  for:
  - what
- id: token
  call: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  fn: token()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the channel token is DAI
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  is: 0
  says: the contract holds no DAI
  for:
  - what
- id: counter
  call: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  fn: channel_counter()(uint256)
  is: 0
  says: no channel has ever been opened
  for:
  - action
  - evidence-2
  - justification
  - what
- id: switch
  call: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  fn: safety_deprecation_switch()(bool)
  is: false
  says: the network is not deprecated
  for:
  - evidence-2
  - what
- id: open-safe
  source: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  file: TokenNetwork.sol
  lines:
  - 434
  - 436
  has: 'require(safety_deprecation_switch == false, "TN: network is deprecated");'
  says: isSafe, which openChannel carries (506-510), blocks only when the switch is on
  for:
  - action
  - evidence-2
  - what
- id: close-recover
  source: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  file: TokenNetwork.sol
  lines:
  - 868
  - 880
  has: non_closing_participant == recovered_non_closing_participant_address,
  says: closeChannel stores a balance proof with nonce above zero only if its signature recovers to the partner
  for:
  - evidence-1
  - what
- id: ecverify
  source: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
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
  source: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  file: TokenNetwork.sol
  lines:
  - 1709
  - 1715
  has: if (participant.balance_hash == 0 &&
  says: with no stored proof, settle accepts only a zero transferred amount for that side
  for:
  - what
- id: deprecate
  source: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  file: TokenNetwork.sol
  lines:
  - 495
  - 497
  has: function deprecate() public isSafe onlyController {
  says: the controller can switch on the deprecation flag
  for:
  - action
  - evidence-3
  - justification
- id: controller
  call: '0x2f2630825e4244efff4369d262e4f46a3467d04a'
  fn: controller()(address)
  is: '0xF8b8E4d2e40714869558EaB5CF08865864Cf0Afd'
  says: the controller at the block
  for:
  - action
  - evidence-3
  - justification
- id: ctrl-code
  code: '0xf8b8e4d2e40714869558eab5cf08865864cf0afd'
  is: empty
  says: the controller is an account without code
  for:
  - evidence-3
  - justification
- id: ctrl-nonce
  nonce: '0xf8b8e4d2e40714869558eab5cf08865864cf0afd'
  is: 9
  says: the controller has sent 9 transactions
  for:
  - evidence-3
  - justification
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2f263082, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'moved: Moved to PQ-15 LOW: Raiden DAI TokenNetwork rechecks partners'' balance-proof signatures; no channel
    ever opened and the live controller can deprecate. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "e75162c8018e53bf389cc75f3902e6020d11f47a391062063fc6b99b521e3a0a"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The payee closes with the partner's proof (868-880, plain ecrecover 39-42); only the partner's code could vouch; no channel opened and switch off are checked."
  claims: "47991d7a0a9873e1d5b6b905c5516860f6157b1c32c92d415a43d99853d90af8"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "ef4c3162691b92709f19352cecf00a88b92f64b6640154b439c73128a747c785"
related: []
---

## What happens

This Raiden token network for DAI holds no DAI. At close it checks again the partner's signature on a balance proof taken as payment. If that partner's account takes real code first, the payments go back to it. Only the partner's own code could vouch, which the payee cannot make it do.

## Evidence

- [closeChannel](https://etherscan.io/address/0x2f2630825e4244efff4369d262e4f46a3467d04a#code) accepts a balance proof only if its signature recovers to the partner.
- The [contract](https://etherscan.io/address/0x2f2630825e4244efff4369d262e4f46a3467d04a#code) has opened no channel and its deprecation switch is off, so anyone can still open one.
- Its [controller](https://etherscan.io/address/0xf8b8e4d2e40714869558eab5cf08865864cf0afd), an account without code that has sent transactions, can call deprecate to stop new channels.

## Reviewer notes

### Mechanism

Participants open a channel (openChannel, 506-550, isSafe) and pay each other off chain with signed balance proofs. closeChannel (823-891) requires the closer's counter-signature (852-862) and, when the nonce is above zero, recovers the partner's balance-proof signature and requires it to equal the partner (868-880). updateNonClosingBalanceProof (910-972) recovers the closer's balance-proof signature (950-957). ECVerify.ecverify (10-45) calls ecrecover and requires a non-zero result. With no stored proof for a side, settle accepts only a zero transferred amount for it (1709-1715), so payments the proof covered return to the payer. Under EIP-8151 a payer whose account has real code voids its proofs; an EIP-7702 delegation still recovers. State at block 26,438,999: channel_counter 0, safety_deprecation_switch false, token DAI, DAI balance 0. The controller (an EOA, nonce 9) can call deprecate (495-497), which turns on isSafe for openChannel, openChannelWithDeposit and setTotalDeposit (434-436); with no channel ever opened, that leaves no balance proof to recheck.

Read under R4 (the owner, 2026-12-25): stays LOW; no channel exists and the controller can deprecate with one setting.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim of a stored, rotatable signer key: the controller set by changeController (246-251) signs nothing; it can only deprecate (495-497) and removeLimits (1957-1963). The recovered addresses are the two channel participants bound by getChannelIdentifier.
- Ruled out: an ERC-1271 or code-size branch: ECVerify.ecverify (10-45) only calls ecrecover.
- Ruled out: a payer taking back payment without migrating: setTotalWithdraw2 needs both participants' signatures (661-676), and no timeout lets the payer alone withdraw from an open channel.
- Ruled out: a fixed-gas issue: Solidity ecrecover forwards all gas; the dossier lists no replay, copies or dependents.
- Ruled out: a separate own-signature hazard: closeChannel also needs the closer's own counter-signature (852-862); not folded in here.
- Ruled out: that the contract holds nothing at all: only its DAI and ETH were read (DAI 0, value $0); other stray tokens were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-read under R4, the owner, 2026-12-25: stays LOW; no channel exists and the controller can deprecate with one setting.

