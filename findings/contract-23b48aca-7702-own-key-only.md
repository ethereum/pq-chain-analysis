---
id: contract-23b48aca-7702-own-key-only
format: 2
title: Own-key signatures stop counting for accounts that take this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  code: bytecode
  code_url: https://etherscan.io/address/0x23b48acacaf09e812dfb0b281d46c7273a711d7e#code
  copies: 18
  family: 7c37022c5ac67027ebfefc5c8db63fc3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before an account on this logic takes real
  code.
evidence_level: bytecode
checks:
- id: code
  code: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  is: contract
  says: 'this address holds real code: it is the logic, not a delegated account'
  for:
  - notes
- id: own
  bytecode: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  has: 5b5f306104de84846106f8565b6001600160a01b031614
  says: the signature check compares the ECDSA-recovered address with the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: erc
  bytecode: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  has: 5b5f6102ba83836104d2565b6102cc576001600160e01b03196102d5565b630b135d3f60e11b5b
  says: isValidSignature returns the magic value only when that own-key check passes, else 0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: junk
  call: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000417d5c11dbec128ffc461b449d0afe8f5c10816a53f4cd007c09525bc8fb01b979472893fb58564e562ce87704bdc04e6351cf06b849ed32bf111afd24197b96761c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a valid signature by another key (0xfcad0b19) is refused
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  has: 3330148061061c575033734337084d9e255ff0702461cf8895ce9e3b5ff108145b8061063a57503373d6e7b4cd380c5d5459d37f96bf11c1300ce9e198145b61055257
  says: execute runs only when the caller is the account itself, the EntryPoint or the batch contract 0xd6e7b4cd
  for:
  - action
  - evidence-2
  - what
- id: stranger
  call: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xb61d27f60000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not from self, EntryPoint, or FinalBatchDelegator
  says: any other caller is refused
  for:
  - evidence-2
- id: selfexec
  call: '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  from: '0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198'
  data: '0xb61d27f60000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the batch contract's call to execute succeeds with no signature
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x23b48acacaf09e812dfb0b281d46c7273a711d7e'
  is: '0'
  says: this address holds no ETH
  for:
  - evidence-2
- id: bexec
  bytecode: '0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198'
  has: 7fb61d27f68746b0955d4867ce6e77d35c62208909547ca5c62d2a533c00d5b837
  says: the batch contract builds calls to an account's execute(address,uint256,bytes)
  for:
  - evidence-3
  - what
- id: notallowed
  call: '0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x6b13fcb100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not allowed
  says: the batch function refuses a caller not on its allowlist
  for:
  - evidence-3
  - what
- id: ownerset
  call: '0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198'
  from: '0x183782e7639d34838ca87f77af91205648b5e335'
  data: '0x98750a8300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can add a caller to the allowlist
  for:
  - evidence-3
  - what
- id: notowner
  call: '0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x98750a8300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Not owner
  says: anyone else cannot change the allowlist
  for:
  - evidence-3
  - what
- id: owner
  storage: '0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198'
  slot: '0x0'
  is: '0x000000000000000000000000183782e7639d34838ca87f77af91205648b5e335'
  says: the batch contract's owner is 0x183782e7, and it is not paused
  for:
  - evidence-3
- id: ownernonce
  nonce: '0x183782e7639d34838ca87f77af91205648b5e335'
  min: 3
  says: 'the owner key has sent transactions: it is live'
  for:
  - evidence-3
- id: paused
  call: '0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198'
  fn: paused()(bool)
  is: false
  says: the batch contract is not paused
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-23b48aca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, re-rated from the old LOW to INFORMATIONAL. 0x23b48aca is unverified
    EIP-7702 account logic whose isValidSignature and validateUserOp accept a signature only when it recovers to
    the address the code runs at, with all gas forwarded: an account that takes this logic as real code loses its
    own-key signatures, while a delegation keeps working, so PQ-20 migration notice. Impact is liveness, not funds-locked,
    because the batch contract 0xd6e7b4cd (not paused) can call execute without a signature for callers its live
    owner allows. The delegated accounts and that allowlist need logs and stay open questions, so it stays a candidate.
    The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/erc bytecode compare the recovered signer with ADDRESS, junk call returns 0xffffffff, gate/stranger/selfexec and batch-contract checks hold; the eip ref covers delegation exemption"
  claims: "7f1f436477e520cf352c085c42960a51f93d3ecb26acf2894d5ce34d87766fe2"
