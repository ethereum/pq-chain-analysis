---
id: contract-06448497-7702-own-key-only
format: 2
title: This account's own signed transfers stop if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0644849739ffe5e30d1b3731d211bb11285dd411'
  code: bytecode
  code_url: https://etherscan.io/address/0x0644849739ffe5e30d1b3731d211bb11285dd411#code
  copies: 2
  family: '0x3dadd06da91b046d8228635485053f0dcae6ea957614315770195acec8335976'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0644849739ffe5e30d1b3731d211bb11285dd411'
  is: delegation
  target: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  says: the account's code is an EIP-7702 delegation to the router 0x8830b461
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x0644849739ffe5e30d1b3731d211bb11285dd411'
  is: 6
  says: the account's nonce is 6 at the block
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0644849739ffe5e30d1b3731d211bb11285dd411'
  is: '642698700000'
  says: the account holds 0.0000006426987 ETH at the block
  for:
  - evidence-3
- id: map
  call: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  data: '0x456f1c718f80a59a00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000008dadb7551cd6bc889ca6eb3562537546bf90119b'
  says: the router runs module 0x8dadb755 for selector 0x8f80a59a
  for:
  - evidence-2
  - what
- id: no1271
  call: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  data: '0x456f1c711626ba7e00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the router maps no module for isValidSignature
  for:
  - notes
- id: noexec
  call: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  data: '0x456f1c71b61d27f600000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the router maps no module for execute(address,uint256,bytes)
  for:
  - notes
- id: fallback
  bytecode: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  has: 565b03915af4
  says: the router's fallback delegate-calls the module with all remaining gas
  for:
  - notes
- id: lookup
  bytecode: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  has: 63456f1c7160e01b8152
  says: the fallback asks the router for the module of the called selector
  for:
  - notes
- id: selfcmp
  bytecode: '0x8dadb7551cd6bc889ca6eb3562537546bf90119b'
  has: 5b306001600160a01b039091160361035457
  says: the module compares the recovered address with ADDRESS, the account the code runs at, and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bl06
  bytecode: '0x8dadb7551cd6bc889ca6eb3562537546bf90119b'
  has: 424c30363a20696e76616c6964207369676e6174757265
  says: 'the revert on a mismatch is ''BL06: invalid signature'''
  for:
  - evidence-2
- id: ec
  bytecode: '0x8dadb7551cd6bc889ca6eb3562537546bf90119b'
  has: 6040830152606082015282805260015afa15610345
  says: the module calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: ownok
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x8f80a59a000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004164e6ecec5c527ad0712c07cc5499c56aad1396069dd292412270ba260bbce85d74cee91b174dd9dfe5bba0c9bfdd1545e3e29311beea2cc5391e559b1f5f3df31c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0xef01008830b4616ed800dc57ecf382ad10c644ddb07906'
  reverts_with: 'BL07: token fee failed'
  says: with the delegation at a fresh key's address, that key's signature passes and the call fails later, at the
    token fee
  for:
  - evidence-1
  - what
- id: otherno
  call: '0x0644849739ffe5e30d1b3731d211bb11285dd411'
  data: '0x8f80a59a000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004164e6ecec5c527ad0712c07cc5499c56aad1396069dd292412270ba260bbce85d74cee91b174dd9dfe5bba0c9bfdd1545e3e29311beea2cc5391e559b1f5f3df31c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'BL06: invalid signature'
  says: the same signature, from a key that is not the account's, is refused at this account
  for:
  - evidence-1
  - what
- id: owner
  call: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  fn: owner()(address)
  is: '0xf7bce56e633dc5b0250633fcac0f388fa5a85622'
  says: the router's owner is 0xf7bce56e
  for:
  - notes
- id: ownernonce
  nonce: '0xf7bce56e633dc5b0250633fcac0f388fa5a85622'
  is: 54
  says: the router's owner is a key that has sent 54 transactions
  for:
  - notes
- id: setter
  bytecode: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  has: 60018060a01b035f541633146103ee56
  says: the router's module setter requires the caller to be the owner in slot 0
  for:
  - notes
- id: settx
  tx: '0x5289a08e45b20c2e577f3c9e929fe58b479c4ed8cafae37ad2dfe0f13fa2f652'
  to: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  ok: true
  says: the owner's transaction that mapped selector 0x8f80a59a to the module
  for:
  - notes
