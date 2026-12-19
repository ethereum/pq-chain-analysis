---
id: tokennetwork-ea92bd48-signature-rechecked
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
  address: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  name: TokenNetwork
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4#code
  copies: 2
  family: 4c461c57446e3e0f9cec219f328fab55
  upgradeable: 'no'
value:
  usd: 799
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Deprecate this network to stop new channels, and ask participants to settle open channels before partners
  move to real code.
evidence_level: source
checks:
- id: project
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  line: 1213
  has: https://github.com/raiden-network/raiden-contracts/issues/188
  says: the channel-settlement documentation links the Raiden Network contracts repository
  for: [notes, project]
- id: raiden
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  lines:
  - 8
  - 10
  has: Stores and manages all the Raiden Network channels
  says: the verified source names itself a Raiden Network token network
  for:
  - what
- id: deposits
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  lines:
  - 359
  - 373
  has: participant_state.deposit = total_deposit;
  says: deposited tokens are credited to the channel participant
  for:
  - what
  - whose
- id: close-recover
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  lines:
  - 534
  - 543
  has: require(non_closing_participant == recovered_non_closing_participant_address);
  says: closeChannel stores a balance proof with nonce above zero only if its signature recovers to the partner
  for:
  - evidence-1
  - justification
  - what
- id: update-recover
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  lines:
  - 635
  - 642
  has: require(closing_participant == recovered_closing_participant);
  says: updateNonClosingBalanceProof requires the closer's balance-proof signature to recover to the closer
  for:
  - evidence-2
  - justification
- id: update-window
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  line: 620
  has: require(channel.settle_block_number >= block.number);
  says: the update is possible only until the settle block
  for:
  - evidence-2
- id: ecverify-nonzero
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/lib/ECVerify.sol
  lines:
  - 34
  - 37
  has: require(signature_address != address(0x0));
  says: recovery uses ecrecover and reverts when it returns no address
  for:
  - evidence-1
  - what
