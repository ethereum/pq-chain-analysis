---
id: issuetoken-5e8a9ef1-rotate-signer-before-migrating
format: 2
title: A migrated registrar's signature no longer whitelists users
status: candidate
severity: INFORMATIONAL
justification: A registrar's signature whitelists a user, and that key lives in the controller's registrar list,
  not in this token.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1'
  name: IssueToken
  code: verified
  code_url: https://etherscan.io/address/0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1#code
  copies: 2
  family: 4c2f6b6c905e6187a93ade5c46a87d7f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Before moving a registrar account to code, check that the controller lists a registrar that can add users
  directly.
evidence_level: source
checks:
- id: reg-recover
  source: '0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1'
  file: contracts/IssueToken.sol
  lines:
  - 895
  - 896
  has: recoveredSigner = recoverSigner(ethSignedMessageHash, registrarSignedMessage);
  says: the registrar's signature is recovered
  for:
  - evidence-1
  - justification
  - what
- id: reg-ecrecover
  source: '0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1'
  file: contracts/IssueToken.sol
  lines:
  - 928
  - 931
  has: return ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover
  for:
  - evidence-1
  - what
- id: reg-check
  source: '0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1'
  file: contracts/IssueToken.sol
  lines:
  - 899
  - 905
  has: isOfficialDoubleEntityFast(
  says: only a listed registrar's signature is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-path
  source: '0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1'
  file: contracts/IssueToken.sol
  lines:
  - 782
  - 789
  has: isOfficialDoubleEntityFast(
  says: a registrar can add users by a direct call
  for:
  - action
  - evidence-2
  - what
- id: activation
  call: '0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x4ec9871e'
  says: the token is not activated at the block
  for:
  - what
- id: activation-guard
  source: '0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1'
  file: contracts/IssueToken.sol
  lines:
  - 224
  - 224
  has: if (!isActivated) revert TokenNotActivated();
  says: transfers revert while the token is not activated
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

whitelistUserWithRegKey accepts a user only on a registrar's ECDSA signature, recovered with ecrecover and checked against the controller's registrar list. The token is not activated at the block, so transfers revert for everyone; a registrar can also add users by a direct call with no signature.

## Evidence

- [IssueToken.sol](https://etherscan.io/address/0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1#code) recovers the registrar's signature with ecrecover in recoverSigner and rejects any signer the controller does not list.
- [IssueToken.sol](https://etherscan.io/address/0x5e8a9ef1f400916203f55df8bffbb4824ba7b9d1#code) lets a registrar add users by a direct call, but a user cannot whitelist itself without that signature.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (line 866) builds the message from user, address(this) and the US flag, recovers the signer with recoverSigner at line 896, and recoverSigner calls ecrecover at line 930. The recovered address must pass isOfficialDoubleEntityFast for KECCAK_REGISTRAR or KECCAK_THIRD_PARTY_REGISTRAR at lines 899-905, and the registrar set lives in the controller at 0x789b3FaDA6dcC8cE6Cd1D1171E845885a27813b0, which addOfficialEntity changes. gatingActive is true (line 181) and the transfer guard at line 447 lets a transfer through only when gating is off or the receiver is whitelisted; addWhitelistedUsers (line 782) is a direct call for a registrar or a registered smart contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signature check on the signer's code: no ERC-1271 path exists in the source.
- Ruled out: a second self-service path: whitelistUserWithRegKey is the only function a user calls with a registrar signature.
- Ruled out: a fixed registrar set: the controller's addOfficialEntity adds one.
- Ruled out: a fault usable today: a signature only whitelists the user who submits it.

### Questions

- Whether the root issue is rotate-signer-before-migrating (PQ-17) or signed-shortcut-lost (PQ-19): the registrar can add users by a direct call, so no whitelisting is lost, only the user's own signed path.
- Whether a card should be filed at all while the token is not activated and nothing can be taken through the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
