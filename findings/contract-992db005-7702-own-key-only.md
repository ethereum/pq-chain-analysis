---
id: contract-992db005-7702-own-key-only
format: 2
title: DeBox account logic would refuse this account's key once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x992db005061f64fd48d85d6e312d912adfa89471'
  code: bytecode
  code_url: https://etherscan.io/address/0x992db005061f64fd48d85d6e312d912adfa89471#code
  copies: 1
  admin: '0xc248edad808faa531e7fd0b64ea5f97d122f0ab5'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move funds out to an account with another key, before this account takes
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x992db005061f64fd48d85d6e312d912adfa89471'
  is: delegation
  target: '0x15737ecf3e802ab57c92a307bf9225cac9d7e47d'
  says: the account's code is an EIP-7702 delegation to the DeBox account logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x992db005061f64fd48d85d6e312d912adfa89471'
  is: 28
  says: the account has sent 28 transactions with its own key
  for:
  - evidence-2
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x992db005061f64fd48d85d6e312d912adfa89471'
  is: '815970142359530'
  says: the account holds about 0.00082 ETH
  for:
  - evidence-2
  - what
- id: domain
  bytecode: '0x15737ecf3e802ab57c92a307bf9225cac9d7e47d'
  has: 4465426f78373730324163636f756e74
  says: the logic's EIP-712 domain name is DeBox7702Account
  for:
  - what
- id: ecrec
  bytecode: '0x15737ecf3e802ab57c92a307bf9225cac9d7e47d'
  has: 60015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: sigeq
  bytecode: '0x15737ecf3e802ab57c92a307bf9225cac9d7e47d'
  has: 5b90610e2f565b509060018060a01b03163014
  says: the recovered signer is compared with the address the code runs at (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcall
  bytecode: '0x15737ecf3e802ab57c92a307bf9225cac9d7e47d'
  has: 3033036105e757
  says: execute runs without a signature only when the caller is the account itself
  for:
  - action
  - justification
  - what
- id: relayer
  bytecode: '0x15737ecf3e802ab57c92a307bf9225cac9d7e47d'
  has: 33610ae3565b1561024357
  says: any other caller must be a listed relayer, else execute reverts
  for:
  - what
- id: erc1271
  selector: '0x15737ecf3e802ab57c92a307bf9225cac9d7e47d'
  fn: isValidSignature(bytes32,bytes)
  says: the logic answers ERC-1271 requests through the same recovery routine
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-992db005, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x992db005 is an EOA (nonce 28) delegated by EIP-7702 to the unverified
    DeBox account logic 0x15737ecf, which runs execute without a signature only when the account calls itself and
    otherwise requires a listed relayer bringing a signature that recovers to the account; ERC-1271 uses the same
    check and ecrecover gets all gas. The owner''s setRelayer works only at the logic''s own address and no function
    moves funds, so if the account took this logic as real code its 0.00082 ETH would lock: PQ-20, INFORMATIONAL.
    This row was added in this lane for the account that uses the logic. Bytecode evidence only, so it stays a candidate.
    The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks pass; bytecode shows execute runs on CALLER==ADDRESS or a relayer with a signature recovering to ADDRESS; owner fn ecd8dc3a only sets relayers at the logic address"
  claims: "528c31b44ff613a07b979e33e83336b57383e7501234517ba50256adca2df77b"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic compares every recovered signer, for execute and ERC-1271, with the account's own address. All 9 checks re-ran ok on the node at block 26,438,999."
  claims: "0f391a603fce78b9939e3955acfee61eeed586989ca4a35397e73117c9db54db"
related: []
---

## What happens

This account delegates to DeBox account logic that runs calls only when the account calls itself or a relayer brings a signature recovering to the account. The delegation keeps working. As real code its own key would recover nothing and it could not send transactions, so what it holds would lock.

## Evidence

- The [account logic](https://etherscan.io/address/0x15737ecf3e802ab57c92a307bf9225cac9d7e47d#code) compares every recovered signer, for execute and ERC-1271, with the account's own address.
- The [account](https://etherscan.io/address/0x992db005061f64fd48d85d6e312d912adfa89471) is an EIP-7702 delegation to that logic, has nonce 28 and holds 0.00082 ETH.

## Reviewer notes

### Mechanism

The account's code is 0xef0100 plus 0x15737ecf (unverified; its EIP-712 domain name is DeBox7702Account, version v0.4.0). execute (selector 0x3b9d435a: calls, nonce, deadline, signature) checks the deadline and an unused nonce, then if CALLER == ADDRESS runs the calls with no signature (0x48d). Otherwise the caller must be a relayer listed in the logic contract's own storage (isRelayer via 0xae3, revert at 0x243), the typed hash is built and the routine at 0xbf2 recovers the signer (ecrecover STATICCALL forwarding GAS at 0x11c8) and requires it to equal ADDRESS (0xc08-0xc14). isValidSignature (0x1626ba7e) uses the same routine, on the raw hash and on the eth_sign hash. The calls then run with CALL forwarding GAS (0xd54). With real code at the account, EIP-8151 returns nothing for its key and EIP-3607 stops the self-call, so nothing it holds can be moved through this logic.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (60015afa), so EIP-8151 alone breaks nothing here.
- Ruled out: another key: owner() returns the constant 0xc248edad...0ab5, whose only function (selector 0xecd8dc3a) sets relayers and reverts unless the code runs at the logic address itself; relayers only submit, the signature must still recover to the account.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature answers only for signatures recovering to ADDRESS, and no external isValidSignature call is made.
- Ruled out: the dossier has no scan, use or replay leads for this added row; no transaction is cited.
- Ruled out: the logic was judged from disassembled runtime code; the decompiled file served as a lead only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
