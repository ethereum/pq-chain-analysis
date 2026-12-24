---
id: contract-79f23f47-7702-own-key-only
format: 2
title: Dfns account's funds lock if it takes its wallet logic as real code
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
  address: '0x79f23f471a194421096b7d1a2bcdf789bf087130'
  code: verified
  code_url: https://etherscan.io/address/0xcea43594f38316f0e01c161d8dabde0a07a1f512#code
  copies: 1342
  family: '0xd364824b6d25c263c3d5c941282db301b6cb1161f09d7b3c3f75d871b1d24c17'
value:
  usd: 476
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x79f23f471a194421096b7d1a2bcdf789bf087130'
  is: delegation
  target: '0xcea43594f38316f0e01c161d8dabde0a07a1f512'
  says: the account's code is an EIP-7702 delegation to the verified DfnsSmartAccount logic
  for:
  - whose
  - evidence-3
  - justification
  - what
- id: name
  source: '0xcea43594f38316f0e01c161d8dabde0a07a1f512'
  file: src/DfnsSmartAccount.sol
  line: 13
  has: contract DfnsSmartAccount is IERC1155Receiver, IERC721Receiver {
  says: the verified logic is Dfns's smart account
  for:
  - what
- id: own
  source: '0xcea43594f38316f0e01c161d8dabde0a07a1f512'
  file: src/DfnsSmartAccount.sol
  line: 47
  has: require(address(this) == digest.recover(bytes32(r), bytes32(vs)), InvalidSignature());
  says: handleOps runs a batch only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0xcea43594f38316f0e01c161d8dabde0a07a1f512'
  file: src/DfnsSmartAccount.sol
  line: 76
  has: let success := call(gas(), to, value, data, dataLength, 0, 0)
  says: the batch's calls run after the signature check, in handleOps, the logic's only executor
  for:
  - evidence-1
- id: store
  source: '0xcea43594f38316f0e01c161d8dabde0a07a1f512'
  file: src/DfnsSmartAccount.sol
  line: 9
  has: The only storage is a nonce to prevent replay attacks.
  says: the logic keeps no key, only a nonce
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0xcea43594f38316f0e01c161d8dabde0a07a1f512'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic answers no ERC-1271 request
  for:
  - action
  - evidence-2
  - what
- id: used
  call: '0x79f23f471a194421096b7d1a2bcdf789bf087130'
  fn: getNonce()(uint256)
  is: '1'
  says: one batch signed by the account's own key has run through the logic
  for:
  - evidence-3
- id: tx
  tx: '0x63cdc4f6c97b11beb5745d485affc40f0f65b07af16fd4698547ffd01b448da4'
  to: '0x79f23f471a194421096b7d1a2bcdf789bf087130'
  ok: true
  says: the one signed batch, a call to the account, succeeded
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79f23f471a194421096b7d1a2bcdf789bf087130'
  is: '263706125893304501'
  says: the account holds 0.26 ETH
  for:
  - whose
  - evidence-3
  - what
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
- who: r-79f23f47, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegated to DfnsSmartAccount: handleOps accepts only a signature recovering to
    the account itself; as real code its 0.26 ETH would lock (funds-locked); no isValidSignature in this logic version;
    one signed batch has run, the card claims no recent activity; whose unestablished. INFORMATIONAL PQ-20; refuter
    agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DfnsSmartAccount.sol:47 requires recover == address(this), delegation confirmed, no 1271, only a nonce stored; all checks ok"
  claims: "159608a986bf58ec9b051bf0df0cc3fd4f18ad6c0ecd6be35b6c511dfe7f3252"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DfnsSmartAccount.sol:47 requires recover == address(this); delegation, no 1271 selector, nonce-only storage, balance and the signed batch all re-read ok"
  claims: "910e540ac59c3426dbf5e55a9030558530d137a5312b677645328f76489ab4b7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DfnsSmartAccount.sol 47 requires ECDSA recover to equal address(this) before line 76 runs calls; only a nonce is stored (store) and no 1271 (no1271); deleg and bal back whose users"
  claims: "447b1d2dc30580545f68c2cc72dc86fcdd5604bef9776d4545de84c0284576ec"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 131 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "6d90e09636a71dd102fa4562876e6b08bb31de3e54c580d524818e4caa909c37"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 1,342, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "0185388b3702be69e38112e6dad8738163a7a18bcd36c7d977bd3e45fe7cb57c"
related: []
---

## What happens

This account runs Dfns's wallet logic through an EIP-7702 delegation, which keeps working. Its signed batches run only if the signature recovers to the account itself, and the logic keeps no other key. As real code it could not sign, and EIP-3607 blocks it sending: its ETH locks.

## Evidence

- [handleOps](https://etherscan.io/address/0xcea43594f38316f0e01c161d8dabde0a07a1f512#code) runs a batch only when ECDSA recovers the account's own address.
- The [logic](https://etherscan.io/address/0xcea43594f38316f0e01c161d8dabde0a07a1f512#code) stores only a nonce and answers no ERC-1271 request.
- The [account](https://etherscan.io/address/0x79f23f471a194421096b7d1a2bcdf789bf087130) delegates to it, holds 0.26 ETH and has run one signed batch.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to DfnsSmartAccount 0xcea4...f512 (verified, no proxy, only storage is a nonce at a fixed slot, 1 at the block). handleOps(userOps, r, vs) builds an EIP-712 digest over the batch, the nonce and msg.sender as sponsor (lines 42-44), requires ECDSA recover to equal address(this) (line 47), then bumps the nonce and runs each call with all gas (line 76). This version has no isValidSignature, no owner, no second signer and no other execute function. The single signed batch (tx 0x63cd...48da, block 24,192,476) came with the account's delegation authorization in the same transaction and moved USDC out. The only other route is the key holder's own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,342 accounts delegate to this code.
- Ruled out: an ERC-1271 route or stored key: the isValidSignature selector is absent from the logic's code and the only storage is the nonce (source lines 9, 16-18).
- Ruled out: fixed-gas-recovery: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas; no fixed amount (line 47).
- Ruled out: unused-implementation: this address is an account delegating to the logic (code is a 23-byte delegation indicator), not the logic itself; the other accounts running this code are their own rows.
- Ruled out: 2,300-gas exit: the batch executor calls with gas() (line 76), not transfer or send.
- whose: the ETH is this EOA's own balance, held at its own address under its own key (checks deleg, bal), as on the family's other own-key cards.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 1,343 -> 131, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 131 -> 1,342, every account on the delegate at the block (#4188).
