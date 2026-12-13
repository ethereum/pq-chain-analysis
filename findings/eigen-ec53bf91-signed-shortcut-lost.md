---
id: eigen-ec53bf91-signed-shortcut-lost
format: 2
title: EIGEN holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  name: Eigen
  code: verified
  code_url: https://etherscan.io/address/0x2c4a81e257381f87f5a5c4bd525116466d972e50#code
  proxy_of: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  copies: 2
  family: 999385b84ad83a8bef4d35341ad6d96c
  upgradeable: 'yes'
  admin: '0x8b9566ada63b64d1e1dcf1418b43fd1433b72444'
value:
  usd: 513
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002c4a81e257381f87f5a5c4bd525116466d972e50'
  says: the proxy runs the Eigen implementation, the code the parent card describes
  for:
  - what
- id: no-1271
  bytecode: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: approve-fn
  selector: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-fn
  selector: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: recover
  source: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  file: lib/openzeppelin-contracts-upgradeable-v4.9.0/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  file: lib/openzeppelin-contracts-upgradeable-v4.9.0/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  file: lib/openzeppelin-contracts-upgradeable-v4.9.0/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount)
  says: approve acts for the caller
  for:
  - evidence-3
- id: delegate-body
  source: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  file: lib/openzeppelin-contracts-upgradeable-v4.9.0/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 166
  has: function delegate(address delegatee)
  says: delegate acts for the caller
  for:
  - evidence-3
- id: bysig-recover
  source: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  file: lib/openzeppelin-contracts-upgradeable-v4.9.0/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x2c4a81e257381f87f5a5c4bd525116466d972e50'
  file: lib/openzeppelin-contracts-upgradeable-v4.9.0/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 189
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: supply
  call: '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  fn: totalSupply()(uint256)
  is: '1863347645289828047519668696'
  says: the token has a supply at this proxy
  for:
  - what
- id: supply-before
  call: '0xec53bf9167f50cdeb3ae105f56099aaab9061f83'
  fn: totalSupply()(uint256)
  at: 26000000
  is: '1844491886376135783519668696'
  says: the supply was lower at block 26,000,000, so it is in use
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
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:71-72) and delegateBySig (ERC20VotesUpgradeable.sol:182,189) are ECDSA-only with no ERC-1271; direct approve/delegate remain, matching PQ-19."
  claims: "1f7912b45e0395a3e79f79655fc1665b95c2b007b03120a736d792c754e7d29f"
related: []
---

## What happens

EIGEN is a token behind an upgradeable proxy; it lets a holder approve a spender or delegate votes by ECDSA signature or by a direct call. A holder whose account takes real code loses permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2c4a81e257381f87f5a5c4bd525116466d972e50#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x2c4a81e257381f87f5a5c4bd525116466d972e50#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x2c4a81e257381f87f5a5c4bd525116466d972e50#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The proxy delegates to the Eigen implementation. permit (ERC20PermitUpgradeable.sol, line 56) recovers the signer on line 71 and requires it to equal the holder (line 72). delegateBySig (ERC20VotesUpgradeable.sol, line 173) recovers the signer on line 182 and delegates that signer's votes on line 189. approve (line 141) and delegate (line 166) act for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path: neither isValidSignature selector is in the implementation, and permit and delegateBySig have no such branch.
- Ruled out: an unused address: totalSupply() at the proxy differs between block 26,000,000 and the pinned block, so tokens were minted since; the implementation address itself is not the token holders use.
- Ruled out: the proxy admin can upgrade the implementation; that does not change what the current code does, and the card describes the code in use at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
