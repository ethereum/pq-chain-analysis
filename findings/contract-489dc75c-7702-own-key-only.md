---
id: contract-489dc75c-7702-own-key-only
format: 2
title: Claim-sweeper account would lock its ETH if it took this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account real code; its EIP-7702 delegation keeps working under
  the change.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x489dc75cca11d5697564a68e956dcad68bdaa1b8'
  code: decompiled
  code_url: code/0xa607441a39f13cbea3a3e44944627346a55c0b9a83469977782bea121a94d251.sol
  copies: 18
  family: '0xe7b0340bef9e13577377a92c0d1cc9f30bda4d2f5c874709f94f4d88677eb4af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's ETH out with its own key, before giving the account
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x489dc75cca11d5697564a68e956dcad68bdaa1b8'
  is: delegation
  target: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  says: the account holds an EIP-7702 delegation to the sweeper code
  for:
  - justification
  - what
- id: self
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 1630810361047e57
  says: the recovered address is compared with ADDRESS, the account itself, and the call reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 60015afa
  says: the signature is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: len65
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 60418103610a3d57
  says: a signature that is not 65 bytes long reverts
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 function
  for:
  - what
- id: no-exec
  selector: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  fn: execute(address,uint256,bytes)
  absent: true
  says: the code has no generic execute function
  for:
  - action
  - what
- id: no-exec2
  selector: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  fn: execute(bytes32,bytes)
  absent: true
  says: the code has no ERC-7821 execute function
  for:
  - action
  - what
- id: no-withdraw
  selector: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  fn: withdraw()
  absent: true
  says: the code has no withdraw function
  for:
  - action
  - what
- id: target
  call: '0x489dc75cca11d5697564a68e956dcad68bdaa1b8'
  data: '0x7f4ad56e'
  is: '0x0000000000000000000000007cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0'
  says: the sweeper's one allowed target is the claim contract 0x7cc324...40c0
  for:
  - what
- id: forward
  bytecode: '0xcc1b2113c8775c545660a8ac0bebe425da12f938'
  has: 479283039283116104415780831061042a575f80808086865af1
  says: after the target call it sends only the balance increase, at least the signed minimum, to the recipient
  for:
  - what
- id: claimed
  storage: '0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0'
  slot: '0xf51d33c1a93a9a919d446c9cb6115b4a93486bebb24de0c140858dbd3c5ab46b'
  is: 1
  says: the claim contract's claimed flag for this account is set
  for:
  - evidence-2
  - what
