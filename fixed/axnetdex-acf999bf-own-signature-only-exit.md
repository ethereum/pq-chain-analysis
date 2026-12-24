---
id: axnetdex-acf999bf-own-signature-only-exit
format: 2
title: AXNetDEX depositors with real code withdraw only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a depositor with real code does not vouch: the operator earns each fee, so it calls the
  wallet first.'
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  name: AXNETDEX
  label: AXNetDEX
  code: verified
  code_url: https://etherscan.io/address/0xacf999bfa9347e8ebe6816ed30bf44b127233177#code
  copies: 1
  admin: '0xb1c45187ec238431032ed0989b90d5c8acccabf4'
value:
  usd: 1784
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Call a depositor's wallet to vouch before sending its signed withdrawal; it has no other way out.
evidence_level: source
checks:
- id: withdraw-sig
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 133
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: adminWithdraw pays out only when the signature recovers to the user named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-admin
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 128
  has: function adminWithdraw(address token, uint amount, address user, uint nonce, uint8 v, bytes32 r, bytes32 s, uint
    feeWithdrawal) public onlyAdmin {
  says: the only withdrawal function is admin-only and takes the user's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: send
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 143
  has: assert(user.send(amount));
  says: ether is paid with a 2,300-gas send
  for:
  - notes
- id: no-fallback
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  lines:
  - 97
  - 99
  has: revert();
  says: the fallback reverts
  for:
  - notes
- id: eth-total
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  is: '839865800000000000'
  says: the contract holds 0.8399 ETH
  for:
  - evidence-2
  - whose
- id: eth-fee
  call: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x85705e200AC08C150bA560B5167078Ffcb4fCE0f'
  is: '127890611910038400'
  says: 0.1279 ETH of it is credited to the fee account; the rest to other depositors
  for:
  - evidence-2
  - whose
- id: gate
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  lines:
  - 105
  - 108
  has: require(msg.sender == owner || admins[msg.sender]);
  says: an admin is the owner or an account the owner listed; anyone else is refused
  for:
  - evidence-1
  - justification
  - what
- id: gate-trade
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 163
  has: bytes32[4] rs) public onlyAdmin
  says: trades are admin-only too
  for:
  - notes
- id: signed-sender
  call: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  data: '0x2295115b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014667d362bd30000000000000000000000000000b7354b2dfac5aece00f8ef51f16ad64808c1a081000000000000000000000000000000000000000000000000000000003d143e56000000000000000000000000000000000000000000000000000000000000001ca95e94e1ce17867989adb87d3233e3a106f6f4bf4e7099ba521ff5d00138d927600cd911a1da001e2205c8cbec1f10964e0ddf5c5d1a49b3af2e7b47920addd9000000000000000000000000000000000000000000000000000754499e2bf000'
  from: '0x4f10a5529128ec7ac3539470cb553acd57418597'
  at: 7031782
  is: 0x
  says: the last withdrawal found, one block earlier, passes when the admin sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  data: '0x2295115b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014667d362bd30000000000000000000000000000b7354b2dfac5aece00f8ef51f16ad64808c1a081000000000000000000000000000000000000000000000000000000003d143e56000000000000000000000000000000000000000000000000000000000000001ca95e94e1ce17867989adb87d3233e3a106f6f4bf4e7099ba521ff5d00138d927600cd911a1da001e2205c8cbec1f10964e0ddf5c5d1a49b3af2e7b47920addd9000000000000000000000000000000000000000000000000000754499e2bf000'
  from: '0x000000000000000000000000000000000000beef'
  at: 7031782
  reverts: true
  says: the same withdrawal reverts when another account sends it
  for:
  - evidence-1
  - justification
  - notes
- id: signed-tx
  tx: '0x1757830138f4c969def5742527235814f1dc1c8c8f187afc14a800b7c3627984'
  to: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  ok: true
  says: the last withdrawal found on chain
  for:
  - notes
- id: admin-now
  call: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  fn: admins(address)(bool)
  args:
  - '0x4f10a5529128ec7ac3539470cb553acd57418597'
  is: true
  says: the account that sent it is still an admin at the block
  for:
  - action
  - notes
- id: admin-code
  code: '0x4f10a5529128ec7ac3539470cb553acd57418597'
  is: empty
  says: that admin has no code, so it can still send transactions
  for:
  - action
  - notes
