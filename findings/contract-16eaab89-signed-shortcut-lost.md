---
id: contract-16eaab89-signed-shortcut-lost
format: 2
title: Pair token holders lose signed approvals if their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16eaab89451341170880681f09f752f66978223b'
  code: bytecode
  code_url: https://etherscan.io/address/0x16eaab89451341170880681f09f752f66978223b#code
  copies: 11
  family: 8a17003ad98294a6c62404de2088b4e5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for any holder account that is about to take real code.
evidence_level: bytecode
checks:
- id: permit-fn
  selector: '0x16eaab89451341170880681f09f752f66978223b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x16eaab89451341170880681f09f752f66978223b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: approve-caller
  bytecode: '0x16eaab89451341170880681f09f752f66978223b'
  has: 5b6000610d72338484611f2656
  says: approve passes CALLER as the owner to the internal approve, so the holder approves by a direct call
  for:
  - action
  - justification
  - what
- id: match
  bytecode: '0x16eaab89451341170880681f09f752f66978223b'
  has: 6001600160a01b038116158015906118fc5750886001600160a01b0316816001600160a01b031614
  says: after the recovery, permit requires the recovered address to be nonzero and equal to the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x16eaab89451341170880681f09f752f66978223b'
  has: 556e697377617056323a20494e56414c49445f5349474e4154555245
  says: the code holds the INVALID_SIGNATURE revert text that permit gives on a mismatch
  for:
  - evidence-1
- id: uniswap-v2
  bytecode: '0x16eaab89451341170880681f09f752f66978223b'
  has: 556e697377617056323a20494e53554646494349454e545f4c49515549444954595f4d494e544544
  says: the code holds the Uniswap V2 pair revert text INSUFFICIENT_LIQUIDITY_MINTED
  for:
  - what
- id: swap-fn
  selector: '0x16eaab89451341170880681f09f752f66978223b'
  fn: swap(uint256,uint256,address,bytes)
  says: the code has the Uniswap V2 pair's swap function
  for:
  - what
- id: no-1271
  bytecode: '0x16eaab89451341170880681f09f752f66978223b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x16eaab89451341170880681f09f752f66978223b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: token0
  call: '0x16eaab89451341170880681f09f752f66978223b'
  fn: token0()(address)
  is: '0x35f67c1d929e106fdff8d1a55226afe15c34dbe2'
  says: the pair was initialized with a first token, so it is set up as a pair
  for:
  - what
- id: token1
  call: '0x16eaab89451341170880681f09f752f66978223b'
  fn: token1()(address)
  is: '0x163c83b25f8d7255c5f31e3a59d44c0d4db47173'
  says: the pair was initialized with a second token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16eaab89, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: facts (note, not blocking): the card shows 0 transactions in 90 days as the dossier''s use read
    does, while the old row said 2 with the last on 2026-10-12; only a log or trace read can settle it'
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style pair code, read from its bytes: the LP token''s permit requires the
    recovered owner, beside approve for the caller; the pair is initialized. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LP permit requires the recovered owner (match, invalid-sig); approve uses the caller (approve-caller); no ERC-1271 (no-1271); pair initialized (token0, token1)"
  claims: "a0dbaa52e7c68273784a4b3dfb0656ab770d4a2564ea7c642122815652262370"
related: []
---

## What happens

This exchange pair runs Uniswap V2 code. A holder of its liquidity token can approve a spender by a signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit here; approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x16eaab89451341170880681f09f752f66978223b#code) reverts with INVALID_SIGNATURE unless the recovered signer is the holder; the code holds no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. permit (selector d505accf, entry at 0x06d6) checks the deadline against the block time (0x1761), builds the EIP-712 digest from the standard permit type hash and the stored domain separator (slot 3), increments the holder's nonce (mapping at slot 4), and recovers the signer with one STATICCALL at 0x18b5. At 0x18d4 to 0x18fb it requires the recovered address to be nonzero and equal to the owner argument, else it reverts with 'UniswapV2: INVALID_SIGNATURE'; it then calls the internal approve at 0x1f26, which writes the allowance (mapping at slot 2) and emits Approval. approve (selector 095ea7b3, body at 0x0d65) calls the same internal approve with CALLER as the owner, so a holder with real code still approves directly. token0 and token1 are read from slots 6 and 7 and set once by initialize, which only the stored factory (slot 5) may call (0x0e54).

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither 1626ba7e nor 20c13b0b appears in the code.
- Ruled out: a second recovery: the only STATICCALL not preceded by an EXTCODESIZE check is the one in permit (0x18b5); every other STATICCALL and CALL targets a contract.
- Ruled out: a fixed gas amount for the recovery: the call forwards GAS (0x18b4-0x18b5), so no PQ-14 issue.
- Ruled out: verified source: Sourcify returns no match for this address (asked 2026-12-14); the card rests on bytecode and stays a candidate.
- Ruled out: copies: ten other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
