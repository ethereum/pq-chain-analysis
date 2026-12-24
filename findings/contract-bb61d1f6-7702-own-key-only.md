---
id: contract-bb61d1f6-7702-own-key-only
format: 2
title: MaxGuard account's own-key signatures stop if it takes real code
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
  address: '0xbb61d1f644903b259f5f93dba167b09eceded139'
  code: decompiled
  code_url: code/0x26ba78e0c147c5b208ab91be8af26df4a3e61a2de1c42a19af526d961f5aeaf3.sol
  copies: 228
  family: '0xacf43a11f8a8992431bcc91b598e358e1a75a9c515b0f6550c3d1be3ce83c6e2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xbb61d1f644903b259f5f93dba167b09eceded139'
  is: delegation
  target: '0x0000fe19cc85d172085b60836ec91a6d035ddead'
  says: the account's code is an EIP-7702 delegation to 0x0000fe19
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xbb61d1f644903b259f5f93dba167b09eceded139'
  is: 2
  says: the account has sent or authorised two transactions, so it is an externally owned key
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb61d1f644903b259f5f93dba167b09eceded139'
  is: '59942000000000'
  says: the account holds 0.000059942 ETH
  for:
  - evidence-3
- id: name
  bytecode: '0x0000fe19cc85d172085b60836ec91a6d035ddead'
  has: 600882526713585e11dd585c9960c21b
  says: the logic's code holds the 8-byte string MaxGuard, the name in its EIP-712 domain
  for:
  - what
- id: own1271
  bytecode: '0x0000fe19cc85d172085b60836ec91a6d035ddead'
  has: 30926001600160a01b03926118ad929190612a7d565b16146118bf576001600160e01b03199056
  says: isValidSignature compares the recovered address with ADDRESS (the account itself) and returns 0xffffffff
    otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: okcall
  call: '0xbb61d1f644903b259f5f93dba167b09eceded139'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x7a6c55bd8f90d17882f5b0e14d9504e6fd69ee94798b0102ce61f5e482c453dd'
  - '0xd9263a4806405fea0a52d10f98c5069afbf3b295b7a4acccf1f5b0668305e3bb70da662cb33c0ad4ddebeb6e5a782266d504aabb4521c5a36607351f4c72b3481c'
  is: '0x1626ba7e'
  says: the account accepts the signature of the rescue, which its own key made
  for:
  - evidence-1
  - what
- id: badcall
  call: '0xbb61d1f644903b259f5f93dba167b09eceded139'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x7a6c55bd8f90d17882f5b0e14d9504e6fd69ee94798b0102ce61f5e482c453de'
  - '0xd9263a4806405fea0a52d10f98c5069afbf3b295b7a4acccf1f5b0668305e3bb70da662cb33c0ad4ddebeb6e5a782266d504aabb4521c5a36607351f4c72b3481c'
  is: '0xffffffff'
  says: the same signature over another hash, which recovers some other address, is refused
  for:
  - evidence-1
  - what
- id: ecrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x7a6c55bd8f90d17882f5b0e14d9504e6fd69ee94798b0102ce61f5e482c453dd000000000000000000000000000000000000000000000000000000000000001cd9263a4806405fea0a52d10f98c5069afbf3b295b7a4acccf1f5b0668305e3bb70da662cb33c0ad4ddebeb6e5a782266d504aabb4521c5a36607351f4c72b348'
  is: '0x000000000000000000000000bb61d1f644903b259f5f93dba167b09eceded139'
  says: the rescue's signature over the EIP-712 digest rebuilt from its calldata recovers the account itself
  for:
  - evidence-2
- id: tx
  tx: '0xaa974ac9dddbf8bf141ad8971d2870b277c0de994ee8c34666ded71d2e031a8b'
  to: '0x0000fe19cc85d172085b60836ec91a6d035ddead'
  ok: true
  says: a relayer's call to the rescue service for this account succeeded
  for:
  - evidence-2
