---
id: auctionityproxy-v1-bdc18219-rotate-signer-before-migrating
format: 2
title: Auctionity deposits stop paying out if its oracle moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle's account takes real code, and the owner or the oracle can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  name: AuctionityProxy_V1
  label: Auctionity
  code: verified
  code_url: https://etherscan.io/address/0xbdc18219ebb537557dc0c78b119b5659c575666f#code
  copies: 2
  family: 904c7f6d660bfc798b3ca7a643621b03
  upgradeable: 'yes'
  admin: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
value:
  usd: 700
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle key with transferOracle_V1 before moving the oracle's account to real code.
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
- id: ecdsa
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityDeposit_V1.sol
  lines:
  - 287
  - 289
  has: return delegatedSendGetOracle_V1(
  says: a withdrawal voucher counts only when its recovered signer equals the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-auction
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityDeposit_V1.sol
  line: 613
  has: return delegatedSendGetOracle_V1() == AuctionityLibraryDecodeRawTx_V1.ecrecoverSigner_V1(
  says: an auction end voucher counts only when its recovered signer equals the stored oracle
  for:
  - what
- id: rec
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityLibraryDecodeRawTx_V1.sol
  line: 270
  has: ecrecoverAddress = ecrecover(_hashTx, uint8(v), r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: pay
  source: '0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54'
  file: AuctionityDeposit_V1.sol
  lines:
  - 239
  - 255
  has: _subDepotEth_V1(_withdrawalSigner, _withdrawalAmount);
  says: after the oracle check the withdrawal is sent and the deposit debited
  for:
  - evidence-1
- id: oracle
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: oracle()(address)
  is: '0x6e2c6f4460c53ba7eabcb85777334fbcf59c3432'
  says: the stored oracle key
  for:
  - what
- id: oracle-code
  code: '0x6e2c6f4460c53ba7eabcb85777334fbcf59c3432'
  is: empty
  says: the oracle's account has no code at the block
  for:
  - notes
- id: oracle-nonce
  nonce: '0x6e2c6f4460c53ba7eabcb85777334fbcf59c3432'
  is: 0
  says: the oracle has never sent a transaction; it signs off chain
  for:
  - notes
- id: route-rotate
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: getDelegate_V1(bytes4)(address)
  args:
  - '0x37ae1dbc'
  is: '0x9efcdef8a53180e7e5d158f284c68e61634b9475'
  says: the proxy routes transferOracle_V1 to the verified AuctionityOracable_V1
  for:
  - action
  - evidence-2
  - what
- id: rotate
  source: '0x9efcdef8a53180e7e5d158f284c68e61634b9475'
  file: AuctionityOracable_V1.sol
  lines:
  - 52
  - 57
  has: isOracle_V1() || delegatedSendIsContractOwner_V1(),
  says: transferOracle_V1 lets the oracle or the owner set a new oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-check
  source: '0x271ac7f4dd1bef0de962de01fd0ea6330a28cbd6'
  file: AuctionityOwnable_V1.sol
  line: 39
  has: return msg.sender == contractOwner;
  says: the owner check compares the caller with the stored contract owner
  for:
  - evidence-2
- id: owner
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: contractOwner()(address)
  is: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  says: the contract owner at the block
  for:
  - admin
  - evidence-2
- id: owner-code
  code: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-can
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: transferOracle_V1(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  is: ''
  says: the owner can replace the oracle key with one call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: other-cannot
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: transferOracle_V1(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Is not Oracle or Owner
  says: an address that is neither the owner nor the oracle cannot
  for:
  - evidence-2
  - what
- id: paused
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - notes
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
  says: the contract holds about 0.388 ETH of deposits
  for:
  - whose
- id: owner-nonce
  nonce: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  min: 1
  says: the owner is a live EOA that has sent transactions
  for:
  - upgradeable
  - what
- id: upgrade
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: getDelegate_V1(bytes4)(address)
  args:
  - '0xfbe190df'
  is: '0xaf8d5ddd38a7cf7ba909c62b67a18a018a0ccd66'
  says: 'updateSelectors_V1 (owner-only) is routed: the owner can replace code'
  for:
  - admin
  - upgradeable
- id: upgrade-owner-only
  call: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  fn: updateProxyFallbackContract_V1(address)()
  args:
  - '0xd75ff5435a94a5a35b641d455296af90875068b1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: updateProxyFallbackContract_V1 Contract owner
  says: re-routing is owner-only
  for:
  - admin
  - upgradeable
- id: last-payout
  tx: '0x24031937ae23933e08939f69311ca22830fa585b22ad1d10e7c6e33899ad801a'
  to: '0xbdc18219ebb537557dc0c78b119b5659c575666f'
  ok: true
  says: the latest call the explorer lists, an oracle-signed withdrawal (0x12bc14bf) of May 2021
  for:
  - what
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
  verdict: refuted
  note: 'disagree: what/justification: the card does not state the dormancy: no voucher recovery since block 12,504,344
    (2021) and 0 calls in 90 days; it should say the deposit service has been idle since 2021 while the owner could
    restart it; facts (upgradeable): established, not ''not established'': the owner (0x4add…677b, live) can re-route
    any selector with updateSelectors_V1/addSelectors_V1 and change the fallback; upgradeable yes, admin the owner;
    open (not this card): depositors'' own signatures are recovered  (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the root issue rotate-signer-before-migrating (PQ-17): Auctionity''s deposit proxy (verified
    library code) pays withdrawals and settles auctions only on vouchers whose ECDSA recovery equals the stored
    oracle; the older fallback withdrawal 0x12bc14bf checks the same key. The owner or the oracle can install a
    new key with transferOracle_V1: a migration notice, re-rated from the old LOW to INFORMATIONAL, impact liveness.
    The refuter objected that the card did not state dormancy and that upgradeability is established; the reader
    agreed, added that the latest call the explorer lists is a payout of May 2021, and set upgradeable yes with
    the owner as admin (re-routing selectors and the fallback is owner-only), each with the refuter''s checks. The
    refuter''s third point, that a withdrawal also recovers the depositor''s own signature, is a separate issue:
    a row is added for it.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vouchers are paid only on an ecrecover match with the stored oracle (AuctionityDeposit_V1.sol:287, 613); owner or oracle rotates it via transferOracle_V1 (call from owner passes)"
  claims: "f21af383d464351b9f319ee537a41b823f81aece7911d2299a77853e92d240d2"
related: []
---

## What happens

Auctionity's deposit contract pays withdrawals and settles auctions on vouchers its oracle signs. If the oracle takes real code, its vouchers fail; an EIP-7702 delegation keeps working. The owner or oracle can set a new key; the owner can restart it. Its latest known payout was in May 2021.

## Evidence

- [withdrawalVoucher_V1](https://etherscan.io/address/0x31b3df6d528d4aecd75839a38bb1650d3d7d4a54#code) pays a withdrawal only when the ECDSA signer of the voucher is the stored oracle.
- [transferOracle_V1](https://sourcify.dev/#/lookup/0x9efcdef8a53180e7e5d158f284c68e61634b9475) lets the owner or the current oracle set a new oracle key.

## Reviewer notes

### Mechanism

The address is a selector proxy: its fallback looks up delegates[selector] and delegate-calls it (AuctionityLibrary_V1, _callDelegated_V1). withdrawalVoucher_V1 (0x6fc60a5e) routes to AuctionityDeposit_V1 at 0x31b3df6d. It decodes the user's signed Auctionity-chain withdrawal, checks the deposit, then withdrawalVoucherOracleSignatureVerification_V1 (lines 280-306) recovers the voucher's signer with ecrecover over this contract, user, amount and withdrawal hash and compares it with the stored oracle (read through delegatedSendGetOracle_V1). On a match it sends the amount and debits the deposit (lines 249-255). auctionEndVoucher_V1 checks the oracle the same way (lines 598-637). transferOracle_V1 (0x37ae1dbc) routes to 0x9efcdef8: the current oracle or the contract owner (0x271ac7f4: msg.sender == contractOwner) sets a new non-zero oracle. At the block: oracle 0x6e2c6f44 has no code and a nonce of 0 (it signs off chain); owner 0x4add46c2 has no code; the contract is not paused; a call of transferOracle_V1 from the owner succeeds and from another address reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: the comparison is a plain equality with the ecrecover result (lines 287-305 and 613-635).
- Ruled out: a signature another party relies on (rechecked later): the oracle's message names this contract, the user, the amount and the withdrawal hash, not the oracle key, and a withdrawal is marked used only when paid (line 258), so after a rotation the new oracle can sign the same withdrawal again.
- Ruled out: a fixed gas amount: solc 0.5.4's ecrecover forwards all gas, and the fallback code's only staticcall forwards gas; the dossier lists no replays.
- Ruled out: a direct path for the oracle: none; it only signs off chain.
- Ruled out: depositors: withdrawalVoucher_V1 also recovers the depositor's signed Auctionity-chain transaction and pays that address (DecodeRawTx lines 240 and 284), so a depositor whose account takes real code loses that path. The proxy's unverified fallback code (0xd75ff543) has a second oracle-signed voucher function (selector 0x12bc14bf, used in 2021) that a decompiler reads as paying without the depositor's signature. A separate notice for depositors is left to the reader.
- Ruled out: copies: the dossier counts two addresses in the family but names no other; none found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
