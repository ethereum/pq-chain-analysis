---
id: ethbridge-d40ffe9b-fixed-signer
format: 2
title: EthBridge users cannot bridge in if its fixed canister key takes code
status: candidate
severity: CRITICAL
justification: 'Users submit the canister''s voucher; its account cannot vouch in their transaction, and the key is immutable.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  name: EthBridge
  code: verified
  code_url: https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code
  copies: 2
  family: 496eb5b12890594133571ccc9bb31aba
  upgradeable: 'no'
value:
  usd: 9238
  whose: mixed
  basis: held
activity:
  txs_90d: 15
impact: funds-locked
unfixed: third-party
action: Before 0x0cd939706e49d8efe297cafc365f1d4a6d9622ca takes real code, redeem vouchers and move the pool to
  a new bridge.
evidence_level: source
checks:
- id: canister
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1667
  has: address immutable public CANISTER;
  says: CANISTER is immutable
  for:
  - justification
  - what
- id: comment
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1674
  has: '@param canister Address of the icp canister'
  says: the key belongs to an ICP canister
  for:
  - what
- id: rec
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1714
  has: address signer = ECDSA.recover(messageHash, signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1715
  has: if (signer != CANISTER) revert AddressMismatch(CANISTER, signer);
  says: the recovered address must be CANISTER
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  lines:
  - 1522
  - 1525
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an error, so the call reverts
  for:
  - evidence-1
  - what
- id: pay
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1723
  has: SafeERC20.safeTransfer(ERC20(token), account, amountToBridge);
  says: bridgeIn pays the account from the pool
  for:
  - action
  - what
- id: out
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1792
  has: SafeERC20.safeTransferFrom(ERC20(token), _msgSender(), address(this), value);
  says: bridgeOut pulls users' tokens into the pool
  for:
  - whose
- id: feew
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  lines:
  - 1763
  - 1768
  has: SafeERC20.safeTransfer(ERC20(token), feeReceiver, balance);
  says: feeWithdraw moves only the booked fees
  for:
  - what
- id: disc
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: EthBridge.sol
  line: 1739
  has: SafeERC20.safeTransfer(ERC20(DISCOUNT_TOKEN), _msgSender(), value);
  says: withdrawDiscountToken returns only a caller's own discount-token deposit
  for:
  - what
- id: cancall
  call: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  fn: CANISTER()(address)
  is: '0x0cd939706e49d8efe297cafc365f1d4a6d9622ca'
  says: the canister key at the block
  for:
  - action
  - what
- id: cancode
  code: '0x0cd939706e49d8efe297cafc365f1d4a6d9622ca'
  is: empty
  says: the canister's address holds no code
  for:
  - evidence-2
- id: cannonce
  nonce: '0x0cd939706e49d8efe297cafc365f1d4a6d9622ca'
  is: 0
  says: the canister's address has never sent a transaction
  for:
  - evidence-2
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  is: '8920932517'
  says: the bridge holds 8,920.93 USDT
  for:
  - evidence-3
  - whose
- id: fees
  call: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  fn: bridgeBalance(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '2359869557'
  says: 2,359.87 USDT of it are booked fees; the rest is users' bridged tokens
  for:
  - evidence-3
  - whose
- id: tx1
  tx: '0x16c9a5d30f025f2393d565084d877efe89797ab5ab22a0c7ae8dd690d83fe72c'
  to: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  ok: true
  says: a real bridge-in on this address succeeded
  for:
  - evidence-2
  - what
- id: open-in
  source: '0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413'
  file: 'EthBridge.sol'
  line: 1696
  has: 'function bridgeIn(address account, uint256 value, address token, uint256 nonce, bytes memory signature) public payable {'
  says: bridgeIn is public with no sender check
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-d40ffe9b, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthBridge: bridgeIn trusts the immutable CANISTER key with plain ecrecover, so the 8,921 USDT
    pool locks for bridge-ins once that key takes real code; fee and discount-token exits stay open. Re-rated HIGH
    to INFORMATIONAL, PQ-17. Candidate (who holds ADMIN_ROLE is a question). The address''s sender-gas-limits card
    is separate. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "a4009fda3dbdbb5478724ec79980928019a3ee285623967d8776bebd550ea9d6"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 16 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "a35cf4187d9e13e196e449e0dfe3d946f76a15a3a30b1d1a0722da5f154bfef7"
related: []
---

## What happens

Bridge-ins pay out pooled tokens only on a voucher signed with ECDSA by CANISTER, a key fixed at deployment; anyone submits it. If that account takes real code, it recovers nothing in the user's transaction (EIP-7702 still works), so bridge-ins stop and the pool locks.

## Evidence

- [bridgeIn](https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code) recovers the voucher's ECDSA signature and reverts unless it is CANISTER.
- [A real bridge-in](https://etherscan.io/tx/0x16c9a5d30f025f2393d565084d877efe89797ab5ab22a0c7ae8dd690d83fe72c) succeeded; CANISTER holds no code and has never sent a transaction.
- [The bridge](https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413) holds 8,920.93 USDT, of which 2,359.87 USDT are fees.

## Reviewer notes

### Mechanism

The constructor (lines 1675-1688) sets the immutable CANISTER (declared line 1667, assigned line 1686; the comment at line 1674 calls it the ICP canister's address). bridgeOut (lines 1776-1794) pulls a user's tokens into this contract and books the fee in bridgeBalance. bridgeIn (lines 1696-1726) hashes (account, value, token, nonce, chainid), refuses a used voucher, recovers the signature with OpenZeppelin ECDSA.recover (line 1714; ecrecover at line 1522, a zero result is an error at lines 1523-1525) and reverts unless it equals CANISTER (line 1715); it then pays the account from the pool (line 1723). feeWithdraw (lines 1763-1770) moves only bridgeBalance, the fees, to feeReceiver under ADMIN_ROLE; withdrawDiscountToken (lines 1730-1741) returns a caller's own discount-token deposit. No other function sends pooled tokens out. Amended text: bridgeIn takes any caller (open-in); the canister's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a canister with code: bridgeIn compares only the recovered address (lines 1714-1715).
- Ruled out: a setter or upgrade: CANISTER is immutable (line 1667) and the contract is not a proxy (tool: upgradeable no).
- Ruled out: a rated rechecked-voucher finding: the canister signs a voucher after the user's bridge-out on the other chain, as a fixed operator signing withdrawals; the user takes no step on the voucher that it cannot undo.
- Ruled out: breaks under the change alone, as this card: replay 0x839e0f56d1d115202f346503393f47f13760c6ea724c7800518d32e43de1fe17 fails under EIP-8151 with nobody migrating on its sender's gas limit; that is the separate sender-gas-limits finding on this address, not this notice.
- Ruled out: that this card speaks for the other copy: the second address running this code has its own state.

### Questions

- Who holds ADMIN_ROLE (0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775) on 0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413 at block 26,438,999 (RoleGranted/RoleRevoked logs), so the card can say the fees still leave by feeWithdraw?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
