---
id: contract-2a389f85-signed-shortcut-lost
format: 2
title: Token holders lose signed approvals once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a389f8562f7ae1a1d465355f487389558fcc73f#code
  copies: 2
  family: 1f37658a23a7d97819e11d202976a64e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit once your account has real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  fn: symbol()(string)
  is: TT
  says: the token's symbol is TT
  for:
  - what
- id: recover
  bytecode: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  has: 6112ad565b160361050d57
  says: permit masks the recovered address, subtracts it from the owner argument and jumps to the revert when they
    differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  bytecode: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  has: '33815260028752'
  says: approve keys the allowance mapping (slot 2) by the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: supply
  call: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the supply is 10,000 TT
  for:
  - what
- id: holderbal
  call: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1352fd8b1c596dbe1482c0b63b7644d4f2c98ebc'
  is: '10000000000000000000000'
  says: one account holds the whole supply
  for:
  - what
- id: holdernonce
  call: '0x2a389f8562f7ae1a1d465355f487389558fcc73f'
  fn: nonces(address)(uint256)
  args:
  - '0x1352fd8b1c596dbe1482c0b63b7644d4f2c98ebc'
  is: '0'
  says: that holder has never used permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a389f85, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: TT token permit is ECDSA-only, direct approve open; the refuter agrees
    with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e07bd6e1f77dc55878cd95fc4550b58d7e0115ca2cc8236a9db0c691677e3382"
related: []
---

## What happens

This test token (TT) lets a holder approve a spender by permit, a signature that must recover to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and direct approve stays open. Permit is live but unused: the sole holder has never used it.

## Evidence

- The [contract code](https://etherscan.io/address/0x2a389f8562f7ae1a1d465355f487389558fcc73f#code) (unverified) recovers the permit signer with ECDSA and requires it to equal the owner named in the call.
- The [same code](https://etherscan.io/address/0x2a389f8562f7ae1a1d465355f487389558fcc73f#code) has a direct approve that sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified ERC-20 with EIP-2612 permit (selector 0xd505accf), read from the disassembly and a decompiler. Permit checks the deadline, builds the EIP-712 digest, and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL). The masked result is subtracted from the owner argument; a non-zero difference reverts with error 0xba0d73bb, otherwise allowance[owner][spender] (mapping slot 2) is set and Approval is emitted. approve (0x095ea7b3) writes allowance[CALLER][spender] in the same mapping with no signature and no external call. Under EIP-8151 a holder whose account has real code recovers nothing, so its permits revert; its direct approve keeps working. At the block the whole supply of 10,000 TT sits with one externally owned account whose permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the runtime code, and the only checks after the recovery are the owner comparison.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a rechecked signature: a permit acts at once and nothing stores a signature for a later check.
- Ruled out: the transfer gate: transfer and transferFrom ask 0xb888f86c3c6208572e60853d6757e3cc97fe541f before moving tokens (revert text 'PIPE: held'); approve and permit do not call it, and no signature is involved there.
- Ruled out: the code hash read at the block (0x4df59b64...cf3df8) equals the dossier's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
