---
id: contract-ee1270ab-7702-own-key-only
format: 2
title: Account's own key stops counting if it takes this delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee1270ab435413396a050ee0758907e805eae607'
  code: bytecode
  code_url: https://etherscan.io/address/0xee1270ab435413396a050ee0758907e805eae607#code
  copies: 778
  family: '0x67be04c4930cf2bcca6b6685ca8e085e66a7715018fe421d47f04865aa38d26f'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move its funds out, before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xee1270ab435413396a050ee0758907e805eae607'
  is: delegation
  target: '0x597c42f7ec9fb38ec797413112af2e8c0b1606f1'
  says: the account holds an EIP-7702 delegation to the unverified logic 0x597c...06f1
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xee1270ab435413396a050ee0758907e805eae607'
  is: 12
  says: 'the account has nonce 12: an EOA that sends its own transactions'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee1270ab435413396a050ee0758907e805eae607'
  is: '917782853094305'
  says: the account holds 0.000918 ETH
  for:
  - what
  - whose
- id: cmp
  bytecode: '0x597c42f7ec9fb38ec797413112af2e8c0b1606f1'
  has: 5b809150503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610a0657
  says: the batch continues only if the recovered address equals ADDRESS, the account itself (pc 0x948)
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x597c42f7ec9fb38ec797413112af2e8c0b1606f1'
  has: 5b6001868285856040515f81526020016040526040516114039493929190612d64565b6020604051602081039080840390855afa15
  says: the recovery is a STATICCALL to address 1 with all remaining gas (pc 0x13e1)
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x597c42f7ec9fb38ec797413112af2e8c0b1606f1'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 magic value
  for:
  - evidence-1
- id: no1271s
  bytecode: '0x597c42f7ec9fb38ec797413112af2e8c0b1606f1'
  has: 0b135d3f
  absent: true
  says: the logic holds no shifted ERC-1271 magic value either
  for:
  - evidence-1
- id: owncheck
  bytecode: '0x597c42f7ec9fb38ec797413112af2e8c0b1606f1'
  has: 5b5f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146102a457
  says: owner functions compare the caller with the address in slot 0 (pc 0x216)
  for:
  - evidence-2
- id: recself
  call: '0xee1270ab435413396a050ee0758907e805eae607'
  data: '0x6f8082c400000000000000000000000000000000000000000000000000000000713fb300569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004134c664fc4b8ab83b75b63603651a99bc9236f57cc575ecd4f0b9b216f9b86b9c2569a35bf3f4d7d3efea7eede3027538ac39cd79936443cacc21c374972553b71b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xee1270ab435413396a050ee0758907e805eae607'
  is: '0x000000000000000000000000e239cdc5fbe977a8a141b72194d3cf8c41bc5bc6'
  says: the account's recovery returns the signer of a test key's signature over the batch digest, 0xe239...5bc6
  for:
  - evidence-1
  - what
- id: rexec
  call: '0xee1270ab435413396a050ee0758907e805eae607'
  data: '0xe4f01954000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000713fb300569e75fc77c1a856f6daaf9e69d8a9566ca34aa47f9133711ce065a571af0cfd00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004134c664fc4b8ab83b75b63603651a99bc9236f57cc575ecd4f0b9b216f9b86b9c2569a35bf3f4d7d3efea7eede3027538ac39cd79936443cacc21c374972553b71b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: invalid signature
  says: the same signed (empty) batch, valid in deadline and data hash, reverts because its signer is not the account
  for:
  - evidence-1
  - what
- id: own0
  storage: '0xee1270ab435413396a050ee0758907e805eae607'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner slot is zero at this account
  for:
  - evidence-2
  - what
