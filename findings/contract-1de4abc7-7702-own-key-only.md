---
id: contract-1de4abc7-7702-own-key-only
format: 2
title: Account's funds lock if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  code: decompiled
  code_url: code/0x3ed87d6c754cdab56fecb51acd19e491de41e8b047dacd1c15ff589dd8477f8d.sol
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  is: delegation
  target: '0xcb29351602b62f7169fad2a27ce0a516179c425d'
  says: the account's code is an EIP-7702 delegation to the unverified logic 0xcb29...c425d
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  nonce: '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  is: 1
  says: 'the account has sent one transaction: an EOA whose key is its owner''s'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  is: '0'
  says: the account holds no USDC
  for:
  - what
- id: bnonce
  call: '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  fn: nonces(address)(uint256)
  args:
  - '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  is: '1'
  says: 'the logic''s signed-call counter for this account is 1: one signed call has passed its check'
  for:
  - evidence-2
- id: tx
  tx: '0x789ee2c909c2fb5131be3ef6adf5f62a4b5653df6010ef5df559ac171f48fbf7'
  to: '0x1de4abc766a9a5f1dd98531f9d7e97daf567832a'
  ok: true
  says: a relayer's call of the signed-call function (0xd570ea2f) at the account succeeded
  for:
  - evidence-2
- id: ecr
  bytecode: '0xcb29351602b62f7169fad2a27ce0a516179c425d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic recovers the signature with a STATICCALL to address 1, the ecrecover precompile
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0xcb29351602b62f7169fad2a27ce0a516179c425d'
  has: 81163014610278576040517f8baa579f
  says: the recovered address must equal ADDRESS, the account itself, else the call reverts InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfonly
  bytecode: '0xcb29351602b62f7169fad2a27ce0a516179c425d'
  has: 333014610144576040517f82b42900
  says: the two other call functions revert unless CALLER equals ADDRESS
  for:
  - what
- id: no1271
  selector: '0xcb29351602b62f7169fad2a27ce0a516179c425d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic answers no ERC-1271 request
  for:
  - evidence-3
- id: onestore
  bytecode: '0xcb29351602b62f7169fad2a27ce0a516179c425d'
  has: 305f9081526020819052604090205561029c
  says: the one storage write is the counter keyed by the account's own address
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1de4abc7, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/nonce check: the author''s line says the account sent one transaction; the one transaction
    is the relayer''s type-4 tx whose authorization set the delegation, so nonce 1 is the authorization, not a sent
    transaction; the check''s ''says'' should be corrected (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account''s funds lock if it takes its delegate logic as real code. This account delegates by EIP-7702
    to logic that runs signed calls only if the signature recovers to the account itself. As real code, that signature
    would stop recovering and nothing could be authorised through it. It holds no ETH or USDC at the block. Keep
    the EIP-7702 delegation, or move to account logic with another key, before this account takes real INFORMATIONAL
    PQ-20 (candidate), kept from the old entry. Refuter disagree, objections kept as the reader''s notes, none a
    failing part: whose/nonce check: the author''s line says the account sent one transaction; the one transaction
    is the relayer''s type-4 tx whose authorization set the delegation, so nonce 1 is the authorization, not a sent
    transaction; the check''s ''says'' should be corrected. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: signed call recovers to ADDRESS only, two call functions CALLER==ADDRESS, no 1271, one storage write (counter), relayer use logged, balances 0; no duplicate."
  claims: "ec184bf1abbba70d6f2fcdd8a19d79b2cac271d163a59f6355159bb2a39c0958"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (11 ok, 1 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "fb23936adc8897d5256b715168fff8806cbf97dc334480096ac47fb9e808a7a3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "9132c046354e27809bb1ac6a18efd0dd2398c3d3766280963a7e5c0929db1491"
related: []
---

## What happens

This account delegates by EIP-7702 to logic that runs signed calls only if the signature recovers to the account itself. As real code, that signature would stop recovering and nothing could be authorised through it. It holds no ETH or USDC at the block.

## Evidence

- [The delegate's code](https://etherscan.io/address/0xcb29351602b62f7169fad2a27ce0a516179c425d#code) reverts unless the recovered signer is the account itself.
- [A relayer's signed call](https://etherscan.io/tx/0x789ee2c909c2fb5131be3ef6adf5f62a4b5653df6010ef5df559ac171f48fbf7) ran through this logic on 7 September 2026.
- [The code](https://etherscan.io/address/0xcb29351602b62f7169fad2a27ce0a516179c425d#code) keeps no key and answers no ERC-1271 request: the signer is always the account.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xcb29...c425d (unverified, 3,355 bytes). Its signed-call function (selector 0xd570ea2f) checks the stored counter for the account, calls the ecrecover precompile, and reverts InvalidSignature (0x8baa579f) unless the recovered address equals ADDRESS, then raises the counter and runs the calls. Two other call functions (0xb61d27f6, 0x34fcd5be) revert unless CALLER equals ADDRESS. The logic has one SSTORE (the counter) and no ERC-1271 selector, so no stored key or second path stands beside the account's own key. Read from the bytecode; the decompiler's reading agrees.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: A direct path: the account's own key can still send a transaction to itself that reaches the two self-only functions (CALLER equals ADDRESS), but only while the account has a delegation; an account with real code cannot send transactions (EIP-3607).
- Ruled out: An ERC-1271 path for signers with code: the logic has no isValidSignature selector.
- Ruled out: Something that fails with nobody migrating: nothing found; a real call to the account succeeded on 7 September 2026, no replay under EIP-8151 is listed for this code.
- Ruled out: Another address runs the same code: the study counts one more; it is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
