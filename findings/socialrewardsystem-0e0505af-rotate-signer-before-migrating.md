---
id: socialrewardsystem-0e0505af-rotate-signer-before-migrating
format: 2
title: Claim signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop verifying if the owner's account takes real code; the owner can hand ownership over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e0505afb4ba6faa846868ebaf098c82fd49e382'
  name: SocialRewardSystem
  code: verified
  code_url: https://etherscan.io/address/0x90e8c750d104415dc9b876e98e0b845cef25b292#code
  proxy_of: '0x90e8c750d104415dc9b876e98e0b845cef25b292'
  copies: 3
  family: e42d2bb94d5536ab54cdf11dee9e65e2
  upgradeable: 'yes'
  admin: '0xb605cabc579046b94abcb852015a2c8dcabba5f7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x90e8c750d104415dc9b876e98e0b845cef25b292'
  file: contracts/rewardSytem.sol
  line: 82
  has: contract SocialRewardSystem is
  says: the contract is named SocialRewardSystem
  for:
  - name
- id: ecdsa
  source: '0x90e8c750d104415dc9b876e98e0b845cef25b292'
  file: contracts/rewardSytem.sol
  lines:
  - 228
  - 229
  has: require(signer == owner(), "Invalid signature");
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x90e8c750d104415dc9b876e98e0b845cef25b292'
  file: contracts/rewardSytem.sol
  lines:
  - 207
  - 211
  has: require(!request.processed
  says: verifyClaim requires an unprocessed, unexpired request with the latest nonce
  for:
  - notes
- id: setter
  source: '0x90e8c750d104415dc9b876e98e0b845cef25b292'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 102
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: only the owner can hand ownership to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0e0505afb4ba6faa846868ebaf098c82fd49e382'
  fn: owner()(address)
  is: '0xb605cabc579046b94abcb852015a2c8dcabba5f7'
  says: the current owner address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xb605cabc579046b94abcb852015a2c8dcabba5f7'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xb605cabc579046b94abcb852015a2c8dcabba5f7'
  min: 1
  says: the owner's account has sent transactions
  for:
  - what
- id: nextreq
  call: '0x0e0505afb4ba6faa846868ebaf098c82fd49e382'
  fn: nextClaimRequestId()(uint256)
  is: 0
  says: the claim counter reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0e0505af, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims stop verifying if the owner''s account takes real code; the owner
    can hand ownership over first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyClaim (rewardSytem.sol:228-229) requires ecrecover signer == owner(); owner EOA with no code, transferOwnership onlyOwner, counter 0: all read by checks."
  claims: "65fbc4644bac4b33b00beda5546e9ad333272a1a24bb6c4cf03bef9b9f4fb63f"
related: []
---

## What happens

verifyClaim recovers a signature with ecrecover and requires the result to equal owner(). The owner's account holds no code and has sent transactions; transferOwnership lets the owner replace it. The claim counter reads 0.

## Evidence

- [verifyClaim](https://etherscan.io/address/0x90e8c750d104415dc9b876e98e0b845cef25b292#code) compares the recovered address with owner().
- [transferOwnership](https://etherscan.io/address/0x90e8c750d104415dc9b876e98e0b845cef25b292#code) is restricted to the owner.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with owner(); setter shows who may replace the owner; owner, ownercode and ownernonce read the current owner account.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: guards: the source line check 'guards' shows the processed, expiry and nonce requirements; nextreq reads the counter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
