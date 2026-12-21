---
id: tokennetwork-a5c9ecf5-signature-rechecked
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
  address: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  name: TokenNetwork
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3845
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deprecate this network to stop new channels, and ask participants to settle open channels before partners
  move to real code.
evidence_level: source
checks:
- id: raiden
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  line: 159
  has: Stores and manages all the Raiden Network channels
  says: the verified source names itself a Raiden Network token network
  for:
  - what
- id: deposits
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  line: 496
  has: participant_state.deposit = total_deposit;
  says: deposited tokens are credited to the channel participant
  for:
  - what
  - whose
- id: close-recover
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  lines:
  - 647
  - 656
  has: require(partner == recovered_partner_address);
  says: closeChannel stores a balance proof with nonce above zero only if its signature recovers to the partner
  for:
  - evidence-1
  - justification
  - what
- id: update-recover
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  lines:
  - 726
  - 733
  has: require(closing_participant == recovered_closing_participant);
  says: updateNonClosingBalanceProof requires the closer's balance-proof signature to recover to the closer
  for:
  - evidence-2
  - justification
- id: update-window
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  line: 712
  has: require(channel.settle_block_number >= block.number);
  says: the update is possible only until the settle block
  for:
  - evidence-2
- id: ecverify-nonzero
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  lines:
  - 97
  - 100
  has: require(signature_address != address(0x0));
  says: recovery uses ecrecover and reverts when it returns no address
  for:
  - evidence-1
  - what
- id: settle-zero
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  line: 1544
  has: if (participant.balance_hash == 0 &&
  says: with no stored proof, settle accepts only a zero transferred amount for that side
  for:
  - what
- id: no-proxy
  storage: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
  - justification
- id: open-channel
  call: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  fn: channels(uint256)(uint256,uint8)
  args:
  - 55
  is:
  - 500
  - 1
  says: channel 55 is in state Opened
  for:
  - action
  - evidence-3
  - what
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  is: '2130713200000075715'
  says: the contract holds 2.13 WETH
  for:
  - what
- id: switch-off
  call: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  fn: safety_deprecation_switch()(bool)
  is: false
  says: the network is not deprecated
  for:
  - action
- id: executor
  call: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  fn: deprecation_executor()(address)
  is: '0x4acc8495159749c6a0f1580167bbf262cb462215'
  says: the deprecation executor is set
  for:
  - action
- id: deprecate
  source: '0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474'
  file: TokenNetwork.sol
  line: 393
  has: function deprecate() isSafe onlyDeprecationExecutor public {
  says: the deprecation executor can switch off new channels and deposits
  for:
  - action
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
- who: r-a5c9ecf5, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Raiden TokenNetwork 0.4.0: at close and in updateNonClosingBalanceProof a participant proves what
    it received with the partner''s ECDSA-signed balance proof, checked on chain after the payments were relied
    on. A partner that moves to real code voids its balance proofs and its payments return to it. PQ-15, CRITICAL:
    no update path, others lose. 2.13 WETH in channels, channel 55 open, no calls in the 90 days (stated as facts
    by checks). Refuter agreed with no objection; no correction.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Partner's proof recovered at close (647-656) and update (726-733) with plain ecrecover; only the partner's code could vouch; 2.13 WETH and channel 55 Opened are checked."
  claims: "55d000c56374624d3e6b661f4e12410184817b9601824ae24e43d095996b1b1a"
related: []
---

## What happens

This Raiden token network holds 2.13 WETH. At close it checks again the partner's signature on the balance proof a participant took as payment, so real code at the partner's account returns the payments to it. Only the partner's own code could vouch, which the payee cannot make it do.

## Evidence

- [closeChannel](https://etherscan.io/address/0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474#code) accepts a balance proof only if its signature recovers to the partner.
- [updateNonClosingBalanceProof](https://etherscan.io/address/0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474#code) needs the closer's signature too, so a closer that migrates in the settle window blocks it.
- The [contract](https://etherscan.io/address/0xa5c9ecf54790334b73e5dfa1ff5668eb425dc474#code) has no proxy slot or upgrade function, and channel 55 is still open.

## Reviewer notes

### Mechanism

Version 0.4.0. Participants deposit WETH into a channel (setTotalDeposit, line 496) and pay each other off-chain with signed balance proofs. closeChannel (620-666), when the proof's nonce is above zero, recovers the partner's balance-proof signature and requires it to equal the partner (647-656); with nonce 0 no proof is stored. updateNonClosingBalanceProof, open until the settle block (712), recovers the non-closer's update signature and the closer's balance-proof signature and requires each to match (716-733). Recovery goes through ECVerify.ecverify: ecrecover, then require a non-zero result (97-100). If no proof is stored for a side, settle accepts only a zero transferred amount for it (1544-1550), so payments a migrated partner signed return to that partner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: ecverify only calls ecrecover and requires a non-zero result.
- Ruled out: path closed: safety_deprecation_switch is false, and closeChannel and updateNonClosingBalanceProof carry isOpen or a state check, not isSafe.
- Ruled out: an upgrade or admin fix: no EIP-1967 slot, no upgradeTo; the deprecation executor (an EOA, nonce 19) can only set the deprecation switch.
- Ruled out: channels already closed: at the block 96 channels are Opened and 23 are Closed with their settle block long past, so their update window is over and settle checks no signature; only open channels are exposed.
- Ruled out: no calls in the 90 days to the block; open channels and deposits remain.
- Ruled out: a fixed-gas issue: Solidity ecrecover forwards all gas; no replay exists, so evidence stays source.
- Ruled out: other copies of this code: none listed besides this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
