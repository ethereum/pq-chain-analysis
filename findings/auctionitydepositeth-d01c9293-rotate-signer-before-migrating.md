---
id: auctionitydepositeth-d01c9293-rotate-signer-before-migrating
format: 2
title: Auctionity deposit oracle must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the oracle account moves to real code; the owner can set a new oracle first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  name: AuctionityDepositEth
  label: 'Auctionity: Old Address'
  code: verified
  code_url: https://etherscan.io/address/0xd01c92937400dd1ece24992b1dc44aeaa47ae72a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
value:
  usd: 2880
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setOracle with a new oracle key before the current oracle account moves to real code.
evidence_level: source
checks:
- id: wd-oracle
  source: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  file: AuctionityDepositEth.sol
  line: 922
  has: return oracle == AuctionityLibraryDecodeRawTx.ecrecoverSigner(
  says: a withdrawal voucher counts only if its ECDSA signer equals the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: ae-oracle
  source: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  file: AuctionityDepositEth.sol
  line: 1179
  has: return oracle == AuctionityLibraryDecodeRawTx.ecrecoverSigner(
  says: an auction end voucher counts only if its ECDSA signer equals the stored oracle
  for:
  - evidence-1
  - what
- id: setoracle
  source: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  file: AuctionityDepositEth.sol
  lines:
  - 785
  - 786
  has: function setOracle(address _oracle) public isOwner {
  says: the owner can replace the oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  file: AuctionityDepositEth.sol
  line: 839
  has: if(!addDepotEth(msg.sender, _amount)) {
  says: deposited ETH is credited to the depositing user
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  is: '1596117719000000010'
  says: the contract holds about 1.6 ETH
  for:
  - what
  - whose
- id: oracle
  call: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  fn: oracle()(address)
  is: '0x6e2c6f4460c53ba7eabcb85777334fbcf59c3432'
  says: the oracle key is set
  for:
  - evidence-1
- id: oracle-code
  code: '0x6e2c6f4460c53ba7eabcb85777334fbcf59c3432'
  is: empty
  says: the oracle account has no code today
  for:
  - evidence-1
- id: owner
  call: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  fn: owner()(address)
  is: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  says: the owner that can call setOracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x4add46c2268402f2cd30b2e837ab7a3cdc70677b'
  is: 27
  says: the owner has sent transactions
  for:
  - evidence-2
- id: maint
  call: '0xd01c92937400dd1ece24992b1dc44aeaa47ae72a'
  fn: maintenanceLock()(bool)
  is: false
  says: the signed paths are not locked for maintenance
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d01c9293, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AuctionityDepositEth (verified): withdrawals and auction settlements pay only against vouchers
    the stored oracle signs with ECDSA, no ERC-1271 path; the owner (a live account) can replace the oracle with
    setOracle and void vouchers: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. A depositor-signature
    path (withdrawals pay to the address recovered from the depositor''s own signed transaction) is a separate issue
    for its own row. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 922 and 1179 compare ecrecoverSigner with the stored oracle; setOracle (785-786) is owner-only; owner has no code; maintenanceLock false; only send() paths pay ETH."
  claims: "ca0066a965292258fbc6d5204e67fc96e6a8297088a7ccd0dc6ea677bcc21a8c"
related: []
---

## What happens

This contract holds users' ETH deposits and pays withdrawals and auction settlements only against a voucher signed with ECDSA by the stored oracle key. If the oracle account moves to real code, vouchers stop counting until the owner sets a new oracle; an EIP-7702 delegation keeps working.

## Evidence

- [Withdrawals and auction settlements](https://etherscan.io/address/0xd01c92937400dd1ece24992b1dc44aeaa47ae72a#code) compare the ECDSA signer with the stored oracle.
- [setOracle](https://etherscan.io/address/0xd01c92937400dd1ece24992b1dc44aeaa47ae72a#code) lets the owner, an account without code, replace the oracle.

## Reviewer notes

### Mechanism

withdrawalVoucher decodes a user-signed raw transaction for the Auctionity chain, then withdrawalVoucherOracleSignatureVerification (lines 913-939) requires that ecrecover of an eth_sign hash over this address, the user, the amount and the voucher hash equals the stored oracle (line 922). auctionEndVoucher does the same through auctionEndVoucherOracleSignatureVerification (line 1179) before transferring the token and the winner's deposit. setOracle (lines 785-787) is owner-only and writes the oracle. At block 26,438,999 the oracle is 0x6e2c6f4460c53ba7eabcb85777334fbcf59c3432 (no code, nonce 0, an off-chain signing key), the owner is 0x4add46c2268402f2cd30b2e837ab7a3cdc70677b (no code, nonce 27), and neither the maintenance nor the migration lock is set. The contract has no owner function that moves ETH out, so deposits leave only through these two signed paths.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an oracle with code: ecrecoverSigner (lines 509-531) calls ecrecover only.
- Ruled out: a rated issue for vouchers already handed out (signature checked again later): the owner can void and reissue them by setOracle without the oracle migrating, and nothing leaves the contract when a voucher fails, so a migrating oracle adds nothing a party relies on.
- Ruled out: a fixed gas amount: the scan records no constant gas for the recovery and the dossier lists no replay; the contract is compiled with solidity ^0.4.24 and ecrecover is the Solidity builtin.
- Ruled out: a paused or closed path: maintenanceLock and migrationLock are both false at the block.
- Ruled out: a separate notice sits beside this one: withdrawalVoucher pays a deposit only to the address recovered from the user's own signed raw transaction (lines 876, 900), so a depositor whose account takes real code cannot withdraw; that is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
