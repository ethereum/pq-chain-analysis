---
id: tokennetwork-21787564-signature-rechecked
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
  address: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  name: TokenNetwork
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0x2178756434b4c8cd3c277d9cfe3808c6959797d1#code
  copies: 4
  family: 12ad60608df0431a79985cd9f62a72e8
  upgradeable: 'no'
value:
  usd: 90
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
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  line: 182
  has: Stores and manages all the Raiden Network channels
  says: the verified source names itself a Raiden Network token network
  for:
  - what
- id: deposits
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  line: 532
  has: participant_state.deposit = total_deposit;
  says: deposited tokens are credited to the channel participant
  for:
  - what
  - whose
- id: close-recover
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  lines:
  - 707
  - 716
  has: require(non_closing_participant == recovered_non_closing_participant_address);
  says: closeChannel stores a balance proof with nonce above zero only if its signature recovers to the partner
  for:
  - evidence-1
  - justification
  - what
- id: update-recover
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  lines:
  - 808
  - 815
  has: require(closing_participant == recovered_closing_participant);
  says: updateNonClosingBalanceProof requires the closer's balance-proof signature to recover to the closer
  for:
  - evidence-2
  - justification
- id: update-window
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  line: 793
  has: require(channel.settle_block_number >= block.number);
  says: the update is possible only until the settle block
  for:
  - evidence-2
- id: ecverify-nonzero
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  lines:
  - 104
  - 107
  has: require(signature_address != address(0x0));
  says: recovery uses ecrecover and reverts when it returns no address
  for:
  - evidence-1
  - what
- id: settle-zero
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  line: 1641
  has: if (participant.balance_hash == 0 &&
  says: with no stored proof, settle accepts only a zero transferred amount for that side
  for:
  - what
- id: no-proxy
  storage: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
  - justification
- id: open-channel
  call: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  fn: channels(uint256)(uint256,uint8)
  args:
  - 1
  is:
  - 500
  - 1
  says: channel 1 is in state Opened
  for:
  - action
  - evidence-3
  - what
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  is: '50000000000000000'
  says: the contract holds 0.05 WETH
  for:
  - what
- id: switch-off
  call: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  fn: safety_deprecation_switch()(bool)
  is: false
  says: the network is not deprecated
  for:
  - action
- id: executor
  call: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  fn: deprecation_executor()(address)
  is: '0xbBF11c2f66E1887681C902095CEfB1018C854c0f'
  says: the deprecation executor is set
  for:
  - action
- id: deprecate
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  line: 428
  has: function deprecate() public isSafe onlyDeprecationExecutor {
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
- who: r-21787564, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Raiden TokenNetwork, counter-signature version (same code as the filed 0xea92bd48 card): the partner''s
    balance proof and the closer''s counter-signature are checked on chain after payments were relied on; a partner
    that moves to real code voids them. PQ-15, CRITICAL whatever it holds (0.05 WETH, channel 1 open). Refuter agreed
    with no objection; no correction.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: closeChannel and updateNonClosingBalanceProof recover via ecverify (TokenNetwork.sol:104-107,707-716,808-815); only the partner's code could vouch; channel 1 Opened, no upgrade"
  claims: "98bdb784437aa7f18a94e40896af36c454d49911dc034681e7cd138066cefcd8"
related: []
---

## What happens

This Raiden token network holds 0.05 WETH. At close it checks again the partner's signature on the balance proof a participant took as payment, so real code at the partner's account returns the payments to it. Only the partner's own code could vouch, which the payee cannot make it do.

## Evidence

- [closeChannel](https://etherscan.io/address/0x2178756434b4c8cd3c277d9cfe3808c6959797d1#code) accepts a balance proof only if its signature recovers to the partner.
- [updateNonClosingBalanceProof](https://etherscan.io/address/0x2178756434b4c8cd3c277d9cfe3808c6959797d1#code) needs the closer's signature too, so a closer that migrates in the settle window blocks it.
- The [contract](https://etherscan.io/address/0x2178756434b4c8cd3c277d9cfe3808c6959797d1#code) has no proxy slot or upgrade function, and channel 1 is still open.

## Reviewer notes

### Mechanism

Participants deposit WETH into a channel (setTotalDeposit, line 532) and pay each other off-chain with signed balance proofs. closeChannel requires the closer's counter-signature (692-701) and, when the proof's nonce is above zero, recovers the partner's balance-proof signature and requires it to equal the partner (707-716). updateNonClosingBalanceProof, open until the settle block (793), recovers the non-closer's counter-signature and the closer's balance-proof signature and requires each to match (797-815). Recovery goes through ECVerify.ecverify: ecrecover, then require a non-zero result (104-107). If no proof is stored for a side, settle accepts only a zero transferred amount for it (1641-1647), so payments a migrated partner signed return to that partner.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: ecverify only calls ecrecover and requires a non-zero result.
- Ruled out: path closed: safety_deprecation_switch is false, and closeChannel and updateNonClosingBalanceProof carry isOpen or a state check, not isSafe.
- Ruled out: an upgrade or admin fix: no EIP-1967 slot, no upgradeTo; the deprecation executor can only set the deprecation switch.
- Ruled out: channels already closed: channel 1 is Opened at the block.
- Ruled out: a fixed-gas issue: Solidity ecrecover forwards all gas; no replay exists, so evidence stays source.
- Ruled out: setTotalWithdraw recovers both participants' signatures; that separate hazard is not folded in.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