- who: "skylenet:T-01a2620f-4d64-73ce-a407-8278e81861d8, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run checks settle it: isValidSignature and validateUserOp recover only to the account's own address (own, erc, junk), and the signature-free batch route keeps funds movable (selfexec, gate)"
  claims: "7f1f436477e520cf352c085c42960a51f93d3ecb26acf2894d5ce34d87766fe2"
related: []
---

## What happens

This EIP-7702 account logic accepts only signatures that recover to the account's own address. As real code that key recovers nothing; a delegation keeps working. A batch contract whose owner picks its callers can still move an account's funds through execute.

## Evidence

- [The code](https://etherscan.io/address/0x23b48acacaf09e812dfb0b281d46c7273a711d7e#code) approves a signature only when ECDSA returns the address it runs at; another key's signature gets 0xffffffff.
- [Its execute](https://etherscan.io/address/0x23b48acacaf09e812dfb0b281d46c7273a711d7e#code) runs only for the account itself, the EntryPoint or batch contract 0xd6e7b4cd; this address holds no ETH.
- [The batch contract](https://etherscan.io/address/0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198#code) calls an account's execute for callers its owner allows; it is not paused.

## Reviewer notes

### Mechanism

Unverified code, 3,705 bytes, read from its disassembly: an ERC-4337 v0.8 Simple7702Account-style logic (EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108; selectors execute, executeBatch, validateUserOp, isValidSignature, getNonce, entryPoint, token receivers). isValidSignature (0x2af) and validateUserOp (via 0x598) call 0x4d2, which recovers the signer with ECDSA (precompile called with all gas at 0x8a7) and compares it with ADDRESS; isValidSignature returns 0x1626ba7e on a match, else 0xffffffff. No stored key and no other ERC-1271 path. execute and executeBatch (0x5fc) require CALLER to be ADDRESS, the EntryPoint, or 0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198, else revert 'not from self, EntryPoint, or FinalBatchDelegator'. That contract's batch function 0x6b13fcb1 requires it unpaused and the caller in an allowlist (mapping at slot 1), then calls execute (0xb61d27f6) on the account named in each item, with a token transfer or an ETH amount. Its owner 0x183782e7639d34838ca87f77af91205648b5e335 (an EOA, nonce 3, slot 0) sets the allowlist through 0x98750a83. An account that took this logic as real code would get no address back from ecrecover for its own key, so its signatures and user operations would fail; the batch contract's route needs no signature and stays open, so its funds can still be moved by allowed callers.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: breaks-by-itself: the recovery forwards all gas (DUP6 GAS STATICCALL), so no fixed gas amount fails under EIP-8151; the dossier lists no replay.
- Ruled out: erc1271: the code answers isValidSignature itself, and only for a signature of the account's own key; it never asks another contract.
- Ruled out: funds-locked: the batch contract's allowed callers reach execute with no signature of the account, and its live owner sets who is allowed.
- Ruled out: unused-implementation: this address is the logic itself (a contract, nonce 1, holding no ETH), not an account; EIP-7702 accounts get no rows of their own and share this logic's card. The study's tables count 17 accounts on this code; none is named or checked here.
- Ruled out: old card: filed LOW; a change that needs the account to move to real code is a migration notice, INFORMATIONAL.

### Questions

- Which accounts hold an EIP-7702 delegation to this address at block 26,438,999? The study's tables count 17; listing them needs logs or a scan.
- Which callers does the batch contract 0xd6e7b4cd380c5d5459d37f96bf11c1300ce9e198 allow at the block? Only its logs list the allowlist its owner sets.
- Whose money do the accounts on this logic hold: their own holders', or the batch contract operator's?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
