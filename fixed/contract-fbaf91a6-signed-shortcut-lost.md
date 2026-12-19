---
id: contract-fbaf91a6-signed-shortcut-lost
format: 2
title: Ephemeral token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  code: bytecode
  code_url: https://etherscan.io/address/0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f1ffcc1233ad966af04d0e0394d911ecf17e92a'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  fn: name()(string)
  is: Ephemeral
  says: the token's name is Ephemeral
  for:
  - what
- id: supply
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply of one billion tokens held by its holders
  for:
  - whose
- id: permit-ok
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ce7495b9f6939d5be137de2945615a5d77cfe326520fa19dba81cf61720d6b18603569f14c095ff8723cf0d334bf7444f4c10fbcac0a70426eae1423adbdafc14'
  is: 0x
  says: a permit signed with ECDSA by the holder's own key is accepted at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ce7495b9f6939d5be137de2945615a5d77cfe326520fa19dba81cf61720d6b18603569f14c095ff8723cf0d334bf7444f4c10fbcac0a70426eae1423adbdafc14'
  reverts_with: '0x4b800e46'
  says: a permit whose recovered signer is not the holder reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: permit-1271
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ce7495b9f6939d5be137de2945615a5d77cfe326520fa19dba81cf61720d6b18603569f14c095ff8723cf0d334bf7444f4c10fbcac0a70426eae1423adbdafc14'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'permit still reverts when the holder has code that answers ERC-1271 with the magic value: the holder''s
    code is never asked'
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: gas-all
  bytecode: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  has: 5afa
  says: the recovery's STATICCALL takes all remaining gas (GAS right before it)
  for:
  - notes
- id: approve-ok
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder can call approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  fn: owner()(address)
  is: '0x8f1ffcc1233ad966af04d0e0394d911ecf17e92a'
  says: the token's owner at the block
  for:
  - whose
- id: owner-bal
  call: '0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f1ffcc1233ad966af04d0e0394d911ecf17e92a'
  is: '899999999999999999999999999'
  says: the owner holds about 900 million of the 1 billion tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbaf91a6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the owner EOA holds 90% of the supply (899,999,999.99 of 1e9 tokens), so the card should
    say mixed (operator and users), not users'' funds (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ephemeral token: permit accepts only an ECDSA signature from the holder''s own key
    (a holder whose code answers ERC-1271 is still refused, shown by a state-override call); approve works by direct
    call. PQ-19 migration notice, INFORMATIONAL (was LOW), bytecode evidence, so a candidate. Correction after the
    refuter''s objection: whose changed from users to mixed, backed by new checks owner and owner-bal (the owner,
    a plain account, holds about 900 million of the 1 billion tokens).'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside direct approve, a PQ-19 INFORMATIONAL notice from bytecode"
  claims: "a9256a7b4528fe892241bf191805fea94abe26127ee9596cae62a808ad34ab7c"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the state-override call shows permit never asks a holder's code; approve works directly; the owner's 899,999,999.99 of 1e9 tokens backs whose mixed"
  claims: "a9256a7b4528fe892241bf191805fea94abe26127ee9596cae62a808ad34ab7c"
related: []
---

## What happens

The Ephemeral token lets a holder grant an allowance with an ECDSA permit signature or with a direct approve call. Permit compares the recovered signer with the holder and never asks a holder with code, so a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606#code) accepts a permit signed by the holder's key and rejects one whose signer is not the holder, even when the holder's code would approve it.
- The same [code](https://etherscan.io/address/0xfbaf91a662971aa71e6edd6d5aa41c4a0ac4d606#code) lets any holder call approve directly.

## Reviewer notes

### Mechanism

The source is not verified. permit (0xd505accf) builds the EIP-712 digest with the standard Permit typehash and the domain separator 0xff18…90f6, recovers the signer through the ecrecover precompile (one STATICCALL, given all remaining gas) and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address is not the owner argument. Simulated at the block: a permit signed by a throwaway key for its own address passes; the same signature for another owner reverts with ERC2612InvalidSigner; it still reverts when that owner is given code that answers every isValidSignature call with the ERC-1271 magic value, so no contract signature path exists. approve (0x095ea7b3) from any address returns true. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit fails for it; it keeps approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and permit reverts for an owner whose code returns the magic value (simulated with a code override).
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL in the code is preceded by GAS, so it forwards all remaining gas.
- Ruled out: not in use: the dossier lists 18 transactions calling the address in the 90 days to the block, and the supply is 1,000,000,000 tokens.
- Ruled out: a signature checked later by another party: permit uses the signature in the same call that grants the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