- id: claimsrc
  source: '0xe890d2029ee0e4edb145f20b7a607df94a10edd3'
  file: src/BalanceClaim.sol
  lines:
  - 51
  - 63
  has: if ($.claimed[account]) {
  says: claimBalance pays an account once and refuses an account already claimed
  for:
  - evidence-2
  - what
- id: admin
  storage: '0x7cc324f1fd4c0d5eecbcdc66ca12cc07e80540c0'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000026c68504f7db9a32b9fe62e9150db490464414e6'
  says: the claim contract is a proxy whose admin is 0x26c6...14e6
  for:
  - what
- id: padmin
  call: '0x26c68504f7db9a32b9fe62e9150db490464414e6'
  fn: owner()(address)
  is: '0x70FdbCb066eD3621647Ddf61A1f40aaC6058Bc89'
  says: the proxy admin is owned by 0x70fd...bc89
  for:
  - what
- id: safe
  call: '0x70fdbcb066ed3621647ddf61a1f40aac6058bc89'
  fn: getThreshold()(uint256)
  is: 2
  says: that owner is a Safe needing 2 signatures
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x489dc75cca11d5697564a68e956dcad68bdaa1b8'
  is: 1660878891000
  says: the account holds 0.00000166 ETH
  for:
  - action
  - what
- id: term
  call: '0xc3d21f79c3120a4ffda7a535f8005a7c297799bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x489dc75cca11d5697564a68e956dcad68bdaa1b8'
  is: 0
  says: the account holds no TERM, the one token it ever received
  for:
  - notes
- id: acct-nonce
  nonce: '0x489dc75cca11d5697564a68e956dcad68bdaa1b8'
  is: 12
  says: the account's key has sent transactions
  for:
  - action
- id: tx
  tx: '0x8beb7d8921758d4b06855aece1f72973ad9eff64c4c34646032add6cd9458831'
  to: '0xf76a862c71de1b2a08350b391063283be599ecf6'
  ok: true
  says: a relayer's sweep for this account succeeded
  for:
  - evidence-2
- id: replay
  replay: '0x8beb7d8921758d4b06855aece1f72973ad9eff64c4c34646032add6cd9458831'
  run: eip8151
  ok: true
  says: under EIP-8151 the same sweep still succeeds while the account is delegated
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-489dc75c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegated to unverified NativeClaimSweeper code whose one signed function takes
    only the account''s own 65-byte ECDSA signature, no ERC-1271. INFORMATIONAL PQ-20 candidate; dormant (the claim
    contract already marks this account claimed; only an upgrade by its Safe reopens it). Refuter agreed; after
    verification the Safe''s unchecked owner count was dropped, keeping the checked threshold of 2.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Own-key-only check (self, len65, no1271) and dormancy hold: claimed flag set at the computed slot, BalanceClaim has no reset, proxy impl is 0xe890 under a 2-of-N Safe admin"
  claims: "d2fe5018710c32da8f8bb9b73405edf9ac382f862cb9208210256443c30940f7"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: sweep needs the account own-key signature, no execute or withdraw exists, claim contract pays once (verified source) and already claimed, upgrade path is a 2-of-2 Safe; replay under EIP-8151 succeeded while delegated."
  claims: "96fb02b6cef419dd8ba527013c16c93aaf2e135ab6b9f25d6ec12f8c202666d8"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (21 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "d42fe91140a3b765f367a9bb2d3cbeef949f0e974ab6387f9d558c61a100c71e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 18, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "b5bb0f63452a0340e941c297ba31580564b5f5a2b6d39cb3be705bca92afb5bb"
related: []
---

## What happens

This account delegates to a sweeper whose one signed function accepts only the account's own ECDSA key. It is dormant: its fixed claim contract already paid this account; only an upgrade by its Safe (threshold 2) could pay again. As real code, its key stops counting and its ETH is locked.

## Evidence

- The [delegate code](https://etherscan.io/address/0xcc1b2113c8775c545660a8ac0bebe425da12f938#code) recovers a 65-byte signature, requires it to be the account itself, and has no ERC-1271 path.
- [The last sweep](https://etherscan.io/tx/0x8beb7d8921758d4b06855aece1f72973ad9eff64c4c34646032add6cd9458831) claimed this account's balance through a relayer; the claim contract now marks it as claimed.

## Reviewer notes

### Mechanism

The account (nonce 12) holds an EIP-7702 delegation to unverified code that names itself NativeClaimSweeper. Function 0x95a9d701(target, data, recipient, minAmount, deadline, nonce, signature) has no caller check: it takes a transient lock, requires target to be the constant claim contract 0x7cc324...40c0, a nonzero minAmount, a recipient other than the account, an unexpired deadline and nonce equal to the stored sweep nonce (1 at the block). It builds an EIP-712 digest whose domain uses chainid and the account's address, recovers a 65-byte signature with the precompile (all gas forwarded) and reverts unless the recovered address equals ADDRESS. It then bumps the nonce, calls the target with data, and sends the ETH the call brought in (balance after minus before, at least minAmount) to the recipient. The claim contract (a proxy of BalanceClaim) sends ETH only in claimBalance, once per account; this account's claimed flag is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 accounts delegate to this code at block 26,590,000.
- Ruled out: ERC-1271 or another key: neither 0x1626ba7e nor 0x20c13b0b is in the delegate code, and the only comparison of the recovered address is with ADDRESS.
- Ruled out: A today break: the dossier's eip8151 run of the real sweep succeeds as the receipt did, because a delegation still recovers.
- Ruled out: Tokens: Etherscan lists one TERM transfer in and out in 2025; balanceOf is 0 at the block. No ERC-721 or ERC-1155 transfers are listed. The delegate has no execute or withdraw selector; the account moves its ETH today only by sending its own transactions.
- Ruled out: Copies: the row stands for 3 addresses running this code; each is its own account with its own key and claim state, and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 3 -> 18, every account on the delegate at block 26,590,000 (#3670).
