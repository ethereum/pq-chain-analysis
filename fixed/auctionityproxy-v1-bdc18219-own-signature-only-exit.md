---
id: auctionityproxy-v1-bdc18219-own-signature-only-exit
format: 2
title: Auctionity depositors whose accounts take real code lose their own withdrawal
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a depositor's account takes real code; then its signed withdrawal no longer
  recovers.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  name: AuctionityProxy_V1
  label: Auctionity
  code: verified
  code_url: https://etherscan.io/address/0xbdc18219ebb537557dc0c78b119b5659c575666f#code
  copies: 1
  upgradeable: 'yes'
  admin: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
value:
  usd: 700
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell depositors to withdraw before moving their accounts to real code, or pay them through an owner upgrade.
evidence_level: source
checks:
- id: route
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: getDelegate_V1(bytes4)(address)
  args:
  - '0x6fc60a5e'
  is: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  says: the proxy routes withdrawalVoucher_V1 to the verified AuctionityDeposit_V1
  for:
  - evidence-1
  - what
- id: dep-sig
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityLibraryDecodeRawTx_V1.sol
  lines:
  - 240
  - 243
  has: withdrawalSigner = getSignerFromSignedRawTxRLPItem_V1(
  says: the withdrawing depositor is the signer recovered from its own signed transaction
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-sig
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityLibraryDecodeRawTx_V1.sol
  line: 284
  has: return ecrecoverSigner_V1(keccak256(_rawTx), _rsvTx, 0);
  says: that signer is recovered with ecrecover over the transaction's hash
  for:
  - evidence-1
  - justification
  - what
- id: oracle-check
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityDeposit_V1.sol
  lines:
  - 239
  - 247
  has: withdrawalVoucherOracleSignatureVerification_V1(
  says: the withdrawal also needs the oracle's voucher
  for:
  - what
- id: pay
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityDeposit_V1.sol
  lines:
  - 249
  - 255
  has: address(uint160(_withdrawalSigner)).send(_withdrawalAmount),
  says: the amount is sent to the recovered depositor with send and its deposit debited
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityDeposit_V1.sol
  lines:
  - 92
  - 98
  has: address _user = msg.sender;
  says: ETH sent in is credited to the sender's own deposit
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  is: '388000000000005846'
  says: the contract holds about 0.388 ETH
  for:
  - evidence-2
  - whose
- id: depositor
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: getBalanceEth_V1(address)(uint256)
  args:
  - '0xf4b82ac7393ba48ca5a53d130573b5e038f628fe'
  is: '143426000000000000'
  says: one depositor is credited about 0.143 ETH
  for:
  - evidence-2
  - whose
- id: owner
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: contractOwner()(address)
  is: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  says: the contract owner at the block
  for:
  - admin
- id: owner-nonce
  nonce: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - action
  - upgradeable
  - what
- id: upgrade
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: getDelegate_V1(bytes4)(address)
  args:
  - '0xfbe190df'
  is: '0xaf8d5ddd38a7cf7ba909c62b67a18a018a0ccd66'
  says: the owner-only selector update is routed, so the owner can replace code
  for:
  - action
  - upgradeable
  - what
- id: upgrade-owner-only
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: updateProxyFallbackContract_V1(address)()
  args:
  - '0xd75ff5435a94a5a35b641d455296af90875068b1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: updateProxyFallbackContract_V1 Contract owner
  says: re-routing is owner-only
  for:
  - action
  - admin
  - upgradeable
  - what
- id: last-withdrawal
  tx: '0x45aa87ed2f484ba9759dd7e5258a3a05a1b688ae0df936642f3b8d813b5fe3ba'
  to: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  ok: true
  says: a successful withdrawalVoucher_V1 call (0x6fc60a5e) at block 8,069,357, July 2019
  for:
  - evidence-3
  - what
- id: voucher-open
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityDeposit_V1.sol
  lines:
  - 203
  - 206
  has: 'function withdrawalVoucher_V1( bytes memory _withdrawalVoucherData, bytes memory _signedRawTxWithdrawal ) public {'
  says: withdrawalVoucher_V1 has no caller check, so the depositor may send it itself
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bdc18219, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Auctionity proxy (v1), a second issue on the address: a depositor whose account takes real code
    can no longer produce the ECDSA signature that withdrawalVoucher_V1 recovers for its own withdrawal, and there
    is no ERC-1271 path or direct call doing the same act; the owner could route a new payout path by upgrade. PQ-16
    (own-signature-only-exit), INFORMATIONAL, a different root issue from the address''s signed-shortcut-lost card
    and its rotate-signer finding (those concern the oracle''s key). Its latest known use is in July 2019. The refuter
    agreed.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawalVoucher_V1 (AuctionityDeposit_V1.sol:203-255) pays only the ecrecover'd depositor via send; no direct withdrawal, ERC-1271 or timed exit exists; checks pass on node."
  claims: "e42c6980b7b82379936db1153ee744adabadb22aae55fc5280b2f5bd75046b8f"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends withdrawalVoucher_V1 itself (no caller check: voucher-open) after its own wallet vouches for its signed withdrawal, and the send pays it in its own transaction (pay), which does not lock under the owner's #3455 ruling. The oracle's voucher is that key's own card."
related: []
---

## What happens

Auctionity's deposit contract repays a depositor on its own signed withdrawal and an oracle voucher. If the depositor's account takes real code, that signature fails; an EIP-7702 delegation still works. The owner can re-route the code. Its latest known such withdrawal was in July 2019.

## Evidence

- [withdrawalVoucher_V1](https://etherscan.io/address/0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54#code) pays the address recovered from the depositor's signed withdrawal, with a 2,300-gas send.
- [The contract](https://etherscan.io/address/0xbdc18219ebb537557dc0c78b119b5659c575666f#code) holds 0.39 ETH; one depositor alone is credited 0.14 ETH.
- [A withdrawal](https://etherscan.io/tx/0x45aa87ed2f484ba9759dd7e5258a3a05a1b688ae0df936642f3b8d813b5fe3ba) through withdrawalVoucher_V1, its latest known use, July 2019.

## Reviewer notes

### Mechanism

The address is a selector proxy: its fallback delegate-calls delegates[selector] (AuctionityLibrary_V1, _callDelegated_V1). withdrawalVoucher_V1 (0x6fc60a5e) routes to AuctionityDeposit_V1 at 0x31b3df6d (lines 203-272). It decodes the depositor's signed Auctionity-chain transaction calling withdrawalEth_V1 (DecodeRawTx lines 220-251) and recovers its sender with ecrecover (line 240, via lines 273-284 and 270), requires that address to hold the amount (lines 234-237), requires the oracle's voucher over this contract, that address, the amount and the transaction hash (lines 239-247, 280-306), then sends the amount to the recovered address with send (2,300 gas) and debits its deposit (lines 249-255). Deposits credit msg.sender (lines 92-98). No public function of the deposit code pays a depositor without this path. Under EIP-8151 a depositor whose account has real code gets no address back from ecrecover, so the balance check fails. The owner (a live EOA) can re-route selectors and the fallback.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same root issue as the oracle notice on this address: that card is about the oracle's key (rotatable by transferOracle_V1); this one is the depositor's own key, which no function can replace.
- Ruled out: an ERC-1271 path for a depositor with code: none; the signer is taken from ecrecover only (DecodeRawTx lines 270, 284).
- Ruled out: a direct withdrawal by the depositor: the deposit code has no public function that pays a depositor without its signed transaction (depositEth, receiveDepotEth_V1, getDepotEth, getBalanceEth_V1, withdrawalVoucher_V1, auctionEndVoucher_V1).
- Ruled out: another party acting for the depositor: selector 0x12bc14bf routes to the unverified fallback 0xd75ff543, which a decompiler reads as an oracle-signed payout with a 2,300-gas transfer to an address in its data; it paid 0.01 ETH in March 2021 (tx 0xf367dda8). The oracle, or the owner by an upgrade, may still pay a migrated depositor; left unwritten since the code is unverified.
- Ruled out: a signature another party relies on: the depositor's withdrawal pays only the depositor; nobody else loses if it stops recovering.
- Ruled out: a fixed gas amount: solc 0.5.4's ecrecover forwards all gas.
- Ruled out: a lead for the reader: auctionEndVoucher_V1 also recovers the winning bidder's signed bid (DecodeRawTx line 41) and pays the seller with a 2,300-gas send.
- Ruled out: the dormancy: paused() is false; the latest known withdrawalVoucher_V1 call is of July 2019, the latest known call of any kind an oracle-signed payout of May 2021 (tx 0x24031937).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/ under the owner's 2,300-gas ruling (#3455): the holder sends its own exit.
