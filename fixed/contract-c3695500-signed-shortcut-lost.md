---
id: contract-c3695500-signed-shortcut-lost
format: 2
title: Proxy token permit has no ERC-1271 selector in its code
status: candidate
severity: INFORMATIONAL
justification: Permit does not ask an owner with code through ERC-1271; approve from that owner returns true.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3695500e651f11e436d4e6c71ff68a2801cadeb'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3695500e651f11e436d4e6c71ff68a2801cadeb#code
  proxy_of: '0x45cdcb706c44a817d159aed433bcdaba7e25c691'
  copies: 1
  upgradeable: 'yes'
  admin: '0x71b988df7a14cd0311ef6253f16ae2ad1bc32260'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Holders approve the spender directly before their account takes real code.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0xc3695500e651f11e436d4e6c71ff68a2801cadeb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000045cdcb706c44a817d159aed433bcdaba7e25c691'
  says: the proxy holds the implementation in its EIP-1967 slot
  for:
  - evidence-2
  - proxy_of
- id: sel-permit
  selector: '0x45cdcb706c44a817d159aed433bcdaba7e25c691'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation carries the permit selector
  for:
  - evidence-1
- id: sel-approve
  selector: '0x45cdcb706c44a817d159aed433bcdaba7e25c691'
  fn: approve(address,uint256)
  says: the implementation carries the approve selector
  for:
  - notes
- id: no1271
  bytecode: '0x45cdcb706c44a817d159aed433bcdaba7e25c691'
  has: 1626ba7e
  absent: true
  says: the isValidSignature selector is absent from the implementation
  for:
  - justification
- id: valid
  call: '0xc3695500e651f11e436d4e6c71ff68a2801cadeb'
  data: '0xd505accf000000000000000000000000c7bc1d9714a2f469be27911cfdb2daf97d3b3a4a000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b838641c177d40b1a0e89b3e81edb507d742c0a026392046d22705ffa4eb632672ee8b81f60924ef4f94c7ed7a3e8a3358af709ed9fc0c3eb6f2a15056671268d'
  is: 0x
  says: a permit signed by a throwaway key for its own address passes
  for:
  - evidence-1
  - what
- id: changed
  call: '0xc3695500e651f11e436d4e6c71ff68a2801cadeb'
  data: '0xd505accf000000000000000000000000c7bc1d9714a2f469be27911cfdb2daf97d3b3a4a000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b838641c177d40b1a0e89b3e81edb507d742c0a026392046d22705ffa4eb632672ee8b81f60924ef4f94c7ed7a3e8a3358af709ed9fc0c3eb6f2a15056671268d'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts with that message
  for:
  - evidence-1
  - what
- id: stub-changed
  call: '0xc3695500e651f11e436d4e6c71ff68a2801cadeb'
  data: '0xd505accf000000000000000000000000c7bc1d9714a2f469be27911cfdb2daf97d3b3a4a000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b838641c177d40b1a0e89b3e81edb507d742c0a026392046d22705ffa4eb632672ee8b81f60924ef4f94c7ed7a3e8a3358af709ed9fc0c3eb6f2a15056671268d'
  override:
    '0xc7bc1d9714a2f469be27911cfdb2daf97d3b3a4a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the changed call still reverts with that message when the owner address holds code that returns the ERC-1271
    magic value
  for:
  - justification
  - what
- id: approve
  call: '0xc3695500e651f11e436d4e6c71ff68a2801cadeb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000
  from: '0xc7bc1d9714a2f469be27911cfdb2daf97d3b3a4a'
  is: true
  says: approve called from that owner address returns true
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xc3695500e651f11e436d4e6c71ff68a2801cadeb'
  fn: paused()(bool)
  args: []
  is: false
  says: paused() reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc3695500, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit does not ask an owner with code through ERC-1271; approve from that
    owner returns true. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate with evidence_level bytecode; every prose sentence maps to a check. valid/changed/stub-changed is the differential test (unchanged calldata but owner given ERC-1271-compliant stub code; still reverts with the same message) that proves no ERC-1271 branch is consulted, matching no1271's static absence of selector 1626ba7e. proxy-slot backs 'Proxy' and proxy_of; sel-permit/valid/changed back evidence-1; approve backs 'approve from that owner returns true' (only a true-return claim, not an allowance claim, so it is not overclaiming); paused backs paused() false. Title's 'token' is grounded in the literal 'ERC20Permit' revert string read by changed/stub-changed plus the permit/approve selectors, not an unbacked name. The gaps (ecrecover precompile not read, deadline/nonce guards only through calls, upgrade path not followed) are correctly left as open Questions rather than asserted, which rule 6 allows for a candidate."
  claims: "2c8bccdaea1bee90e931f5e4fb0bc76fdd0f1116f7cdb328118040f0f5606332"
related: []
---

## What happens

A valid permit signature passes. A changed value reverts with ERC20Permit: invalid signature, also with code at the owner that answers the ERC-1271 magic value. approve from that owner returns true; paused() reads false.

## Evidence

- [The proxy](https://etherscan.io/address/0xc3695500e651f11e436d4e6c71ff68a2801cadeb#code) accepts a valid permit signature and rejects a changed value; the implementation's runtime code carries the permit selector.
- [The proxy](https://etherscan.io/address/0xc3695500e651f11e436d4e6c71ff68a2801cadeb#code) holds the implementation in its EIP-1967 slot.

## Reviewer notes

### Mechanism

sel-permit and sel-approve show both selectors in the implementation; no1271 shows 1626ba7e absent; valid, changed and stub-changed differ only in the value or the override.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch for an owner with code: stub-changed reverts like changed; no1271.

### Questions

- The implementation's source is not verified, so the deadline and nonce guards were read only through the calls above.
- Is the implementation upgradeable? The tool did not follow its upgrade path.
- Whether permit recovers the signer through the ecrecover precompile is not read by a check here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
