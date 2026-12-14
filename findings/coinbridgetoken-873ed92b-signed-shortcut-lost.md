---
id: coinbridgetoken-873ed92b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x873ed92bbd835b9f68680d4ca45c7fd63b65d37d'
  name: CoinBridgeToken
  code: verified
  code_url: https://etherscan.io/address/0x00acdaf6e8146d727283ce218c0fed14df6747de#code
  proxy_of: '0x00acdaf6e8146d727283ce218c0fed14df6747de'
  copies: 1
  upgradeable: 'yes'
  admin: '0x190686de2615dc4120f2f21580048cfe2cd97381'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: permit-src
  source: '0x00acdaf6e8146d727283ce218c0fed14df6747de'
  file: /Users/chichke/Documents/Work/Freelance/RealT/bridge-v2/contracts/token/BridgeToken.sol
  line: 210
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the recovered signer to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x00acdaf6e8146d727283ce218c0fed14df6747de'
  file: /Users/chichke/Documents/Work/Freelance/RealT/bridge-v2/contracts/token/utils/ECRecover.sol
  line: 70
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: name-src
  source: '0x00acdaf6e8146d727283ce218c0fed14df6747de'
  file: /Users/chichke/Documents/Work/Freelance/RealT/bridge-v2/contracts/token/CoinBridgeToken.sol
  line: 51
  has: contract CoinBridgeToken is Initializable, BridgeToken {
  says: the implementation's contract is CoinBridgeToken
  for:
  - name
- id: supply
  call: '0x873ed92bbd835b9f68680d4ca45c7fd63b65d37d'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: valid
  call: '0x873ed92bbd835b9f68680d4ca45c7fd63b65d37d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x6Fc918f426A5C76401484a7617A6034633ff9d63'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 2000000000000
  - 28
  - '0x60f6bf351b9058aa836afcd89c544d388f0eabb10262763bd1ee0efb330e6ea2'
  - '0x26431d70f68771211498c3e87f3e0e5b01fc2c4d7285c5bad1e4dfac2d50424c'
  is: []
  says: a valid signature by the owner's key is accepted
  for:
  - notes
- id: nostub
  call: '0x873ed92bbd835b9f68680d4ca45c7fd63b65d37d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x10d5df867b9236BA7D1B2aE695e5C8F9F53c8c7e'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 2000000000000
  - 28
  - '0x60f6bf351b9058aa836afcd89c544d388f0eabb10262763bd1ee0efb330e6ea2'
  - '0x26431d70f68771211498c3e87f3e0e5b01fc2c4d7285c5bad1e4dfac2d50424c'
  reverts_with: SI01
  says: the same signature for another owner without code is refused
  for:
  - notes
- id: stub
  call: '0x873ed92bbd835b9f68680d4ca45c7fd63b65d37d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x10d5df867b9236BA7D1B2aE695e5C8F9F53c8c7e'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 2000000000000
  - 28
  - '0x60f6bf351b9058aa836afcd89c544d388f0eabb10262763bd1ee0efb330e6ea2'
  - '0x26431d70f68771211498c3e87f3e0e5b01fc2c4d7285c5bad1e4dfac2d50424c'
  override:
    '0x10d5df867b9236ba7d1b2ae695e5c8f9f53c8c7e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: SI01
  says: the same call is refused the same way when that owner has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x873ed92bbd835b9f68680d4ca45c7fd63b65d37d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x6Fc918f426A5C76401484a7617A6034633ff9d63'
  is: true
  says: a direct approve from the holder succeeds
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
- who: r-0x873ed92b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires EIP712.recover(...) == owner (BridgeToken.sol:210, ecrecover at ECRecover.sol:70); stub check shows same SI01 refusal with ERC-1271 code; direct approve works; supply 0."
  claims: "cfdf39638b6aba76b2eff8dd2d0a29b185eb500143240f44c4925ec6deeabc5a"
related: []
---

## What happens

The permit function recovers its signer with ECDSA only and compares it to the owner; it never asks the owner's account. A holder whose account takes real code can no longer sign a permit; a direct approve from the holder still works. Total supply is 0 at the block, so no holder relies on it yet.

## Evidence

- [permit](https://etherscan.io/address/0x00acdaf6e8146d727283ce218c0fed14df6747de#code) requires the ECDSA-recovered signer to equal the owner.

## Reviewer notes

### Mechanism

permit-src shows permit compares the recovered signer to the owner; recover-src shows the recovery is ecrecover; valid shows a valid signature passes; stub shows an owner whose account answers the ERC-1271 magic value is still refused; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: stub shows the call is refused the same with and without one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