- id: settle-zero
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  lines:
  - 1468
  - 1474
  has: if (participant.balance_hash == 0 &&
  says: with no stored proof, settle accepts only a zero transferred amount for that side
  for:
  - what
- id: no-proxy
  storage: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
  - justification
- id: open-channel
  call: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  fn: channels(uint256)(uint256,uint8)
  args:
  - 168
  is:
  - 500
  - 1
  says: channel 168 is in state Opened
  for:
  - action
  - evidence-3
  - what
- id: dai-balance
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  is: '798950400000000000000'
  says: the contract holds 798.95 DAI
  for:
  - what
- id: switch-off
  call: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  fn: safety_deprecation_switch()(bool)
  is: false
  says: the network is not deprecated
  for:
  - action
- id: executor
  call: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  fn: deprecation_executor()(address)
  is: '0xbBF11c2f66E1887681C902095CEfB1018C854c0f'
  says: the deprecation executor is set
  for:
  - action
- id: deprecate
  source: '0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4'
  file: data/source/raiden/TokenNetwork.sol
  lines:
  - 255
  - 258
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
- who: r-ea92bd48, the row's refuter
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Second refuter (D-028) agrees on every part: closeChannel and updateNonClosingBalanceProof recover
    a balance-proof signature taken as payment earlier; no ERC-1271, no proxy or upgrade; the only privileged key
    flips a deprecation switch that does not gate close or settle; channels 1, 142, 159 and 168 open and 58 closed
    but unsettled at the block. Both refuters agree; Claude read the sheet. CRITICAL, kept; waits for the study lead''s sign-off
    before filing.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenNetwork.sol:1213 links Raiden's repository; 534-543 and 635-642 recheck balance proofs, ECVerify rejects zero, and 1468-1474 settles absent proofs as zero; pinned checks hold."
  claims: "7efe549e2d571ac6588ae4b98c3e9835e79bb1663b50d0266eb8badf252f4119"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: raiden-network: TokenNetwork.sol:1213 reads \"https://github.com/raiden-network/raiden-contracts/issues/188\"; all 15 checks and the header facts hold on the node"
  claims: "be3f5fa26a0ac851075eba95d8d2e824d7cb1351b09a3d8f457b779dfd53e1e8"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Partner's proof recovered at close (534-543) and update (635-642) with plain ecrecover; payee cannot make it vouch; 798.95 DAI, switch off, channel 168 Opened checked."
  claims: "f2621f08f7229f2b12dd0754bcf8f63a80b35189f76a75a05d32f93ef3608776"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-read ok at the block; only copies changed, to 2, which matches the family's published in-use list"
  claims: "a6ba185124fa39eacd0d4fa9bc55438a00fc9503d88a13e0ccb1519f8d65d5ed"
related: []
---

## What happens

This Raiden token network holds DAI in channels. At close it checks again the partner's signature on the balance proof a participant took as payment, so real code at the partner's account returns the payments to it. Only the partner's own code could vouch, which the payee cannot make it do.

## Evidence

- [closeChannel](https://etherscan.io/address/0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4#code) accepts a balance proof only if its signature recovers to the partner.
- [updateNonClosingBalanceProof](https://etherscan.io/address/0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4#code) needs the closer's signature too, so a closer that migrates in the settle window blocks it.
- The [contract](https://etherscan.io/address/0xea92bd481e54bbb9bb6c927970a54e82ee26c6b4#code) has no proxy slot or upgrade function, and its channels are still open.

## Reviewer notes

### Mechanism

Participants deposit DAI into a channel (setTotalDeposit) and pay each other off-chain with signed balance proofs. closeChannel requires the closer's counter-signature (lines 519-528) and, when the proof's nonce is above zero, recovers the partner's balance-proof signature and requires it to equal the partner (535-543). updateNonClosingBalanceProof, open until the settle block (620), recovers the closer's balance-proof signature and requires it to equal the closer (635-642). Recovery goes through ECVerify.ecverify, which calls ecrecover and requires a non-zero result (ECVerify 34-37). If no proof is stored for a side, settleChannel only accepts a zero transferred amount for it (verifyBalanceHashData 1468-1474), so the payments it covered are refunded to the payer. Under EIP-8151, once the payer's account has real code the recovery returns nothing and the proof can never be submitted: a payee closing must use nonce 0, and a payer that closed with a stale proof and then migrates blocks the payee's update. An EIP-7702 delegation still recovers. State at block 26,438,999: channel_counter 169, many channels in state Opened (e.g. 168), safety_deprecation_switch false, 798.95 DAI held. Copies: 0x5b60 (WETH, switch false, 23 channels), 0x34ff (DAI, switch true, 208), 0x4261 (WETH, switch true, 0 channels), 0xe556 (test token, switch true, 6). The deprecation switch blocks only openChannel and setTotalDeposit; close, update and settle stay open on all copies.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Team attribution: TokenNetwork.sol:1213 links raiden-network/raiden-contracts; its header describes the Raiden Network channels it manages.
- Ruled out: an ERC-1271 or code-size branch: ECVerify (lines 5-40) only calls ecrecover.
- Ruled out: a path without the partner's signature: setTotalWithdraw recovers both participants' signatures (lines 408-421), itself needing the withdrawing participant's own signature; that migration hazard is separate and not folded in here.
- Ruled out: unused implementation: the address is not a proxy target; it holds its own channels (channel 168 Opened) and 798.95 DAI.
- Ruled out: an upgrade or admin fix: no EIP-1967 slot, no upgradeTo; the deprecation executor (an EOA, nonce 44) can only set the deprecation switch (lines 255-258).
- Ruled out: a fixed-gas issue: Solidity ecrecover forwards all gas; no replay exists for this family, so evidence stays source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: copies set to 2, the addresses running this code that hold value or were called in the 90 days to block 26,660,000, as the family's published list (#3669).
