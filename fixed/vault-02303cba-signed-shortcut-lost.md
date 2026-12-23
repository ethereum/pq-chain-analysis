---
id: vault-02303cba-signed-shortcut-lost
format: 2
title: Permit is lost for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit uses ecrecover only, so it stops for an owner with real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02303cbac47bc9b7a1ff25d456c3a7f079a09ebc'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x17479f559d26c064fd95f3ba13e77a3be4d1f576#code
  proxy_of: '0x17479f559d26c064fd95f3ba13e77a3be4d1f576'
  copies: 19
  family: 52411817a6b460c56bef4c9bfc7b7c23
  upgradeable: 'yes'
  admin: '0xae27743fa2862976cf9aa0754fb191f7e8a246d4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: permit
  source: '0x17479f559d26c064fd95f3ba13e77a3be4d1f576'
  file: contracts/protocol/tokenization/Vault.sol
  line: 396
  has: require(_owner == ecrecover(_digest, _v, _r, _s), Errors.INVALID_SIGNATURE);
  says: permit requires the owner to equal the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x02303cbac47bc9b7a1ff25d456c3a7f079a09ebc'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: ctrl
  call: '0x02303cbac47bc9b7a1ff25d456c3a7f079a09ebc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - 1
  - 2000000000
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023237000000000000000000000000000000000000000000000000000000000000'
  says: permit with a bad signature reverts with 27 for an owner without code
  for:
  - notes
- id: stub
  call: '0x02303cbac47bc9b7a1ff25d456c3a7f079a09ebc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - 1
  - 2000000000
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023237000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit reverts with 27 for an owner whose code answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x02303cbac47bc9b7a1ff25d456c3a7f079a09ebc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x6666666666666666666666666666666666666666'
  - 1
  from: '0x5555555555555555555555555555555555555555'
  is: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve succeeds from an owner whose code answers the ERC-1271 magic value
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x02303cba, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit accepts only an ecrecover result equal to the owner, approve works;
    dormant (total supply 0); a reviewer rejected the first title (a name no check returned) and the author removed
    it.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires _owner == ecrecover(...) (Vault.sol:396); a stub-code owner reverts 27 like a bare one, approve works, totalSupply is 0 (dormant)."
  claims: "c3f722ac02514b97745366140ba50451ebee890a915532db39a833a321e4bed0"
related: []
---

## What happens

The token lets a holder set an allowance by signature through permit, which accepts only an ecrecover result equal to the owner, or by calling approve. A holder whose account takes real code loses permit and keeps approve. Nobody holds the token yet.

## Evidence

- [permit](https://etherscan.io/address/0x17479f559d26c064fd95f3ba13e77a3be4d1f576#code) requires the owner to equal the ecrecover result, with no ERC-1271 branch.

## Reviewer notes

### Mechanism

permit (check permit) compares the owner with the ecrecover result; check stub shows an owner whose code answers the magic value still reverts with the same reason as a bare owner (check ctrl); check approve shows the direct call works. Check supply: total supply is 0, so the path is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path: check stub reverts for an owner whose code answers the magic value, as check ctrl does for a bare owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
