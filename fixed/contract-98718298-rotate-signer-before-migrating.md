---
id: contract-98718298-rotate-signer-before-migrating
format: 2
title: Signature check accepts a stored owner or operator account
status: candidate
severity: INFORMATIONAL
justification: A signed call passes for a signature by the stored owner or operator account; the owner account has
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  code: bytecode
  code_url: https://etherscan.io/address/0x98718298927c061f102544a5bfd04cbd2bda8cf2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b47d63fd901fc03d0c1213431ac6ea0bd3f9137'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: sel-sig
  selector: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches selector 0x1626ba7e
  for:
  - what
- id: recover
  bytecode: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  has: 855afa15801561053857
  says: a static call result that is zero reverts; otherwise the returned word is read as the recovered address
  for:
  - what
- id: compare
  bytecode: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  has: 5f5473ffffffffffffffffffffffffffffffffffffffff828116911614806105f757
  says: the recovered address is compared with the account in slot 0 and, when different, looked up in the slot-2
    mapping
  for:
  - justification
  - what
- id: owner-slot
  storage: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  slot: '0x0'
  says: slot 0 holds the owner account
  is: '0x0000000000000000000000009b47d63fd901fc03d0c1213431ac6ea0bd3f9137'
  for:
  - notes
- id: owner-read
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  fn: owner()(address)
  says: the owner getter returns that account
  is: '0x9B47D63fd901FC03d0C1213431Ac6Ea0Bd3F9137'
  for:
  - notes
- id: owner-code
  code: '0x9b47d63fd901fc03d0c1213431ac6ea0bd3f9137'
  says: the owner account has code
  is: contract
  for:
  - notes
- id: owner-nonce
  nonce: '0x9b47d63fd901fc03d0c1213431ac6ea0bd3f9137'
  min: 1
  says: the owner account's transaction count reads 1 or more
  for:
  - notes
- id: def-read
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  fn: defaultOperators()(address)
  says: defaultOperators returns that account
  is: '0x607e1A0988602Dd1136E4DB3ced152d20D8E6fad'
  for:
  - what
- id: op-flag
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  fn: operators(address)(bool)
  args:
  - '0x607e1A0988602Dd1136E4DB3ced152d20D8E6fad'
  says: that account is marked in the operators mapping
  is: 'true'
  for:
  - what
- id: op-code
  code: '0x607e1a0988602dd1136e4db3ced152d20d8e6fad'
  says: that account has no code
  is: empty
  for:
  - what
- id: op-nonce
  nonce: '0x607e1a0988602dd1136e4db3ced152d20d8e6fad'
  min: 1
  says: that account has sent transactions
  for:
  - what
- id: base
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cac1a26924ccc8fa7106d2ba06c706808ba21f1a6266797b519272ba955b82ca33260b45aa2ecd7f9a6f5ce86dd7a339fa0e39fa96001b30450333ecb4497e491c00000000000000000000000000000000000000000000000000000000000000'
  says: a throwaway key's signature over a fixed digest gets 0xffffffff with no override
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: own-op
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cac1a26924ccc8fa7106d2ba06c706808ba21f1a6266797b519272ba955b82ca33260b45aa2ecd7f9a6f5ce86dd7a339fa0e39fa96001b30450333ecb4497e491c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x98718298927c061f102544a5bfd04cbd2bda8cf2':
      stateDiff:
        '0x759bb82764212687b48121c6e61e7dabf3dbb9152291e270d8255c66e2c4936b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: marking the throwaway key in the slot-2 mapping makes the same call return 0x1626ba7e
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-1
  - what
- id: other-op
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415a1ba9603a7df31b4432f1df1dd3e51614643be6a7f82b75994c2042cec99f53091d5ec92f7eda9db35425c96dc132a19d7193826919a895831592bc1074e7d21b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x98718298927c061f102544a5bfd04cbd2bda8cf2':
      stateDiff:
        '0x759bb82764212687b48121c6e61e7dabf3dbb9152291e270d8255c66e2c4936b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: under the same override, another key's signature over the same digest gets 0xffffffff
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  for:
  - evidence-1
  - what
- id: own-owner
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cac1a26924ccc8fa7106d2ba06c706808ba21f1a6266797b519272ba955b82ca33260b45aa2ecd7f9a6f5ce86dd7a339fa0e39fa96001b30450333ecb4497e491c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x98718298927c061f102544a5bfd04cbd2bda8cf2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000dd972e65f8664de12247ede4d99b08feb56a6183'
  says: putting the throwaway key in slot 0 makes the same call return 0x1626ba7e
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: other-owner
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415a1ba9603a7df31b4432f1df1dd3e51614643be6a7f82b75994c2042cec99f53091d5ec92f7eda9db35425c96dc132a19d7193826919a895831592bc1074e7d21b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x98718298927c061f102544a5bfd04cbd2bda8cf2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000dd972e65f8664de12247ede4d99b08feb56a6183'
  says: under that override, another key's signature gets 0xffffffff
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: set-sel
  selector: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  fn: setOperator(address,bool)
  says: the code dispatches the setOperator selector
  for:
  - justification
- id: set-owner
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  data: '0x558a7297000000000000000000000000dd972e65f8664de12247ede4d99b08feb56a61830000000000000000000000000000000000000000000000000000000000000001'
  says: setOperator called from the owner account returns
  is: 0x
  from: '0x9B47D63fd901FC03d0C1213431Ac6Ea0Bd3F9137'
  for:
  - justification
- id: set-stranger
  call: '0x98718298927c061f102544a5bfd04cbd2bda8cf2'
  data: '0x558a7297000000000000000000000000dd972e65f8664de12247ede4d99b08feb56a61830000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x30cd7471'
  says: setOperator called from another account reverts
  from: '0xDd972E65F8664dE12247EdE4d99B08FeB56A6183'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x98718298, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signed call passes for a signature by the stored owner or operator account;
    the owner account has real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Paired overrides (own-op/other-op, own-owner/other-owner vs base) show slot-0 owner and slot-2 operator keys pass, others get 0xffffffff; def-read, op-flag, op-code, op-nonce back the rest."
  claims: "b6776b3f08bbf9007f92e4fdcec45075f3356a7bdd99e84653edb6b508660eb9"
related: []
---

## What happens

A call with selector 0x1626ba7e returns 0x1626ba7e for a signature whose recovered address is the stored owner or is marked in a stored operator mapping, and 0xffffffff for another key's. The account defaultOperators returns is marked, has no code and has sent transactions.

## Evidence

- The [code](https://etherscan.io/address/0x98718298927c061f102544a5bfd04cbd2bda8cf2#code) is unverified; with a throwaway key placed in the operator mapping by a state override, its signature returns 0x1626ba7e and another key's 0xffffffff.

## Reviewer notes

### Mechanism

sel-sig -> recover -> compare (slot 0, then the slot-2 mapping). The differentials change one variable, the signature or the stored entry: base, own-op, other-op, own-owner, other-owner. Owner state: owner-slot, owner-read, owner-code, owner-nonce. Setter guard: set-sel, set-owner, set-stranger.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for a signer with code is not claimed: not read.

### Questions

- How the owner account (it has code) reaches setOperator is not read.
- Whether other functions (selector 0x7c4914aa among them) reach the same check is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