- id: setlog
  logs: '0x8830b4616ed800dc57ecf382ad10c644ddb07906'
  topic: '0x687d2f76e65b85586560c7cec7def9f16e35a9cb1b5d1038fcc24654ba11d43b'
  from: 25393464
  to: 25395464
  count: 1
  has: 8dadb7551cd6bc889ca6eb3562537546bf90119b
  says: in the first 2,000 blocks after deployment the router mapped one selector, to this module
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a delegation still recovers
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
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06448497, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-172, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: EIP-7702 account delegating to router 0x8830b461, whose only mapped module (0x8f80a59a -> 0x8dadb755)
    runs a signed transfer that accepts only the account''s own key; PQ-20 INFORMATIONAL migration notice, candidate
    (unverified bytecode). Refuter agreed. The author''s open question on later module mappings: XATU''s logs show
    the router emitted one ModuleSet event in all, in block 25,393,473, up to block 26,438,999.'
- who: "reader-172"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: the account delegates to the router (deleg), module 0x8dadb755 compares the signer with ADDRESS (selfcmp), a fresh key passes (ownok), this account refuses it (otherno)."
  claims: "61e9578ae493c2d2f1253f1dd1153c4eb5795248c8046a3a472c885d189fc6a5"
related: []
---

## What happens

This account runs a router through an EIP-7702 delegation, which keeps working. Its signed transfer function acts only when the account's own key signs. If the account takes this logic as real code, its key recovers nothing and it cannot send transactions.

## Evidence

- The [router](https://etherscan.io/address/0x8830b4616ed800dc57ecf382ad10c644ddb07906#code), run at another address, accepts a transfer signed by that address's key; this [account](https://etherscan.io/address/0x0644849739ffe5e30d1b3731d211bb11285dd411) refuses the same signature.
- Its transfer [module](https://etherscan.io/address/0x8dadb7551cd6bc889ca6eb3562537546bf90119b#code) is unverified bytecode that recovers the signer with all remaining gas and compares it with the address the code runs at.
- The [account](https://etherscan.io/address/0x0644849739ffe5e30d1b3731d211bb11285dd411) delegates to the router, has nonce 6 and holds 0.00000064 ETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 indicator for router 0x8830b461 (unverified, 2,680 bytes). The router reads its own code: under a delegation it takes the delegate's address from it (EXTCODECOPY of ADDRESS), then in its fallback asks that router for the module of the called selector (staticcall 0x456f1c71) and DELEGATECALLs it with all gas, so the module runs in the account's context. The router's owner 0xf7bce56e (an EOA, nonce 54) mapped selector 0x8f80a59a to module 0x8dadb755 in transaction 0x5289a08e. That function (a relayed token transfer with a fee, a deadline and a nonce) builds an EIP-712 digest whose verifyingContract is the router, recovers the signer through the ecrecover precompile with GAS, and reverts with 'BL06: invalid signature' unless the recovered address equals ADDRESS, the account. It then spends the nonce at the router (which requires the caller to be the account) and makes the token transfers. Placing the delegation at a fresh key's address and calling with that key's signature passes the signature and nonce steps and fails later at the token fee transfer (the token has no code); the same calldata at this account reverts with BL06. No ERC-1271 or second key stands beside the recovery. Under EIP-8151 a delegation still recovers, so nothing changes while the account keeps it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the router maps nothing for isValidSignature (0x1626ba7e), execute (0xb61d27f6), executeBatch (0x34fcd5be), ERC-7579 execute (0xe9ae5c53) or validateUserOp (0x19822f7c) at the block, so no other signature check runs at the account.
- Ruled out: breaks-by-itself: the module gives the precompile all remaining gas (ec), so the higher recovery price does not break it; no replay of this account exists.
- Ruled out: setter: the router's owner (live EOA) can map selectors to other modules (14a73b48, gated on CALLER == slot 0); this can change the account's logic but is not the account holder's fix.
- Ruled out: direct-path: while delegated, the account's key can call its tokens directly; with real code it cannot send transactions (EIP-3607).
- Ruled out: unused-implementation: this address is an account in use (nonce 6, holds ETH); the router's own row was removed as logic, and the other account delegating to it (0x089483092d44a18767aef4c6ffa657e2515c38a6) is not this card.

### Questions

- Which other selectors has the router's owner mapped after block 25,395,464 (ModuleSet events, topic 0x687d2f76e65b85586560c7cec7def9f16e35a9cb1b5d1038fcc24654ba11d43b, emitted by 0x8830b4616ed800dc57ecf382ad10c644ddb07906, up to block 26,438,999)? Only 0x8f80a59a was read in the first 2,000 blocks after deployment, and 15 common account selectors map to nothing at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 2 (#3670).
