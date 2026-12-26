---
id: transfercontract-2df5b3f3-7702-own-key-only
format: 2
title: This account's funds lock if it takes its transfer logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation or
  move funds first.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2df5b3f3988a2ad76cc80a92f1d436b309947635'
  name: TransferContract
  code: verified
  code_url: https://etherscan.io/address/0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192#code
  copies: 3
  family: '0x0859d89095aef1445b4ed2ce27d381a5c771ee97273016669d0eaf16236b6c12'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the account's funds out, before this account takes this logic as real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x2df5b3f3988a2ad76cc80a92f1d436b309947635'
  is: delegation
  target: '0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192'
  says: the account's code is an EIP-7702 delegation to the verified TransferContract logic
  for:
  - action
  - evidence-2
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x2df5b3f3988a2ad76cc80a92f1d436b309947635'
  is: 1
  says: the account is an EOA with a nonce of 1
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2df5b3f3988a2ad76cc80a92f1d436b309947635'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2df5b3f3988a2ad76cc80a92f1d436b309947635'
  is: '50000'
  says: the account holds 0.05 USDC
  for:
  - evidence-2
- id: ctr
  call: '0x2df5b3f3988a2ad76cc80a92f1d436b309947635'
  fn: get_nonce()(uint256)
  is: '1'
  says: one signed batch has run on this account
  for:
  - evidence-3
- id: name
  source: '0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192'
  file: transfer.sol
  line: 6
  has: contract TransferContract {
  says: the verified logic is TransferContract
  for:
  - name
  - what
- id: recover
  source: '0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192'
  file: transfer.sol
  line: 32
  has: address from = ECDSA.recover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: own
  source: '0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192'
  file: transfer.sol
  line: 33
  has: require(from == address(this), "Invalid signature");
  says: the signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: loop
  source: '0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192'
  file: transfer.sol
  lines:
  - 34
  - 37
  has: execute_transfer(transfers[i]);
  says: after the check the batch's calls run
  for:
  - evidence-1
  - what
- id: call
  source: '0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192'
  file: transfer.sol
  line: 41
  has: '(bool success,) = transfer.to.call{value: transfer.value}(transfer.data);'
  says: each call sends value and data from the account
  for:
  - evidence-1
- id: fallback
  source: '0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192'
  file: transfer.sol
  lines:
  - 46
  - 47
  has: fallback() external payable {}
  says: receive and fallback only accept ETH and move nothing
  for:
  - what
- id: tx
  tx: '0x6ada0243265ffd37d535b6c27820b2867faa7a0a6a349cdb20fbb528b63ffff9'
  to: '0x1bff7e91d3974fdee7238aab9e5cdf061c7b3d05'
  ok: true
  says: the multicall that ran this account's signed batch succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-2df5b3f3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account running TransferContract: its only signed path runs a batch when the signature
    recovers to the account itself. PQ-20 migration notice, INFORMATIONAL from LOW, impact funds-locked (holds 0.05
    USDC, no ETH). Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: account delegates to TransferContract; execute_batch_transfer requires recovery to address(this) (line 33); no ERC-1271; EIP-3607 cited at a commit"
  claims: "52ec07907b583f71a838f91d1be30ab737eab37c66ac539c44c2751e9f8eac79"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks re-run; source checks not (only Blockscout has it, no answer). Copies is now 3, each account read on the node."
  claims: "7830824ee8351ca50574e094ed04c3ba363102ec38a180fc30239916a919f36f"
related: []
---

## What happens

This account runs a small transfer logic through an EIP-7702 delegation, which keeps working. Its only signed path runs transfers when the signature recovers to the account itself. As real code it could not sign for itself, and EIP-3607 stops it sending: its funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xaa2c8cc0cdcf6edf67c6782a9870ccd71efd0192#code) runs a batch of calls only when the ECDSA signer is the account itself.
- The [account](https://etherscan.io/address/0x2df5b3f3988a2ad76cc80a92f1d436b309947635) delegates to this logic and holds 0.05 USDC and no ETH.
- It used the signed path once, in [this transaction](https://etherscan.io/tx/0x6ada0243265ffd37d535b6c27820b2867faa7a0a6a349cdb20fbb528b63ffff9).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to TransferContract 0xaa2c...0192. execute_batch_transfer (transfer.sol, lines 23-38) hashes the chain id, the stored nonce and the batch, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover with all gas), requires it to equal address(this) (line 33), bumps the nonce and runs each call with its value (line 41). receive and fallback (lines 46-47) only accept ETH. There is no other function, no stored key and no ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, its own key would recover nothing, and EIP-3607 would stop it sending, so nothing could move what it holds. Its signed counter is 1: the one signed batch was transaction 0x6ada0243 (block 23,296,279), sent by 0x3c41...6018 through a multicall at 0x1bff...3d05 that ran the same batch on three accounts delegated to this logic.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: another key or ERC-1271: the logic has no stored key and no other function; it compares the recovered address with address(this) only (line 33).
- Ruled out: a direct path: receive and fallback (lines 46-47) only take ETH; as real code the account cannot send transactions (EIP-3607).
- Ruled out: breaks-by-itself: ECDSA.recover calls ecrecover with all gas; the family has no replays and the account had no calls in 90 days.
- Ruled out: unused-implementation: this is a live account (nonce 1, signed counter 1), not the logic; other accounts delegating to the same logic are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
