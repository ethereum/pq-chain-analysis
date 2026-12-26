---
id: contract-33adf4cd-7702-own-key-only
format: 2
title: Account locks itself if it takes its batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks while the account keeps its EIP-7702 delegation; only real code would lock it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33adf4cd043395e2e5d93a95428ce970b9b22ed3'
  code: bytecode
  code_url: https://etherscan.io/address/0x33adf4cd043395e2e5d93a95428ce970b9b22ed3#code
  copies: 3
  family: '0x8f02164acae1fb41f1127305b811ef951cebaa8d69bf06c47357d06ad7b5fb37'
value:
  usd: 21
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x33adf4cd043395e2e5d93a95428ce970b9b22ed3'
  is: delegation
  bytes: 23
  target: '0x406f9d7483cba79acf09163230ad96a8e7317f9f'
  says: the account is an EIP-7702 delegated account running the code at 0x406f9d74
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x33adf4cd043395e2e5d93a95428ce970b9b22ed3'
  is: 144
  says: 'the account has a nonce of 144: it has sent transactions with its own key'
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33adf4cd043395e2e5d93a95428ce970b9b22ed3'
  is: 2738489587957058
  says: the account holds 0.00274 ETH of its own
  for:
  - evidence-2
  - what
  - whose
- id: ecrec
  bytecode: '0x406f9d7483cba79acf09163230ad96a8e7317f9f'
  has: 60015afa
  says: the delegate code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: selfeq
  bytecode: '0x406f9d7483cba79acf09163230ad96a8e7317f9f'
  has: 5b6001600160a01b0316301490
  says: the recovered address is masked and compared with ADDRESS, the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mode1
  bytecode: '0x406f9d7483cba79acf09163230ad96a8e7317f9f'
  has: 5b50303303610668
  says: the plain batch mode reverts unless the caller is the account itself
  for:
  - action
  - what
- id: erc1271
  selector: '0x406f9d7483cba79acf09163230ad96a8e7317f9f'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 queries itself, with the same own-address check
  for:
  - evidence-1
- id: registry
  bytecode: '0x406f9d7483cba79acf09163230ad96a8e7317f9f'
  has: 63babcc539
  says: the signed modes ask the registry whether the caller is a relayer
  for:
  - evidence-3
- id: isrel
  call: '0xf138116b2e2028c9c6ee9bc49d13791b168f8c8f'
  data: '0xbabcc5390000000000000000000000001384a94f02b4b61adbf59c2e77163742ca7712d7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: relayer 0x1384a94f is listed in the registry at the block
  for:
  - evidence-3
- id: regowner
  call: '0xf138116b2e2028c9c6ee9bc49d13791b168f8c8f'
  fn: owner()(address)
  is: '0x6aed858c8ecf63a2bfabf0dd449cfb10de416b5e'
  says: the registry's owner, who can list relayers
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33adf4cd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the nonce 144 includes at least one EIP-7702 authorization, so the account has sent
    at most 143 transactions; say ''has a nonce of 144'' or ''has sent transactions''; evidence-3: the check shows
    one listed relayer, not that only one is listed; say ''a relayer is listed at the block'' (the card was edited
    after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified BatchExecutor logic 0x406f9d74, which accepts a signature
    only when ECDSA recovers the account itself; plain batches need the account as sender. With this logic as real
    code the account locks itself. LOW to INFORMATIONAL notice (PQ-20), candidate (bytecode). Corrections on the
    refuter''s two objections: ''has sent 144 transactions'' is now ''has a nonce of 144'' (a 7702 authorization
    counts), and ''one relayer is listed'' is now ''a relayer is listed''.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegate accepts only an ECDSA signer equal to the account itself, and plain batches need the account as sender (ecrec, selfeq, mode1); the account is delegated (deleg)"
  claims: "c01837e9b5f410a788ade6a9c760935d569f64f5b51146580ebf6fbda7ee79cd"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code recovers the signer with ECDSA and accepts it only if it equals the account's own address. All 10 checks re-ran ok on the node at block 26,438,999."
  claims: "4cabd1b442e18fd4e8eb0edaecc4ef24abb7ee679568cc3e75603e91105d12e1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "3def4a83efe4ede2eb2bd5e4009e38dd1809a0595f57798a92e79b5ba2e7f1ec"
related: []
---

## What happens

This account delegates to batch logic that accepts a signature only when ECDSA recovers the account's own address; other batches must come from the account itself. With this logic as real code its signatures stop counting and it cannot send, so its funds are locked.

## Evidence

- [The delegate code](https://etherscan.io/address/0x406f9d7483cba79acf09163230ad96a8e7317f9f#code) recovers the signer with ECDSA and accepts it only if it equals the account's own address.
- [The account](https://etherscan.io/address/0x33adf4cd043395e2e5d93a95428ce970b9b22ed3) holds an EIP-7702 delegation to that code, has a nonce of 144 and holds ETH.
- Signed batches go through relayers listed in a [registry](https://etherscan.io/address/0xf138116b2e2028c9c6ee9bc49d13791b168f8c8f); a relayer is listed at the block.

## Reviewer notes

### Mechanism

The account is an EIP-7702 delegation to 0x406f9d74 (unverified; EIP-712 name BatchExecutor). execute(bytes32,bytes) has three modes. Mode 1, a plain batch, reverts Unauthorized unless msg.sender is the account itself (0x8ad); the internal batch entry 0x4ab13716 has the same guard (0x5c5). Modes 2 and 3 ask the constant registry 0xf138116b whether msg.sender is a relayer (0xbabcc539) and revert if not, check a deadline, mark a one-time nonce, build an EIP-712 digest and call the check at 0x8f5, reverting 0x8baa579f on failure. That check is an ECDSA tryRecover (65-byte signatures, low-s bound, precompile called with all gas at 0x168e) that passes only with no error and a recovered address equal to ADDRESS (0x91f). isValidSignature uses the same check. No stored key and no ERC-1271 call stand beside it. The registry is Ownable (owner 0x6aed858c, nonce 119) and only the owner sets relayers. Under EIP-8151 a delegation still recovers, so nothing changes while it stays. With this logic as real code, the own-address recovery returns nothing, every signed mode reverts, and mode 1 needs a transaction the account can no longer send.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 or code-first path: the recovered address is compared only with the account's own address (0x91f); the account cannot ask itself another way.
- Ruled out: a library that asks ERC-1271 first: the check is an ECDSA tryRecover with no SignatureChecker; its library and version cannot be read from bytecode, and it makes no call other than the precompile.
- Ruled out: a direct call beside the signed path (patterns.md, Choosing between patterns, step 3): mode 1 needs msg.sender to be the account itself, which an account whose real code is this logic cannot be: it cannot start a transaction (EIP-3607) and the code holds no other way to authorise one, so this is not a signed shortcut with a direct path left.
- Ruled out: a dormant signed path: the registry lists relayer 0x1384a94f at the block (isRelayer read true), and its owner can add more.
- Ruled out: a break with nobody migrating: the precompile gets all remaining gas (GAS before STATICCALL at 0x168e), no fixed gas amount; no replay is listed for this code.
- Ruled out: other copies: the family has 4 addresses; this card is this account's own state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
