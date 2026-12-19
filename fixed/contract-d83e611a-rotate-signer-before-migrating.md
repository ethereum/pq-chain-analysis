---
id: contract-d83e611a-rotate-signer-before-migrating
format: 2
title: Order signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored signer moves its account to real code; the live owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd83e611af1bb562db4702fcca44f34a859950514'
  code: decompiled
  code_url: code/0x94f9f3b0cbeef4a324bd4bb8c5c8d6513cd5cfebff11b6e6f0bf873bdc1a5724.sol
  copies: 2
  family: 037da16fc95cf6f6299a267170a4454f
  upgradeable: 'no'
  admin: '0x5dff63445b53d1dc8bcb2cf2081b3dc4cf9d9e13'
value:
  usd: 2732
  basis: held
activity:
  txs_90d: 3651
impact: liveness
action: Set a new order signer with setSigner (0x6c19e783) from the owner account before the current signer's account
  takes real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xd83e611af1bb562db4702fcca44f34a859950514'
  has: 5b6020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xd83e611af1bb562db4702fcca44f34a859950514'
  has: 5b1480156106215750600160009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b1561063757631626ba7e60e0
  says: isValidSignature returns 0x1626ba7e only when the recovered address equals the signer in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: sgslot
  call: '0xd83e611af1bb562db4702fcca44f34a859950514'
  fn: signer()(address)
  is: '0x2911085e4715ae2EAe6802709FE6ba7252E3a647'
  says: the stored signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: junk
  call: '0xd83e611af1bb562db4702fcca44f34a859950514'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature by another key is refused
  for:
  - evidence-1
  - what
- id: sgcode
  code: '0x2911085e4715ae2eae6802709fe6ba7252e3a647'
  is: empty
  says: the signer is a plain account
  for:
  - evidence-2
  - justification
- id: sgnonce
  nonce: '0x2911085e4715ae2eae6802709fe6ba7252e3a647'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-2
- id: owner
  call: '0xd83e611af1bb562db4702fcca44f34a859950514'
  fn: owner()(address)
  is: '0x5DFf63445B53d1DC8BCb2cF2081b3Dc4cF9d9E13'
  says: the owner
  for:
  - action
  - evidence-3
  - justification
- id: owncode
  code: '0x5dff63445b53d1dc8bcb2cf2081b3dc4cf9d9e13'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-3
  - justification
- id: ownnonce
  nonce: '0x5dff63445b53d1dc8bcb2cf2081b3dc4cf9d9e13'
  is: 33
  says: 'the owner has sent 33 transactions: a live key'
  for:
  - evidence-3
  - justification
- id: setsel
  selector: '0xd83e611af1bb562db4702fcca44f34a859950514'
  fn: setSigner(address)
  says: the contract has setSigner
  for:
  - action
  - evidence-3
- id: setok
  call: '0xd83e611af1bb562db4702fcca44f34a859950514'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5dff63445b53d1dc8bcb2cf2081b3dc4cf9d9e13'
  is: 0x
  says: the owner can set a new signer at the block
  for:
  - action
  - evidence-3
  - justification
- id: setdenied
  call: '0xd83e611af1bb562db4702fcca44f34a859950514'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2911085e4715ae2eae6802709fe6ba7252e3a647'
  reverts_with: '0x30cd7471'
  says: another account cannot set the signer
  for:
  - action
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd83e611af1bb562db4702fcca44f34a859950514'
  is: '2732400000'
  says: the contract holds 2,732.4 USDC
  for:
  - what