- id: nft
  logs: '0x26d85a13212433fe6a8381969c2b0db390a0b0ae'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26154195
  to: 26154195
  has: bb61d1f644903b259f5f93dba167b09eceded139
  says: in that block the NFT contract logged a transfer out of the account
  for:
  - evidence-2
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
- who: r-bb61d1f6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account 0xbb61 is EIP-7702-delegated to the unverified MaxGuard rescue logic, whose isValidSignature
    accepts only a signature recovering to the account itself; if the account took this logic as real code its own-key
    signatures stop counting. INFORMATIONAL PQ-20, candidate from bytecode. Refuter agreed. Reader correction after
    verify_card: impact changed from liveness to funds-locked, since PQ-20 sets funds-locked when the account holds
    value (0.0000599 ETH).'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to 0x0000fe19, isValidSignature returning 0x1626ba7e only when recovery equals the account (okcall/badcall), and the rescue tx moving NFT 0x8995 out of the account all hold at the block"
  claims: "6e494ce5863cc8683d7bc74eb036ac5b1aa8da706bfa084e59b8a6dfc63fa9a8"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: MaxGuard ERC-1271 accepts only recovery to the account, the cited rescue's digest recovers the account itself and the NFT transfer succeeded; no other finding filed."
  claims: "5fd5969ed0c1501d8ee2f766f4ebc03315b467ce609b212a409841c836bcc8c5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts the rescue signature that recovers to the account and refuses another; decompiled execute functions answer only 0x0000fe19, and owner functions run only there"
  claims: "b2f9b1930bff8fc81308c05aac4f67971c282b5f7b2d4499e2ea148f0c56ccc7"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "109bfe1649e5add9605d3e3f780640e67f3e8d1a82870e976f098e35a8908451"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 226 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "e3f3b7cab8a4a68cdb7c960e9d992f3eda196716b8d0771cdd16a5c8c4f789be"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 228, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "1e12d8945686507b1e2ae1666f061e2efc69e08c8c9fda5436536f10e12cc325"
related: []
---

## What happens

This account runs MaxGuard logic through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer is yes only for a signature by the account's own key. As real code its own key would recover nothing, and it could not send transactions.

## Evidence

- Its [logic](https://etherscan.io/address/0x0000fe19cc85d172085b60836ec91a6d035ddead#code) answers ERC-1271 with yes when the signature recovers the account itself.
- A [rescue](https://etherscan.io/tx/0xaa974ac9dddbf8bf141ad8971d2870b277c0de994ee8c34666ded71d2e031a8b) moved an NFT out of the account on a signature that recovers to the account.
- The [account](https://etherscan.io/address/0xbb61d1f644903b259f5f93dba167b09eceded139) delegates to this logic, has nonce 2 and holds about 0.00006 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x0000fe19cc85d172085b60836ec91a6d035ddead (unverified; its EIP-712 domain name is MaxGuard, version 1). Run in the account, isValidSignature (bytecode at 0x1898-0x18c9) recovers the signature and returns 0x1626ba7e only when the result equals ADDRESS, else 0xffffffff. The same code at its own address is a sponsored rescue service: its signed entry points (f5fc7202 and four others) require the account's code to be the delegation to this address (EXTCODECOPY of 23 bytes, 0xef0100 prefix), check a block list, a pause flag and a deadline, build an EIP-712 digest with the account as verifyingContract and a nonce per account and relayer, and revert InvalidSignature (0x8baa579f) unless the signature recovers to the account. They then call execute functions in the account, which answer only the service's own address. Recovery goes through the precompile with all remaining gas. In the cited rescue, a relayer sent the account's own 7702 authorization and its signature; the digest rebuilt from the calldata recovers the account, and the account's isValidSignature accepts it at the block. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so its ERC-1271 answer would be no for every signature, and EIP-3607 would stop it sending.

### Checks

- Header facts: this address alone, at block 26,438,999; 229 addresses run this code.
- Ruled out: A gas amount fixed in the code: the only call to the precompile passes all remaining gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: Another key that moves the account's assets: the service's signed entry points compare the recovered signer with the account, the account's execute functions answer only the service's address, and the owner functions (block list, pause, auto-forward recipient, ownership) run only at the service's own address. The owner at the block is 0xfc2ad131183fd86bbf1177a86c93811435f0251e; the service is not paused and does not block this account.
- Ruled out: The rescue service itself: it refuses any account whose code is not the delegation to it, so an account with real code loses the rescue path whatever EIP-8151 does; that is a property of the service, not of the change.
- Ruled out: Other copies: the study counts 229 accounts delegating to this logic; this card covers this account only.
- Copies (#3670): 228 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again, rewritten from re-run checks.
- 2026-12-19: copies 229 -> 226, in use (#3670).
- 2026-12-20: impact liveness (was funds-locked): it holds nothing; #3785 (#3895).
- 2026-12-23: family keyed by the delegate (#4933, #3670).
- 2026-12-24: copies 226 -> 228, every account on the delegate at the block (#4188).
