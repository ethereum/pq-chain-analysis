---
id: transfercontract-b007f914-7702-own-key-only
format: 2
title: Account's funds lock if it takes its TransferContract logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb007f914457269209d37a54dd78543bd541d8328'
  name: TransferContract
  code: verified
  code_url: https://etherscan.io/address/0xb55387309203aeabb56339da3c4c0fa3e7a04a96#code
  copies: 1818
  family: '0x16b450e308167ff00439ff34cbab34f3cff76a871b1725be7ebac7ef882e3ac2'
value:
  usd: 607
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell TransferContract holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0xb007f914457269209d37a54dd78543bd541d8328'
  is: delegation
  target: '0xb55387309203aeabb56339da3c4c0fa3e7a04a96'
  says: the account's code is an EIP-7702 delegation to the verified TransferContract logic
  for:
  - evidence-2
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xb007f914457269209d37a54dd78543bd541d8328'
  is: 1
  says: 'nonce 1: the key signed the delegation and has never sent a transaction itself'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb007f914457269209d37a54dd78543bd541d8328'
  is: '336300000000000000'
  says: the account holds 0.3363 ETH
  for:
  - evidence-2
- id: wnonce
  storage: '0xb007f914457269209d37a54dd78543bd541d8328'
  slot: '0xe441692fcdd7db82bcbe1726330a3182cf666280e32b5874f66561b1272fe30f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 'the logic''s batch nonce for this account is 3: three signed batches ran'
  for:
  - evidence-2
- id: name
  source: '0xb55387309203aeabb56339da3c4c0fa3e7a04a96'
  file: contracts/transfer.sol
  line: 6
  has: contract TransferContract {
  says: the verified logic is TransferContract
  for:
  - action
  - name
  - what
- id: rec
  source: '0xb55387309203aeabb56339da3c4c0fa3e7a04a96'
  file: contracts/transfer.sol
  lines:
  - 43
  - 44
  has: bytes32 digest = keccak256(abi.encode(chain_id, nonce, transfers)); address from = ECDSA.recover(digest,
    v, r, s);
  says: the batch recovers its signer with ECDSA over the chain id, nonce and transfers
  for:
  - evidence-1
  - what
- id: own
  source: '0xb55387309203aeabb56339da3c4c0fa3e7a04a96'
  file: contracts/transfer.sol
  line: 45
  has: require(from == address(this), "Invalid signature");
  says: the recovered signer must be the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: only
  source: '0xb55387309203aeabb56339da3c4c0fa3e7a04a96'
  file: contracts/transfer.sol
  lines:
  - 52
  - 53
  has: 'function execute_transfer(Transfer calldata transfer) internal { (bool success,) = transfer.to.call{value:
    transfer.value}(transfer.data);'
  says: the call that moves funds is internal; only the signed batch reaches it (line 48)
  for:
  - what
- id: no1271
  selector: '0xb55387309203aeabb56339da3c4c0fa3e7a04a96'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - what
- id: badsig
  call: '0xb007f914457269209d37a54dd78543bd541d8328'
  data: '0xab0133800000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001bcfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid signature
  says: a batch whose signature recovers to another address reverts
  for:
  - evidence-1
  - what
- id: btx
  tx: '0x5fa4535d213103cc2717bcfc3b880ecb1ace464c74f8618704203cd6ee8fc436'
  to: '0x8db79bea9eb4bfec615fcccd4bf9e6d761671a1f'
  ok: true
  says: a relayer's transaction that ran a signed batch of this account succeeded on 2026-11-06
  for:
  - evidence-2
- id: blog
  logs: '0xb007f914457269209d37a54dd78543bd541d8328'
  topic: '0xc51a4c9955e7f8ddf6dbb1adb2075f1e98be020df5b7d4a35016b21769b4f9dc'
  from: 26356649
  to: 26356649
  count: 1
  says: in that block the account logged one TransferExecuted
  for:
  - evidence-2
- id: replay
  replay: '0x389cb8245c4894367ed9789e7e79a9803bdcd5aa58b96b5637490ad59dcedce4'
  run: eip8151
  ok: true
  says: a signed batch on another account of this code succeeds under EIP-8151 with the delegation in place
  for:
  - notes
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
  - action
  - what