- id: allow
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xd83e611af1bb562db4702fcca44f34a859950514'
  - '0x111111125421ca6dc452d289314280a0f8842a65'
  is: '1678500000'
  says: the contract lets 0x111111125421ca6dc452d289314280a0f8842a65 pull 1,678.5 USDC
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x64dc4b0f9d1cbbb506ea1ab83d19c5d0dd4c8dfe431deed2f9fbd7ae56251205'
  to: '0xa243d7d2e2e7984511331dbbf2cf3acfe7dccc96'
  ok: true
  says: a fill at block 26,434,168 in which this contract's USDC moved and the order contract logged a fill
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d83e611a, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: set value.whose to operator, not ''not established''. Only the owner can withdraw the
    USDC (call 0x01e33667 withdrawToken(USDC, owner, 2,732.4 USDC) from 0x5dff…9e13 returns; from 0x2911…a647 reverts
    0x30cd7471); it is refilled from treasury account 0x2547…5ac5e (2,500 USDC, tx 0xbb8d3c5a…); each fill delivers
    the TSLAon bought to a different third account (0x0b5c…7b9d in 0x64dc…, 0xf968…7dcf in 0xa222…). Header should
    read ''Holds … $2,732, the operator''s (this address)''.; what-1 (wording,  (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified maker contract (2 addresses, not upgradeable): isValidSignature accepts orders only
    when ECDSA recovers signer() 0x2911...a647 (no code); takers fill through the 1inch router from its USDC (2,732
    held, 1,678.5 approved); no function trades without the signature, so not the automation ruling; owner can setSigner.
    LOW -> INFORMATIONAL PQ-17, liveness, candidate. Refuter''s what-1 wording was applied; its whose=operator objection
    was declined: the owner-only withdraw and a treasury refill show control, not ownership (whose stays unset).'
related: []
---

## What happens

This contract approves orders for itself (ERC-1271) only when ECDSA recovers its one stored signer. A limit-order contract fills them from its USDC (2,732 held, 1,678.5 approved). If the signer's account takes real code, its orders are refused; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd83e611af1bb562db4702fcca44f34a859950514#code) recovers the signer with ECDSA and compares it with the stored signer; no ERC-1271 call.
- [An order fill](https://etherscan.io/tx/0x64dc4b0f9d1cbbb506ea1ab83d19c5d0dd4c8dfe431deed2f9fbd7ae56251205) moved this contract's USDC; the signer 0x2911…a647 is a plain account.
- [The owner](https://etherscan.io/address/0x5dff63445b53d1dc8bcb2cf2081b3dc4cf9d9e13), a plain account with nonce 33, can replace the signer.

## Reviewer notes

### Mechanism

Unverified, not a proxy. isValidSignature(bytes32,bytes) runs OpenZeppelin tryRecover (precompile 1, all remaining gas) and returns 0x1626ba7e only when there is no recovery error and the recovered address equals signer() in slot 1; else 0xffffffff. setSigner (0x6c19e783) and transferOwnership (0x13af4035) require the owner in slot 0 (error 0x30cd7471). The owner can also approveToken (0xda3e3397), withdrawToken (0x01e33667) and withdrawETH. The contract approves 0x111111125421ca6dc452d289314280a0f8842a65 for 1,678.5 USDC, and that contract emitted the fill log in 0x64dc4b0f…, where USDC left this contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the recovered address is only compared with the stored signer; the signer is never called.
- Ruled out: direct-path: approving an order needs the signer's signature; the owner could withdraw the funds, but no function approves an order without a signature.
- Ruled out: rechecked-later: the order is checked in the same fill that uses it, so it is a notice, not a rated finding.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas; the replay of 0x64dc4b0f… succeeds under EIP-8151 alone (368,955 gas used, limit 471,384) and with a delegation at the signer; it reverts with real code at the signer. It is not cited because the fill's other steps are not traced.
- Ruled out: key-state: signer() is 0x2911085e4715ae2eae6802709fe6ba7252e3a647, no code, nonce 0; it is the one address recovered in 739 calls in the two weeks before the block.
- Ruled out: in use: 3,670 transactions in the 90 days before the block, last at block 26,438,430. One copy of this code exists; this address holds almost all of the family's value.
- Ruled out: whose: the owner can withdraw the USDC, which shows control, not ownership; whose is left unset.
- Ruled out: old card rated LOW; a key holder that must move its own account to real code is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