- id: fee-with
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  line: 139
  has: tokens[token][feeAccount] = safeAdd(
  says: a withdrawal credits its fee to feeAccount
  for:
  - notes
  - what
  - justification
  - action
- id: fee-trade
  source: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  file: AXNETDEX.sol
  lines:
  - 178
  - 181
  has: tokens[tradeAddresses[0]][feeAccount] = safeAdd(
  says: so does a trade
  for:
  - notes
  - justification
- id: fee-account
  call: '0xacf999bfa9347e8ebe6816ed30bf44b127233177'
  fn: feeAccount()(address)
  is: '0x85705e200AC08C150bA560B5167078Ffcb4fCE0f'
  says: the fee account at the block, which is not the sending admin
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-acf999bf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AXNetDEX exchange (verified). Deposits leave only through the admin-only adminWithdraw, which needs the
    depositor''s own ECDSA signature (line 133). There is no withdraw, emergency, inactivity, rescue or selfdestruct
    path, no ERC-1271, and the fallback reverts; ETH goes out by a 2,300-gas send. Moved signed-shortcut-lost LOW ->
    own-signature-only-exit INFORMATIONAL PQ-16, funds-locked. Holds 0.84 ETH: 0.13 ETH is the fee account''s and the
    rest depositors'', so ''mixed''. The owner is a live account without code. Dormant (no calls in 90 days). Candidate:
    whether the admin side still runs. The refuter agreed.'
- who: reader-31
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: adminWithdraw (AXNETDEX.sol:128-145) is the only payout,
    requires ecrecover == user (line 133), pays ETH by send; fallback reverts; no ERC-1271'
  claims: 3e3d0d33a56b0f8b19312400b2b60b45497d51988ddeb4d779fa833006d906ba
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the owner or an admin sends the one payout; the last real withdrawal passes from its admin and reverts from another account. No exit of the depositor's own. Checks re-ran ok."
  claims: "396403e5ee8ea3bf325b7617de1c1678cf8e9748acd939e6904edfc78e564a32"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an admin sends adminWithdraw for the operator, whose fee account earns its fee (fee-with, fee-account), so it calls the depositor's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23). The depositor has no exit of its own, so its money leaves only when the operator does this."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only an admin sends adminWithdraw, the one payout, which credits its fee to feeAccount (gate, fee-with, fee-account); the depositor has no exit of its own"
  claims: "dd23552a521322ebb0f7b474b476cad85d0057de51fb6251f849786b80ec39f8"
related: []
---

## What happens

AXNetDEX pays deposits out only through adminWithdraw, which an admin sends on the depositor's ECDSA signature, with a fee for the operator. For a depositor with real code it calls the depositor's wallet first, which vouches; without that the call refuses it and the balance stays locked.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0xacf999bfa9347e8ebe6816ed30bf44b127233177#code) can be sent only by an admin and reverts unless the signature recovers to the depositor; no other function pays out.
- The [contract](https://etherscan.io/address/0xacf999bfa9347e8ebe6816ed30bf44b127233177) holds 0.84 ETH, 0.13 ETH of it credited to the fee account.

## Reviewer notes

### Mechanism

deposit and depositToken credit tokens[token][msg.sender] (114-126). The only function that pays a balance out is adminWithdraw (128-149): it is onlyAdmin (105-108) and requires ecrecover to give the depositor (133), then pays ETH with user.send (143) or tokens with transfer. trade (163-183) and cancelOrder (186-191) are onlyAdmin too, need the users' signatures and only move balances inside the contract.

With real code at a depositor's account the recovery is empty and the call reverts. An admin sends the call for the operator, which earns its fee (below): a refused withdrawal costs it the fee, so it calls the depositor's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23. The depositor has no exit of its own, with or without a wait, so without that vouch the balance stays locked. No key is stored that could be replaced: the signer is the depositor itself.

What the operator earns: withdrawals (139, at most 5%) and trades (178, 181) credit fees to feeAccount, 0x85705e20 at the block; the owner can change it (110-112). The sending admin 0x4f10a552 is another account and the contract pays it nothing; the operator it sends for loses the fee when the check fails.

Use: the last withdrawal found is of 8 January 2019 (block 7,031,783; a lead from XATU). Its sender is still an admin and has no code, and nothing pauses the function, so withdrawals can be sent again. This answers the earlier question whether the admin side still runs: no guard is closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct withdrawal by the depositor: only adminWithdraw pays out (lines 114-191), and the fallback reverts (97-99).
- Ruled out: an owner path that moves a user's balance without its signature: setAdmin and changeFeeAccount only change roles (101-112).
- Ruled out: an ERC-1271 path for depositors with code: none in the source.
- Ruled out: no-vouch (the 2026-12-21 interim): the admin that sends adminWithdraw does it for the operator, which earns its fee and so loses by a refused call (the owner's sender rule, 2026-12-23).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: sorted for #4522: unfixed no-vouch, as only an admin sends the check; the question on the admin side is answered, and the card confirmed.
- 2026-12-23: moved to fixed/ under the owner's sender rule (#4933, #4935): the operator earns each withdrawal's fee, so it calls the depositor's wallet first; unfixed dropped.
