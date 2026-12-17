---
id: attnlaunchpad-80530982-rotate-signer-before-migrating
format: 2
title: ATTN launchpad signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop if the signer's account takes real code; the admin can grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  name: ATTNLaunchpad
  code: verified
  code_url: https://etherscan.io/address/0x805309828af3df514ab0bef951c34dda2bc2d219#code
  copies: 5
  family: 558d93b00db83b9bc5f8891f310c808b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key with grantRole before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  file: contracts/ATTNLaunchpad.sol
  line: 791
  has: return ECDSA.recover(hash, v, r, s);
  says: the buyer's EIP-712 signature is recovered with ECDSA from (v, r, s)
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  file: contracts/ATTNLaunchpad.sol
  lines:
  - 743
  - 744
  has: if (!hasRole(SIGNER_ROLE, signer)) revert Launchpad_InvalidSignature();
  says: the recovered address must hold the signer role, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  file: contracts/ATTNLaunchpad.sol
  line: 301
  has: _verifyAndConsumeNonce(roundId, paymentToken, msg.sender, amount, v, r, s);
  says: purchaseTokens checks the signature first
  for:
  - what
- id: bridge
  source: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  file: contracts/ATTNLaunchpad.sol
  line: 336
  has: _verifyAndConsumeNonce(roundId, paymentToken, buyer, amount, v, r, s);
  says: the cross-chain purchase entry checks the same signature
  for:
  - what
- id: ecrecover
  source: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile only
  for:
  - what
- id: grant
  source: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 120
  - 137
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants and revokes a role by a direct call
  for:
  - action
  - justification
- id: roleadmin
  call: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: adminhas
  call: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: true
  says: 0x7a7d...75ff holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: newround
  call: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: true
  says: 0x7a7d...75ff holds ADMIN_ROLE, which initializeRound requires
  for:
  - what
- id: signerhas
  call: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: true
  says: 0x7a7d...75ff holds SIGNER_ROLE
  for:
  - action
  - evidence-2
- id: eoa
  code: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: live
  nonce: '0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  min: 210
  says: the signer and admin account has sent transactions, so its key is live
  for:
  - action
- id: setup
  tx: '0xac345c09f76e0ba2933885e803d275897a318a85d10967f77fd0e856448ed1a2'
  to: '0xedfeb770a46f4a5d739a679d1bc0fe2f768ea50d'
  ok: true
  says: the setup transaction succeeded through the deployer contract
  for:
  - evidence-2
- id: signerlog
  logs: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 24698963
  to: 24698963
  count: 1
  has: '0x0000000000000000000000007a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff'
  says: the setup block grants the signer role once, to 0x7a7d...75ff
  for:
  - evidence-2
- id: roundlog
  logs: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  topic: '0x3a82016b6af4ec3d4e18ff7878c30b4ef230440e0979423a35998fe3c8e620ce'
  from: 24698963
  to: 24698963
  count: 1
  has: 544553545f31373734303132363835323937
  says: the setup transaction initialized round TEST_1774012685297
  for:
  - what
- id: round
  call: '0x805309828af3df514ab0bef951c34dda2bc2d219'
  data: '0xdd2be61d544553545f313737343031323638353239370000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020544553545f31373734303132363835323937000000000000000000000000000000000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000069bd571d0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000069bd652d00000000000000000000000000000000000000000000000000000000000151800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000000'
  says: 'getRound(TEST_1774012685297), decoded with its ABI: start 1774016285 (2026-03-20), duration 3600 s, sold
    0, not paused, not refunded'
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
- who: r-80530982, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the launchpad checks each buyer''s signature with ECDSA.recover against
    the signer role (no ERC-1271); the role holder also holds the admin roles with a live key and can grant the
    role to a new key. The one known round ended with nothing sold; admins can open new ones. Refuter agreed.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Purchases require an ECDSA.recover signer holding SIGNER_ROLE (ATTNLaunchpad.sol:743-744, 791); the role's admin EOA 0x7a7d...75ff (nonce 210) can grantRole a new key"
  claims: "8fddac6b17eb3ffd28ef8f4efbca6405ecb1b4623415b9474644d00c70fae31c"
related: []
---

## What happens

This token sale sells only to buyers who bring an ECDSA signature from an account holding the signer role. If that account takes real code, purchases fail; an EIP-7702 delegation keeps working. Its one known round, a test, ended in March 2026 with nothing sold; the admin can open new rounds.

## Evidence

- [_getSigner and _verifyAndConsumeNonce](https://etherscan.io/address/0x805309828af3df514ab0bef951c34dda2bc2d219#code) recover the buyer's signature with ECDSA and require the signer role.
- [Setup transaction](https://etherscan.io/tx/0xac345c09f76e0ba2933885e803d275897a318a85d10967f77fd0e856448ed1a2) grants the signer and admin roles to the same account, which still holds them.

## Reviewer notes

### Mechanism

purchaseTokens (line 301) and executeData (line 336) call _verifyAndConsumeNonce, which builds the EIP-712 LaunchpadData digest in _getSigner, recovers it with OpenZeppelin ECDSA.recover(hash, v, r, s) (line 791; ECDSA.sol line 148 calls ecrecover) and reverts unless the recovered address holds SIGNER_ROLE (line 744). At block 26,438,999 SIGNER_ROLE, ADMIN_ROLE and DEFAULT_ADMIN_ROLE are all held by 0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff, an account with no code that has sent 210 transactions; it got them in the setup transaction through the deployer contract 0xedfeb770..., which renounced its own roles there. getRoleAdmin(SIGNER_ROLE) is DEFAULT_ADMIN_ROLE, so that account can grantRole and revokeRole the signer role (AccessControl lines 120-137) by a direct call, also after its account takes code. The setup transaction created round TEST_1774012685297: start 1774016285, one hour long, 0 sold, not paused, not refunded. ADMIN_ROLE can create further rounds with initializeRound (line 141) and add payment tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _getSigner uses only ECDSA.recover with (v, r, s) (line 791) and the contract has no isValidSignature call.
- Ruled out: a purchase without the signer: both purchaseTokens and executeData call _verifyAndConsumeNonce (lines 301, 336); no admin function records a purchase.
- Ruled out: implementation code not used on its own: initialized() is true at this address, eip712Domain names this address as verifyingContract, and the facts read no proxy.
- Ruled out: a path closed for good: the known round ended, but ADMIN_ROLE is held by a live account that can initialize new rounds (line 141).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ecrecover call, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
