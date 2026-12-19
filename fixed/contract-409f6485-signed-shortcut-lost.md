---
id: contract-409f6485-signed-shortcut-lost
format: 2
title: Few Wrapped PlusWrapped Ether permit stops for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost for such a holder; approve still works by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2'
  code: bytecode
  code_url: https://etherscan.io/address/0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2#code
  copies: 3
  family: ddee82e9c053fb73cc78b5c248655588
  upgradeable: 'no'
  admin: '0x9aff0b0d211e4415bf134ca6ebbe630e42e7c4c5'
value:
  usd: 42
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: name
  call: '0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2'
  fn: symbol()(string)
  args: []
  is: fwPWETH
  says: the token symbol is fwPWETH
  for:
  - what
- id: permit
  selector: '0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - justification
  - what
- id: invsig
  bytecode: '0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2'
  has: 4665773a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert text ''Few: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: no1271b
  selector: '0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-409f6485-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from a decompiler. Function d505accf (permit) rejects an expired deadline,
    recovers a signer with the ecrecover precompile and requires it to equal the owner argument, else reverts ''Few:
    INVALID_SIGNATURE''. The code has neither ERC-1271 selector. approve (095ea7b3) is a direct function. INFORMATIONAL
    PQ-19 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Token symbol/name read on chain; permit selector, INVALID_SIGNATURE text, approve selector present and no ERC-1271 selector, so PQ-19 migration notice (INFORMATIONAL) fits the rules; no fixed-gas call before the recovery (GAS forwarded)."
  claims: "b2b82b92917ab720efac973a132dee4203e354222fdb6b764bd4a8c96e3d2f49"
related: []
---

## What happens

This token (fwPWETH) lets a holder set an allowance with an ECDSA permit signature, or by calling approve directly. A holder whose account takes real code loses the permit path; approve still works. An EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0x409f6485305a3b974fdb4c39dc0c18a8cd9e61e2#code) holds the permit function and its signature error text.

## Reviewer notes

### Mechanism

Unverified code, read from a decompiler. Function d505accf (permit) rejects an expired deadline, recovers a signer with the ecrecover precompile and requires it to equal the owner argument, else reverts 'Few: INVALID_SIGNATURE'. The code has neither ERC-1271 selector. approve (095ea7b3) is a direct function.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: Fixed gas: the call before the recovery is made with the GAS opcode, forwarding all gas; not PQ-14 (read in disassembly, not backed by a check).
- Ruled out: Copies: 2 more addresses run the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