- id: fb
  source: '0xb55387309203aeabb56339da3c4c0fa3e7a04a96'
  file: contracts/transfer.sol
  lines:
  - 58
  - 59
  has: receive() external payable {} fallback() external payable {}
  says: receive and fallback only accept value
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b007f914, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''Funds move only by a signed batch'' is false of the account today: as a delegated EOA
    (EIP-7702 lifts EIP-3607 for delegation indicators) its key can send plain transactions or re-delegate. Fix:
    ''Its logic moves funds only by a signed batch, which anyone may send but which runs only on a signature recovering
    to the account itself; today its key could also send directly, though it never has (nonce 1 is the delegation''s
    authorization).'' Or keep what-2 as ''A batch runs only on a signature r (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 accounts on TransferContract 0xb553...4a96 (Sourcify; 1,819 addresses): its logic moves
    funds only by a signed batch, which anyone may send but which runs only on a signature recovering to the account
    itself; no ERC-1271, no self-call path. As real code the 0.3363 ETH here locks. LOW -> INFORMATIONAL PQ-20,
    funds-locked, users. Refuter objected to what-2 (the key can still send directly today) and a check''s wording;
    the reader fixed both and resubmitted ACCEPTED. Owner item: submit.py builds the header Code link to Etherscan,
    which shows this Sourcify-verified delegate as unverified.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1,818, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "c98f4e80c5d2836916f8793b36a39ac81e8a167a4fe2585dde99f6ea983609db"
related: []
---

## What happens

This account runs TransferContract by EIP-7702 delegation, which keeps working. Its logic moves funds only by a signed batch, which anyone may send but which runs only on a signature recovering to the account itself. As real code its signatures stop recovering and it cannot send: its funds lock.

## Evidence

- The [verified logic](https://repo.sourcify.dev/1/0xb55387309203aeabb56339da3c4c0fa3e7a04a96) runs a batch only when ECDSA recovers the account's own address.
- The [account](https://etherscan.io/address/0xb007f914457269209d37a54dd78543bd541d8328) holds 0.3363 ETH and ran a signed USDT batch in [this transaction](https://etherscan.io/tx/0x5fa4535d213103cc2717bcfc3b880ecb1ace464c74f8618704203cd6ee8fc436).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to TransferContract 0xb55387309203aeabb56339da3c4c0fa3e7a04a96 (verified on Sourcify and Blockscout, not on Etherscan; no owner, no upgrade path). execute_batch_transfer(transfers, v, r, s) (lines 34-50) has no caller check; it hashes the chain id, the account's namespaced storage nonce (3 at the block) and the transfers, and requires ECDSA.recover to equal address(this) (lines 44-45), then makes each call through the internal execute_transfer (lines 52-56). get_nonce is a view; receive and fallback only accept value. No stored key, no ERC-1271 and no self-call path stand beside the own key. Relayer contract 0x8db79bea9eb4bfec615fcccd4bf9e6d761671a1f ran a signed batch of this account on 2026-11-06 (a USDT transfer, one TransferExecuted log). As a delegation the account keeps signing under EIP-8151 and its key can still send its own transactions; as real code the recovery returns nothing for it and EIP-3607 stops its own transactions, so nothing moves the 0.3363 ETH it holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,818 accounts delegate to this code.
- Ruled out: erc1271 or stored key: the logic keeps only a nonce in storage and has no isValidSignature selector; the batch compares the recovered address with address(this) only (line 45).
- Ruled out: direct path: no function moves funds without the signature; there is no msg.sender == address(this) branch, and receive and fallback do nothing.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, which gives the precompile no fixed gas amount; the family's replays 0x389c...dce4 and 0xaa52...c6a4 succeed under EIP-8151, and 0x389c...dce4 reverts only with the logic placed as real code.
- Ruled out: unused: a live EOA holding 0.3363 ETH, the richest of the 1,819 accounts the dossier counts on this code; its signed batch ran on 2026-11-06; EIP-7702 accounts get no copy rows.
- Ruled out: project: the storage slot is commented keccak256("cregis.eip7702.wallet.storage.v1"), a lead to Cregis only; no project is set.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1,819 -> 1,818, every account on the delegate at block 26,438,999 (#3670).
