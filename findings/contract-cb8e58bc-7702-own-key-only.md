---
id: contract-cb8e58bc-7702-own-key-only
format: 2
title: Account's signature check accepts only its own key, lost if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account is delegated; with real code its own key stops counting and no other key
  can sign.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb8e58bc1b5c599cb112d9482011832819ac8df4'
  code: bytecode
  code_url: https://etherscan.io/address/0xcb8e58bc1b5c599cb112d9482011832819ac8df4#code
  copies: 1
value:
  usd: 5
  whose: operator
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out and adopt logic with another key, before giving this account
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xcb8e58bc1b5c599cb112d9482011832819ac8df4'
  is: delegation
  target: '0x93ebd6376d0d8c03f664d688d08146de8d04ba0b'
  says: the account holds an EIP-7702 delegation to the code that answers its signature checks
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  bytecode: '0x93ebd6376d0d8c03f664d688d08146de8d04ba0b'
  has: 60015afa
  says: the delegate code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: self-compare
  bytecode: '0x93ebd6376d0d8c03f664d688d08146de8d04ba0b'
  has: 6001600160a01b031630149050
  says: the recovered address is masked to 160 bits and compared with the address the code runs at, the account
    itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other-key
  call: '0xcb8e58bc1b5c599cb112d9482011832819ac8df4'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x9c22ff5f21f0b81b113e63f7db6da94fedef11b2119b4088b89664fb9a3cb658'
  - '0x9a9fbf1a568bf9f1132b90e6a517d8269adcc81386fe9e0e84c2116acedd1d483d9f7ea485ff7e975bd0d1808e533b1862411654237543b605635d03b55dc6081c'
  is: '0xffffffff'
  says: a valid ECDSA signature by another key is refused
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcb8e58bc1b5c599cb112d9482011832819ac8df4'
  is: '2560046680504656'
  says: the account holds about 0.0026 ETH
  for:
  - action
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cb8e58bc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account whose unverified delegate accepts a signature (ERC-1271 and signed paths) only
    when it recovers the account''s own address; a valid signature from another key is refused. INFORMATIONAL PQ-20
    notice, not LOW: the key stops counting only if the account takes this logic as real code; a delegation keeps
    working. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to 0x93ebd637 confirmed; its one ecrecover call and one recovered==ADDRESS compare are in the code, and isValidSignature refuses another key's signature (0xffffffff)"
  claims: "be50018241b653c1d084cf09d0038de2f64a01a49062a74d1498e92ba2af2782"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account delegates to code that compares the recovered signer with the account's own address. All 5 checks re-ran ok on the node at block 26,438,999."
  claims: "5681086bd000be315f388b993d1a1fdfafd4d98ded51bdf94b91f8158b89ef84"
related: []
---

## What happens

This account runs delegated logic that answers other contracts' signature checks by recovering an ECDSA signature and accepting it only when it is the account's own key. If the account takes this logic as real code, that key stops counting; the EIP-7702 delegation keeps working.

## Evidence

- [The account](https://etherscan.io/address/0xcb8e58bc1b5c599cb112d9482011832819ac8df4) delegates to [code](https://etherscan.io/address/0x93ebd6376d0d8c03f664d688d08146de8d04ba0b#code) that compares the recovered signer with the account's own address.
- [The account](https://etherscan.io/address/0xcb8e58bc1b5c599cb112d9482011832819ac8df4) holds about 0.0026 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x93ebd637 (unverified). Its isValidSignature(bytes32,bytes) handler (dispatch at 0x1e04) reads r, s and v from the signature and calls OpenZeppelin-style tryRecover (0x3273): s above half the curve order is refused, then a STATICCALL to the ecrecover precompile with all remaining gas. At 0x1ecf the recovered address is masked and compared with ADDRESS, the account itself; only on a match does it return the ERC-1271 magic 0x1626ba7e, else 0xffffffff. This is the only call to the precompile in the code. No stored key and no ERC-1271 fallback stand beside it. The other entry points are either guarded by msg.sender == address(this) (revert 'self only', four functions that the account reaches by sending a transaction to itself) or are flash-loan and swap callbacks gated on fixed callers (Spark, Morpho, Balancer V3 Vault, Uniswap V4 PoolManager) or on a derived pool address. Under EIP-8151 a delegation still recovers, so nothing changes while the account stays delegated. If the account installs this logic as real code, ecrecover returns nothing for it and isValidSignature refuses every signature; the account also cannot send transactions (EIP-3607), so the self-only functions and its ETH have no exit through this logic.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second key or an ERC-1271 path: the code has one call to the precompile, and its result is compared only with the account's own address (bytecode at 0x1ecf); a valid signature by another key is refused (call returns 0xffffffff).
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (PUSH1 1, GAS, STATICCALL), so nothing breaks at activation with nobody migrating.
- Ruled out: an unused address: the account holds a live delegation, about 0.0026 ETH and has nonce 3 at the block; the dossier lists no copies or dependents.
- Ruled out: a signed path that moves funds inside this code: the recovery only answers isValidSignature; funds move through the self-only functions, which need the account to call itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