- id: ownerw
  call: '0xee1270ab435413396a050ee0758907e805eae607'
  fn: ownerWithdrawNative(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: an owner withdrawal from another address reverts
  for:
  - evidence-2
  - what
- id: xfer
  call: '0xee1270ab435413396a050ee0758907e805eae607'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: setting an owner reverts unless the caller is the (zero) owner
  for:
  - evidence-2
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
  - action
  - what
- id: batch-ba73a666-reentrant
  call: '0xee1270ab435413396a050ee0758907e805eae607'
  data: '0xba73a66600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: reentrant
  says: batch entry 0xba73a666 reverts "reentrant" at the account
  for:
  - notes
- id: batch-cd5a2629-reentrant
  call: '0xee1270ab435413396a050ee0758907e805eae607'
  data: '0xcd5a262900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: reentrant
  says: batch entry 0xcd5a2629 reverts "reentrant" at the account
  for:
  - notes
- id: slot2-unset
  storage: '0xee1270ab435413396a050ee0758907e805eae607'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the account's slot 2, which those entries require set, is zero
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee1270ab, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An EOA with an EIP-7702 delegation to unverified logic: a signed batch runs only if the signature
    recovers to the account itself (no stored key, no ERC-1271), and the owner path is dead here (owner slot zero,
    settable by no one). If the account took this logic as real code it could neither sign nor send, and its small
    ETH balance would lock. Moved from rotate-signer to 7702-own-key-only (PQ-20, INFORMATIONAL, funds-locked),
    a candidate on bytecode evidence. The refuter agreed with the card and the move.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode check: recovered signer must equal ADDRESS (pc 0x948); simulated batch with another key reverts 'invalid signature'; owner slot 0 is zero, owner calls revert."
  claims: "c9e34f2a33fcbba3b3578eda3859dd765b6f55720e8d3b8dbec506f892ea5b1e"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic runs a signed batch only if the recovered signer is the account; another key's signature reverts. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "c9e9fcbfadd1feb1f5bc35c8c87688fd930f77851c8df5dcaa09d49ec5be5e45"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed batch requires signer == ADDRESS (cmp, rexec 'invalid signature'); owner slot 0 zero and owner calls revert; other batch entries revert 'reentrant' with slot 2 = 0; 0.0009 ETH read"
  claims: "0fd7c8e200303f9262c3b81af33655ba34d8090dcc6bf23b84ad3fc0e054d403"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 33 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "47988234ca551a798712248d940697e44e816067c1619585dd9964ad94389e6e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 778, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "76d063e42f63b40599bf9e4b05b4037b36a056c295a2446360f6a2c4fc91929e"
related: []
---

## What happens

This account runs unverified logic by an EIP-7702 delegation, which keeps working. Its signed batches run only if the signature recovers to the account itself, and the logic's owner functions are dead here: no owner is set. As real code it could not sign or send, and its 0.0009 ETH would lock.

## Evidence

- The [logic](https://etherscan.io/address/0x597c42f7ec9fb38ec797413112af2e8c0b1606f1#code) runs a signed batch only if the recovered signer is the account; another key's signature reverts.
- The [account](https://etherscan.io/address/0xee1270ab435413396a050ee0758907e805eae607) has no owner set, so the logic's owner withdrawals and owner transfer revert.

## Reviewer notes

### Mechanism

An EOA (nonce 12) delegated by EIP-7702 to unverified logic 0x597c...06f1 (EIP-712 domain name Executor, version 1). Its batch entry 0xe4f01954 (calls, deadline, dataHash, signature) checks the deadline and that dataHash matches the calls, then STATICCALLs the account's own 0x6f8082c4, which only the account may call ('internal only'); it builds the EIP-712 digest over (AUTH_TYPEHASH, deadline, dataHash) with the domain separator in slot 3 and recovers it by STATICCALL to address 1 with all remaining gas (pc 0x13e1). The batch continues only if the recovered address equals ADDRESS (pc 0x948), else it reverts 'invalid signature'. Owner functions (ownerWithdrawNative, ownerWithdrawToken, setAllowedTarget, transferOwnership) compare CALLER with slot 0 (pc 0x216), which is zero at this account. With real code EIP-8151 stops recovering the account and EIP-3607 stops it sending, so its ETH has no exit.

### Checks

- Header facts: this address alone, at block 26,438,999; 779 addresses run this code.
- Ruled out: the old claim (a stored owner key that can be replaced): the recovered signer is compared with the account itself, not with the stored owner; the owner slot is zero here and transferOwnership needs the owner, so nothing can set it.
- Ruled out: an ERC-1271 or code-aware path: neither 1626ba7e nor 0b135d3f is in the logic's bytecode; the recovery's result goes straight to the ADDRESS comparison.
- Ruled out: a signature-free exit at this account: owner withdrawals and transferOwnership revert 'only owner'; the logic's two other batch entries (0xba73a666, 0xcd5a2629) revert 'reentrant' here because their lock slot 2 is unset at this account, and nothing in the logic sets it from zero.
- Ruled out: fixed-gas-recovery: the recovery STATICCALL forwards all remaining gas.
- Ruled out: breaks-by-itself: the study's replay record has no transaction of this account or logic; the dossier lists none. Its last recovery (study table) was in tx 0xc8a1...12c3 of 2025-10, a type-4 relayer batch sent to the logic's address, which succeeded.
- Ruled out: unused address: nonce 12, 0.0009 ETH, and an ETH transfer in at block 26,349,421; EIP-7702 accounts get no per-copy rows, and 779 addresses run this logic.
- Ruled out: other assets: only the ETH balance was read; whether it holds unpriced tokens was not read, so the card names only its ETH.
- Copies (#3670): 778 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 779 -> 33, in use (#3670).
- 2026-12-23: family keyed by the delegate (#4933, #3670).
- 2026-12-24: copies 33 -> 778, every account on the delegate at the block (#4188).
