---
id: contract-300ad0e1-rotate-signer-before-migrating
format: 2
title: Signed call compares its signer with a stored validator account
status: candidate
severity: INFORMATIONAL
justification: 'Notice: the signed call checks a stored validator account, which reads zero now; the owner account
  can set it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  code: bytecode
  code_url: https://etherscan.io/address/0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03#code
  copies: 8
  family: d1fd8c2c93f59df8a4d4d9c01344d24a
  upgradeable: 'no'
  admin: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before an account set as validator moves to real code, have the owner account set another one.
evidence_level: bytecode
checks:
- id: entry
  says: selector 0xe46831b4 is dispatched to a handler in the code
  bytecode: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  has: 63e46831b41461086b57
  for:
  - what
- id: validator-zero
  says: the validator getter returns the zero address at the block
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  for:
  - justification
  - what
- id: notset
  says: the signed call with a signature over the traced digest reverts Validator Not Set while the validator reads
    zero
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  data: '0xe46831b400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041485e4ec40d26e65baa933737022e50c6f93adf3ca32da909f97c780367f919563f5d4ca54d46168c5f615cec8605758dbc79e000c88ce97b66091f894ca545881c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Validator Not Set
  for:
  - what
- id: validator-ovr
  says: with the slot 0x0f override the validator getter returns the test key's account
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  fn: validator()(address)
  override:
    '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000d88cb42160a3b82832d52535ee59d4d77eb0924b'
  is: '0xD88Cb42160A3B82832d52535ee59d4D77Eb0924B'
  for:
  - evidence-1
- id: own
  says: under that override the call with a signature by the test key over the traced digest passes the signature
    check and reverts at a later guard
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  data: '0xe46831b400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041485e4ec40d26e65baa933737022e50c6f93adf3ca32da909f97c780367f919563f5d4ca54d46168c5f615cec8605758dbc79e000c88ce97b66091f894ca545881c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000d88cb42160a3b82832d52535ee59d4d77eb0924b'
  reverts_with: No deposit in vault
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  says: under the same override the same call with a signature by another key over the same digest reverts Validator
    Check Failed
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  data: '0xe46831b400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411b2e5357d3822df72bc10bfc17d3375f5cc40669092208849928e01c4b1677796b0debc6b8fc20993221f0175b27e47112a2b258cd1286f772fcb05b55f66b841c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x000000000000000000000000d88cb42160a3b82832d52535ee59d4d77eb0924b'
  reverts_with: Validator Check Failed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-read
  says: the owner getter returns the account 0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  fn: owner()(address)
  is: '0x4A4c7C5549359b9fFf0137bb3EC4D48c4Aa79Cc7'
  for:
  - evidence-2
  - what
- id: owner-code
  says: the owner account has no code
  code: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: empty
  for:
  - what
- id: owner-nonce
  says: the owner account has sent transactions
  nonce: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  min: 1
  for:
  - what
- id: setter-sel
  says: setValidator(address) has its selector in the runtime code
  selector: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  fn: setValidator(address)
  for:
  - action
- id: set-owner
  says: a call to setValidator from the owner account does not revert
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  reverts: false
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-stranger
  says: the same call from another account reverts Not owner
  call: '0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03'
  data: '0x1327d3d8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: Not owner
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x300ad0e1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Notice: the signed call checks a stored validator account, which reads zero
    now; the owner account can set it. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: zero validator read, override pair (test key passes the signature check and reverts No deposit in vault; other key reverts Validator Check Failed), notset reverts Validator Not Set, owner read/no code/nonce 9435, setValidator selector present, owner call does not revert and a stranger's reverts Not owner. Open questions (later guard, other paths) are stated on a candidate."
  claims: "dbb5d093aba35c924e90ae8599736ba41684e37d9954025d84c965aa124e051f"
related: []
---

## What happens

A call with selector 0xe46831b4 reverts unless its signature recovers the account in the validator getter; that getter reads the zero address. The owner account, which has no code and has sent transactions, can call setValidator; another account's call reverts.

## Evidence

- The [contract's code](https://etherscan.io/address/0x300ad0e156b7c6d72eac4dbfb3177aa5137e2a03#code) is unverified; a test call with the validator slot set passes the signature check for its own key and fails for another key.
- The [owner account](https://etherscan.io/address/0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7) can call setValidator; a call from another account reverts.

## Reviewer notes

### Mechanism

entry (selector 0xe46831b4) -> own and other differ only in the signing key under the same slot 0x0f override (validator-ovr): own reverts at a later guard, other reverts Validator Check Failed. notset shows the zero validator reverts. Setter guard: set-owner, set-stranger.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: The later guard that own reaches (No deposit in vault) is not read further.
- Ruled out: No ERC-1271 branch is claimed: not read.

### Questions

- The later guard the signed call reaches after the signature check (it reverts No deposit in vault in the test) is not read, so whether the path can complete at the block is open.
- Whether another function reaches the same signature check, or a direct call does the same act, is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
