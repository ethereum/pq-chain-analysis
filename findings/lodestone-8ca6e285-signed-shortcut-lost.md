---
id: lodestone-8ca6e285-signed-shortcut-lost
format: 2
title: Lodestone holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: A holder with real code loses the signed permit but can still approve by a direct call; nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ca6e285a5161a903247707f8082b425859e394b'
  name: Lodestone
  code: bytecode
  code_url: https://etherscan.io/address/0x8ca6e285a5161a903247707f8082b425859e394b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Approve spenders by a direct approve call, not a permit, from any holder account that takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x8ca6e285a5161a903247707f8082b425859e394b'
  fn: name()(string)
  is: Lodestone
  says: the token's name on chain is Lodestone
  for:
  - name
  - what
- id: permit-sel
  selector: '0x8ca6e285a5161a903247707f8082b425859e394b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x8ca6e285a5161a903247707f8082b425859e394b'
  fn: approve(address,uint256)
  says: the code has an approve function
  for:
  - evidence-2
- id: ecrecover
  bytecode: '0x8ca6e285a5161a903247707f8082b425859e394b'
  has: 60015afa15610374575f5116801561034c5781810361031857610316868686610d08565b005b604493508651927f4b800e46
  says: permit calls ecrecover with all gas and reverts (ERC2612InvalidSigner) unless the recovered address is the
    owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-signer
  call: '0x8ca6e285a5161a903247707f8082b425859e394b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e4600000000000000000000000084c14c541287607bfaa7d2d73dcd66350aad4621000000000000000000000000000000000000000000000000000000000000dead'
  says: a permit whose signature recovers to another address than the named owner reverts with ERC2612InvalidSigner(recovered,
    owner)
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-direct
  call: '0x8ca6e285a5161a903247707f8082b425859e394b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: a holder can set an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x8ca6e285a5161a903247707f8082b425859e394b'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ca6e285, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Lodestone (LODE) token: an OpenZeppelin-style permit accepts only an ECDSA signature
    of the named owner, through the precompile with all gas, with no ERC-1271 path; approve stays open. A migration
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed. Candidate on bytecode evidence.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2bcc903481dc6d1ba3aa35d269b265638036b21dffe2af832e7d9d6eeeb56fc6"
related: []
---

## What happens

Lodestone (LODE) is a token whose permit sets a holder's allowance when the holder signs it with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve call still sets the allowance.

## Evidence

- In the [contract's code](https://etherscan.io/address/0x8ca6e285a5161a903247707f8082b425859e394b#code), permit recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- The [contract's code](https://etherscan.io/address/0x8ca6e285a5161a903247707f8082b425859e394b#code) also has approve, which sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompilation. permit (0xd505accf) checks the deadline, increments the owner's nonce, builds the EIP-712 digest with the cached domain separator, and calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x2f3). A zero result reverts; a result different from the owner argument reverts with ERC2612InvalidSigner (0x4b800e46); a match writes the allowance and emits Approval. This matches OpenZeppelin ERC20Permit. approve (0x095ea7b3) writes the allowance of msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so its permits revert; approve stays open to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the final ERC-1271 selector 0x1626ba7e is absent from the code, and the permit path has no code-size branch before the recovery (bytes at 0x2f3).
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so the higher price breaks nothing by itself.
- Ruled out: other recoveries: the scanner counts one ecrecover call site in this code, the permit one.
- Ruled out: the transfer functions call the Uniswap V3 factory's getPool and read other stored values; they take no signature and are not part of this issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
