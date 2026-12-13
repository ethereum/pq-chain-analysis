---
id: atoken-856f1ea7-signed-shortcut-lost
format: 2
title: Spark rsETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x856f1ea78361140834fdcd0db0b08079e4a45062'
  name: AToken
  code: verified
  code_url: https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code
  proxy_of: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  copies: 207
  family: 7e66219b795aa32d7e5dea5b960c8791
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/AToken.sol
  line: 195
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit accepts a signature only when ecrecover returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  file: lib/aave-v3-core/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 145
  - 147
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x856f1ea78361140834fdcd0db0b08079e4a45062'
  fn: totalSupply()(uint256)
  is: '2881525900478222082'
  says: the token has 2.88 units outstanding at the block
  for:
  - what
- id: name
  call: '0x856f1ea78361140834fdcd0db0b08079e4a45062'
  fn: name()(string)
  is: Spark rsETH
  says: the token's on-chain name
  for:
  - what
- id: permit-deployed
  selector: '0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed implementation has the permit function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AToken.sol:195 requires owner == ecrecover with no ERC-1271 branch; IncentivizedERC20.approve (l.145) stays open by direct call, matching PQ-19."
  claims: "e3e1d576b33e868cb72d5062e5255d8adce741a7fd58b8b441967921bcc227f3"
related: []
---

## What happens

Spark rsETH, a lending deposit token with 2.88 units outstanding, lets a holder approve a spender by signed permit, counted only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) requires the recovered address to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x6175ddec3b9b38c88157c10a01ed4a3fa8639cc6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to the Aave v3 AToken implementation 0x6175...a6cc6. AToken.permit builds an EIP-712 digest and requires owner == ecrecover(digest, v, r, s) (line 195), then calls _approve(owner, spender, value). There is no ERC-1271 branch, so a holder whose account has real code cannot satisfy it; an EIP-7702 delegation still recovers. IncentivizedERC20.approve (line 146) approves for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 207 addresses run this code.
- Ruled out: ERC-1271 or a second signature path in permit: none, the only check is the ecrecover comparison.
- Ruled out: breaks by itself: Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: the parent card's token (Edel wCOINx) differs: this address is Spark rsETH with its own supply; its holdings are not read, so whose money is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
