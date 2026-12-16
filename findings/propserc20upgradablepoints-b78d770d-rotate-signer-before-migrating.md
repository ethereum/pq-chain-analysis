---
id: propserc20upgradablepoints-b78d770d-rotate-signer-before-migrating
format: 2
title: Knights Rewards points stop if their signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key moves to real code, and an admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb78d770dd131bbe2845d6497ab6fe0d6385488fa'
  name: PropsERC20UpgradablePoints
  code: verified
  code_url: https://etherscan.io/address/0x1214ea168d2582b1425a402bf83af5125f367a6a#code
  proxy_of: '0x1214ea168d2582b1425a402bf83af5125f367a6a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x169ce4213ff0732d1c96351a1c7205cf64813045'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignatureVerifier before the signing key's account moves to real code.
evidence_level: source
checks:
- id: earn-sig
  source: '0x1214ea168d2582b1425a402bf83af5125f367a6a'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  lines:
  - 244
  - 250
  has: ) == signatureVerifier,
  says: earn recovers the signature with ECDSA and requires the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: spend-sig
  source: '0x1214ea168d2582b1425a402bf83af5125f367a6a'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  lines:
  - 224
  - 230
  has: ) == signatureVerifier,
  says: spend recovers the signature with ECDSA and requires the stored signatureVerifier
  for:
  - evidence-1
  - justification
  - what
- id: credit
  source: '0x1214ea168d2582b1425a402bf83af5125f367a6a'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  line: 253
  has: claimedTokens[_to] += _amount;
  says: a signed earn credits points to the named account
  for:
  - what
- id: zero
  source: '0x1214ea168d2582b1425a402bf83af5125f367a6a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: ECDSA treats an empty recovery as an invalid signature and reverts
  for:
  - what
- id: setter
  source: '0x1214ea168d2582b1425a402bf83af5125f367a6a'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  lines:
  - 202
  - 207
  has: signatureVerifier = _address;
  says: setSignatureVerifier replaces the stored signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-role
  source: '0x1214ea168d2582b1425a402bf83af5125f367a6a'
  file: contracts/modules/PropsERC20UpgradablePoints.sol
  line: 204
  has: minRole(CONTRACT_ADMIN_ROLE)
  says: setSignatureVerifier needs the contract admin role or a role above it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb78d770dd131bbe2845d6497ab6fe0d6385488fa'
  fn: signatureVerifier()(address)
  is: '0x42e817cb32a7e5e2ba5d997e28d06134eb6f4382'
  says: the stored signing key at the block
  for:
  - action
  - evidence-1
  - what
- id: signer-code
  code: '0x42e817cb32a7e5e2ba5d997e28d06134eb6f4382'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: cadmin
  call: '0xb78d770dd131bbe2845d6497ab6fe0d6385488fa'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x2ce8d04a9c35987429af538825cd2438cc5c5bb5dc427955f84daaa3ea105016'
  - 0
  is: '0xa84278897e57ba0531db26c6f711898baa27f4c1'
  says: this account holds the contract admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dadmin
  call: '0xb78d770dd131bbe2845d6497ab6fe0d6385488fa'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x7479abf9c6565117c524d7c139cf62aade952aa3'
  says: this account holds the default admin role
  for:
  - notes
- id: cadmin-nonce
  nonce: '0xa84278897e57ba0531db26c6f711898baa27f4c1'
  is: 237
  says: the contract admin has sent transactions, so it is a live key
  for:
  - notes
- id: points-off
  call: '0xb78d770dd131bbe2845d6497ab6fe0d6385488fa'
  fn: isPointsEnabled()(bool)
  is: false
  says: points balances are not shown through balanceOf at the block
  for:
  - notes
- id: name
  call: '0xb78d770dd131bbe2845d6497ab6fe0d6385488fa'
  fn: name()(string)
  is: Knights Rewards
  says: the token's on-chain name
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b78d770d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Knights Rewards proxy (PropsERC20UpgradablePoints, added from implementation 0x1214ea16): earn and
    spend need an ECDSA signature of the stored signatureVerifier (no code, never sent a transaction), no ERC-1271;
    the one contract admin (no code, 237 transactions) can replace it with setSignatureVerifier. Migration notice,
    PQ-17, INFORMATIONAL. Refuter agreed. Corrections by the reader after verify_card rejected it as unproven: dropped
    ''non-transferable'', ''cannot be transferred or approved'' and ''spending has no unsigned path''.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: earn/spend require ECDSA recover == signatureVerifier (lines 224-230, 244-250); CONTRACT_ADMIN 0xa842 (live, no code) can call setSignatureVerifier (202-207)"
  claims: "6a6eaaca31c49e748dac1c4ed83b069518b8cf8a935ed70318ed8bc130db846c"
related: []
---

## What happens

Knights Rewards credits and spends points when one stored key signs each request with ECDSA. If that key's account takes real code, both stop until an admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [earn and spend](https://etherscan.io/address/0x1214ea168d2582b1425a402bf83af5125f367a6a#code) accept a request only when its ECDSA signer equals the stored signatureVerifier.
- A [contract admin](https://etherscan.io/address/0xa84278897e57ba0531db26c6f711898baa27f4c1) can replace that key with setSignatureVerifier.

## Reviewer notes

### Mechanism

The proxy delegates to PropsERC20UpgradablePoints. earn (lines 237-255) and spend (lines 217-235) rebuild keccak256(to or from, amount, nonce) as an eth_sign message, recover it with OpenZeppelin ECDSA and require the result to equal signatureVerifier; earn then adds to claimedTokens, spend to spentTokens. Neither has a pause guard. Under EIP-8151 a signer account with real code recovers nothing, ECDSA reverts on the zero address, and both calls revert. setSignatureVerifier (lines 202-207) is gated by minRole(CONTRACT_ADMIN_ROLE), which walks up the role tree, so the CONTRACT_ADMIN_ROLE holder 0xa842...f4c1 and the DEFAULT_ADMIN_ROLE holder 0x7479...2aa3 (both accounts without code at the block) can call it. An admin can also credit points without a signature through mint (lines 213-215, MINTER_ROLE, reached by walking up the roles). At the block the signer is 0x42e8...4382, an account with no code and nonce 0; isPointsEnabled is false, so balanceOf returns 0 for everyone; staking is enabled and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: earn and spend compare only the ECDSA result with signatureVerifier (lines 224-231, 244-251).
- Ruled out: an unset key: signatureVerifier is 0x42e817cb32a7e5e2ba5d997e28d06134eb6f4382 at the block.
- Ruled out: an unused implementation: this address is the EIP-1967 proxy that holds the state (name Knights Rewards); the implementation 0x1214ea16 is a separate row.
- Ruled out: a rated issue: OpenZeppelin ECDSA forwards all gas to the precompile, and nothing here rechecks a signature another party already acted on.
- Ruled out: an admin nobody can reach: the role holders and the proxy admin's owner are accounts without code; 0x7479...2aa3 has sent 34 transactions and 0xa842...f4c1 237.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
