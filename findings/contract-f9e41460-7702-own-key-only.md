---
id: contract-f9e41460-7702-own-key-only
format: 2
title: "Account's own-key-only logic stops working if it takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26664900
contract:
  address: "0xf9e41460c7d5716820ae13cf35712525a598a12f"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf9e41460c7d5716820ae13cf35712525a598a12f#code
  proxy_of: 
  copies: 11
  family: '0xcf37cded067377ecfddafd8fb5efb159bce401e62f97e0eaf89b24248fc79a6f'
  upgradeable: 
  admin: 
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: bytecode
checks:
- id: "deleg"
  code: "0xf9e41460c7d5716820ae13cf35712525a598a12f"
  is: "delegation"
  target: "0x3be59da4ab2c8b8488e0e98dff528fa19d669cea"
  says: "the account's code is an EIP-7702 delegation to the delegate"
  for:
  - what
  - evidence-1
- id: "impl"
  code: "0x3be59da4ab2c8b8488e0e98dff528fa19d669cea"
  is: "contract"
  bytes: 2423
  says: "the delegate is a 2423-byte contract"
  for:
  - what
- id: "own"
  bytecode: "0x3be59da4ab2c8b8488e0e98dff528fa19d669cea"
  has: "306103b98286866105dc565b6001600160a01b0316146103e057"
  says: "the batch goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: "prec"
  bytecode: "0x3be59da4ab2c8b8488e0e98dff528fa19d669cea"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: "sel-exec"
  selector: "0x3be59da4ab2c8b8488e0e98dff528fa19d669cea"
  fn: "execute((address,uint256,bytes)[],uint256,uint256,bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xf9e41460c7d5716820ae13cf35712525a598a12f"
  is: "0"
  says: "the account holds no ETH"
  for:
  - evidence-2
- id: "nonce"
  nonce: "0xf9e41460c7d5716820ae13cf35712525a598a12f"
  is: 1
  says: "the account has sent 1 transaction"
  for:
  - evidence-2
- id: "eip"
  ref: "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"
  says: "ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers"
  for:
  - action
  - justification
  - what
- id: "eip3607"
  ref: "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"
  says: "an account with real code cannot send transactions"
  for:
  - what
sources:
- who: "skylenet:T-01a28ea5-ff0c-74e0-843d-6f6cf644e3f1, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers the batch signer and goes on only when it equals ADDRESS (own, prec); no caller gate, stored key or ERC-1271 path in the 2,423-byte delegate"
  claims: "8bbf65f64e8ab5a94f3da91869e8919c4fa2ae5a10e357d8b1c49da3d1bad2f5"
related: []
---

## What happens

This account delegates through EIP-7702 to batch-call logic that runs a batch only when the signature recovers the account itself. A delegation keeps working; as real code its key would recover nothing; it holds no ETH.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x3be59da4ab2c8b8488e0e98dff528fa19d669cea#code) checks the batch's signature against the account's own address and goes on only when it matches.
- This [account](https://etherscan.io/address/0xf9e41460c7d5716820ae13cf35712525a598a12f) delegates to that code, has sent 1 transaction and holds no ETH.

## Reviewer notes

### Mechanism

The delegate (2,423 bytes, no verified source) has one value-moving function, execute((address,uint256,bytes)[],uint256,uint256,bytes): it requires the block time to be at most the deadline and the nonce to equal the stored one, hashes the batch with the nonce and deadline under an EIP-712 domain, recovers the signer through the 0x01 precompile and goes on only when it equals the account's own address (ADDRESS), then bumps the nonce. executeDigest(...), nonce() and domainSeparator() are views. No stored key and no ERC-1271 call stand beside the comparison. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the batch cannot run for this account.

### Checks

- Read from a disassembly of the delegate's runtime code at block 26664900; the guard windows in the checks are the bytes of the comparisons and the recovery call.
- The account's balance and nonce are checks at the block; copies (11) are the designator's count at block 26,663,900, and the family is the hash of 0xef0100 plus the delegate's code.

### History

- 2026-12-19: read for #3693 (the own-key-only delegates #3659 left as leads); scaffolded at block 26664900.
- 2026-12-19: #3776: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call; corrections: the recovered signer is compared with ADDRESS after the recovery, not passed to it, and the `own` window now covers that comparison; impact `liveness` at value $0; `copies` is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 11, every account on the delegate at block 26,664,900 (#3670).
