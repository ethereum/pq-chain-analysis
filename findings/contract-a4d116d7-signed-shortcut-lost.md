---
id: contract-a4d116d7-signed-shortcut-lost
format: 2
title: ZITR holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4d116d798382b8efe2032cb396262c957861839'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4d116d798382b8efe2032cb396262c957861839#code
  copies: 2
  family: c18b9702f36ab453cad6e448d4dcfa7e
  upgradeable: 'no'
  admin: '0x0000000000000000000000000000000000000001'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve or
  delegate call keeps working.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0xa4d116d798382b8efe2032cb396262c957861839'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0xa4d116d798382b8efe2032cb396262c957861839'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0xa4d116d798382b8efe2032cb396262c957861839'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delegate-fn
  selector: '0xa4d116d798382b8efe2032cb396262c957861839'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: permit-err
  bytecode: '0xa4d116d798382b8efe2032cb396262c957861839'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds OpenZeppelin''s ''ERC20Permit: invalid signature'' revert, raised when the recovered signer
    is not the holder'
  for:
  - evidence-1
  - justification
  - what
- id: bysig-err
  bytecode: '0xa4d116d798382b8efe2032cb396262c957861839'
  has: 4552433230566f7465733a20696e76616c6964206e6f6e6365
  says: 'the code holds OpenZeppelin''s ''ERC20Votes: invalid nonce'' revert of delegateBySig, checked against the
    recovered signer''s nonce'
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-err
  bytecode: '0xa4d116d798382b8efe2032cb396262c957861839'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the code holds OpenZeppelin''s ECDSA library errors: signatures are recovered with ecrecover'
  for:
  - evidence-1
  - what
- id: recover-gas
  bytecode: '0xa4d116d798382b8efe2032cb396262c957861839'
  has: 855afa
  says: 'the code''s only STATICCALL is preceded by GAS: the recovery forwards all gas'
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xa4d116d798382b8efe2032cb396262c957861839'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-oz56
  bytecode: '0xa4d116d798382b8efe2032cb396262c957861839'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa4d116d798382b8efe2032cb396262c957861839'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: supply
  call: '0xa4d116d798382b8efe2032cb396262c957861839'
  fn: totalSupply()(uint256)
  is: 999999999999994999999999000000000000000000
  says: the token has a supply at this address, held by its holders
  for:
  - what
  - whose
- id: symbol
  call: '0xa4d116d798382b8efe2032cb396262c957861839'
  fn: symbol()(string)
  is: ZITR
  says: the token's symbol is ZITR
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4d116d7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZITR (unverified OpenZeppelin 4 ERC20Permit/ERC20Votes, read from bytecode, stays a candidate):
    permit and delegateBySig recover with ECDSA (all gas forwarded), no ERC-1271 selector in any form; approve and
    delegate stay direct. Owner is 0x...01 (cannot act), not a proxy, not paused. Migration notice under PQ-19,
    INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/delegateBySig with OZ4 ECDSA and permit/votes revert strings, direct approve/delegate present; 1626ba7e, 0b135d3f, 20c13b0b absent"
  claims: "4c6a17af4f9b815a28f2ce7a24e76d745b946dc196e97905b0661ed8cd0f8c83"
related: []
---

## What happens

The ZITR token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit or delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xa4d116d798382b8efe2032cb396262c957861839#code) has permit and delegateBySig with ECDSA signature errors, and no ERC-1271 selector to ask a holder's account.
- The same [code](https://etherscan.io/address/0xa4d116d798382b8efe2032cb396262c957861839#code) has the direct approve and delegate functions, which take no signature.

## Reviewer notes

### Mechanism

The code is unverified; its revert strings are those of OpenZeppelin 4 ERC20 with ERC20Permit, ERC20Votes, ERC20Snapshot, ERC20FlashMint, Ownable and the ECDSA library. permit (selector d505accf) recovers the signer through ECDSA and reverts with 'ERC20Permit: invalid signature' unless it is the owner of the allowance; delegateBySig (c3cda520) recovers the signer, checks its nonce ('ERC20Votes: invalid nonce') and delegates that signer's votes. The code has a single STATICCALL, preceded by GAS, so the recovery forwards all gas (no fixed amount). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; an EIP-7702 delegated account still recovers. approve (095ea7b3) and delegate (5c19a95c) act for the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e, nor its OpenZeppelin 5.6 shifted form 0b135d3f, nor the legacy 20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL in the code takes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: an unused copy: totalSupply() at this address is 999,999,999,999,994,999,999,999 tokens (18 decimals), and the zero address holds none of it; one more direct copy of this code by the same deployer exists, and no proxy runs it.
- Ruled out: owner functions: owner() is 0x0000000000000000000000000000000000000001, an address no one holds a key for; they do not bear on the signed paths.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
