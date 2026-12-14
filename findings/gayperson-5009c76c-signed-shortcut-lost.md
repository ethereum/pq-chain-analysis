---
id: gayperson-5009c76c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks the signature with ECDSA only; the holder's direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5009c76c8cfcf63ef9e012271cab49102ab2022e'
  name: GayPerson
  code: verified
  code_url: https://etherscan.io/address/0x5009c76c8cfcf63ef9e012271cab49102ab2022e#code
  copies: 3
  family: 1c334e304ca7c43846cf069c3be69655
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; do not rely on permit
  signatures afterwards.
evidence_level: source
checks:
- id: rec
  source: '0x5009c76c8cfcf63ef9e012271cab49102ab2022e'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
- id: supply
  call: '0x5009c76c8cfcf63ef9e012271cab49102ab2022e'
  fn: totalSupply()(uint256)
  is: '150000000000000000000000000'
  says: total supply is above zero
  for:
  - what
- id: good
  call: '0x5009c76c8cfcf63ef9e012271cab49102ab2022e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x85dc86e976594419ec8fe2b7a6bd9d30701e54f3993ba0230e9abf9ad51780f5'
  - '0x6395cdec3fb987c703d80e0edfd42c498400c509696c1346b60a3b776f0baa9a'
  says: permit accepts a valid signature of the owner
  is: null
  for:
  - what
- id: bad
  call: '0x5009c76c8cfcf63ef9e012271cab49102ab2022e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x528250146f44ee6fcd4ec65624ac915dba84b25f2b22b451e5288df28beee36e'
  - '0x495f8a25a1544594e100fcd297a47b0ca61a0863d72a1b8809e7b34c3230108b'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature by another key is refused
  for:
  - action
  - justification
  - what
- id: badstub
  call: '0x5009c76c8cfcf63ef9e012271cab49102ab2022e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x528250146f44ee6fcd4ec65624ac915dba84b25f2b22b451e5288df28beee36e'
  - '0x495f8a25a1544594e100fcd297a47b0ca61a0863d72a1b8809e7b34c3230108b'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same wrong signature is refused when the owner has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x5009c76c8cfcf63ef9e012271cab49102ab2022e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5009c76c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec (ERC20Permit.sol:64-65) shows ECDSA-only recovery; good/bad/badstub/approve reads back every sentence; supply nonzero and a valid signature accepted, so the path is live."
  claims: "c5516d56085a561c225063c29e15777e58e6b41570a39694dd0d1198b1b5903d"
related: []
---

## What happens

The token has a permit function and a nonzero total supply; it accepts a valid owner signature. Owners with real code are not asked through ERC-1271: a wrong signature fails with or without such code. The holder's direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x5009c76c8cfcf63ef9e012271cab49102ab2022e#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

rec shows permit recovering with ECDSA and comparing to the owner. good shows a valid signature accepted. bad and badstub are the same call, a wrong signature for an owner, with and without code at the owner that answers the ERC-1271 magic value; both fail alike. approve shows the direct call from the owner works.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch: bad and badstub fail alike with the stub present.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
