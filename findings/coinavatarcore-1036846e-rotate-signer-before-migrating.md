---
id: coinavatarcore-1036846e-rotate-signer-before-migrating
format: 2
title: Launchpad stops minting if its signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key moves to real code; an owner-role holder can grant the role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  name: CoinAvatarCore
  code: verified
  code_url: https://etherscan.io/address/0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373#code
  proxy_of: '0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373'
  copies: 2
  family: 71144b3ca5593f08ca787dbce789cf87
  upgradeable: 'yes'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant OWNER_LAUNCHPAD_ROLE to a new signing key and sign with it before moving the current signing key's
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373'
  file: contracts/launchpad/CoinAvatarCoreSignature.sol
  line: 187
  has: return ecrecover(digest, v, r, s);
  says: the request's signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: gate-coin
  source: '0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373'
  file: contracts/launchpad/CoinAvatarCore.sol
  lines:
  - 429
  - 432
  has: OWNER_LAUNCHPAD_ROLE,
  says: createCoin requires the recovered signer to hold the owner role
  for:
  - evidence-1
  - what
- id: gate-matrix
  source: '0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373'
  file: contracts/launchpad/CoinAvatarCore.sol
  lines:
  - 556
  - 559
  has: _getCreateMatrixSigner(
  says: createMatrix requires the recovered signer to hold the owner role
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: gate-combine
  source: '0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373'
  file: contracts/launchpad/CoinAvatarCore.sol
  lines:
  - 667
  - 670
  has: _getCombineMatrixSigner(
  says: combineMatrix requires the recovered signer to hold the owner role
  for:
  - evidence-1
  - what
- id: roleadmin
  call: '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x54e06f479914443d547a525f0975aaa14765bd6971a6559075d6b6d439bb28e6'
  is: '0x54e06f479914443d547a525f0975aaa14765bd6971a6559075d6b6d439bb28e6'
  says: the owner role is its own admin
  for:
  - action
  - evidence-2
  - justification
- id: grant
  source: '0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 151
  - 152
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role grants that role
  for:
  - action
  - evidence-2
  - justification
- id: members
  call: '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x54e06f479914443d547a525f0975aaa14765bd6971a6559075d6b6d439bb28e6'
  is: 3
  says: the owner role has three holders
  for:
  - action
  - evidence-2
- id: hasrole
  call: '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x54e06f479914443d547a525f0975aaa14765bd6971a6559075d6b6d439bb28e6'
  - '0xdbc0237827b335a528312c113a137bc182244a82'
  is: true
  says: the address recovered in 2024 still holds the owner role
  for:
  - notes
- id: signer-eoa
  code: '0xdbc0237827b335a528312c113a137bc182244a82'
  is: empty
  says: that holder has no code
  for:
  - notes
- id: paused
  call: '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: tx
  tx: '0x8695ad953afbde79fc017e67a423ec06173d8d3c6b60d1a7419fabd64818fa3f'
  to: '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  ok: true
  says: a signed createMatrix call to this proxy succeeded
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  is: 1000000
  says: it holds 1 USDT
  for:
  - whose
- id: fees
  call: '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  fn: feeBalances(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 1000000
  says: that USDT is recorded as collected fees
  for:
  - whose
- id: cav
  call: '0xcbc4ea5fcc3fe937f1a8312dc866630c86e1cacb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  is: 0
  says: it holds no CAV, the other whitelisted token
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1036846e5d4e2b161472b9a2b77cd56d336e47cc'
  is: 0
  says: it holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1036846e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): CoinAvatarCore proxy mints only with an ECDSA signature
    from an owner-role key; all three role holders are accounts without code and the role is its own admin, so any
    holder can grant it to a new key. Holds 1 USDT of collected fees (operator''s). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; owner-role ECDSA signatures with live role holders who can grant the role to a new key: a PQ-17 notice at INFORMATIONAL."
  claims: "1a8ee1ad09db2446083eadf945f65e2f4489827bbc8ece028fd7652a9d13e08a"
related: []
---

## What happens

This launchpad mints matrix and coin NFTs only on an ECDSA signature from a holder of its owner role. If the signing key moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- [createMatrix](https://etherscan.io/address/0xb7dd7b07c35566b3f8041b07e7a59a83ac92d373#code) requires the ECDSA signer of the request to hold the owner role; createCoin and combineMatrix do the same.
- The owner role administers itself: any of its [three holders](https://etherscan.io/address/0x1036846e5d4e2b161472b9a2b77cd56d336e47cc#readProxyContract) can grant it to a new key.
- A [createMatrix call](https://etherscan.io/tx/0x8695ad953afbde79fc017e67a423ec06173d8d3c6b60d1a7419fabd64818fa3f) succeeded, so a holder of the owner role signed it.

## Reviewer notes

### Mechanism

The proxy runs CoinAvatarCore (UUPS). createCoin (lines 429-445), createMatrix (556-570) and combineMatrix (667-681) build an EIP-712 digest of the request, recover its signer with the raw ecrecover precompile (CoinAvatarCoreSignature.sol lines 161, 187, 213) and require hasRole(OWNER_LAUNCHPAD_ROLE, signer). The buyer is msg.sender, so a user cannot act without that signature. OWNER_LAUNCHPAD_ROLE is its own admin (line 148), so any holder can grantRole or revokeRole it (AccessControlUpgradeable lines 151, 166); the same role authorizes upgrades (lines 127-129). At the block the role has three holders, all accounts without code; 0xdbc0...4a82 is one of them and is the address the study's table recovered in 7 createMatrix-era calls in 2024. Role-holder functions are gated on msg.sender, so a holder that moves to real code still administers by direct call; only its signatures stop counting.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the three signed functions call ecrecover only and compare with hasRole (lines 429-445, 556-570, 667-681).
- Ruled out: a rated issue: the signature is checked in the same call that uses it and the precompile is called by Solidity's ecrecover with all gas, so nothing fails under the change with nobody migrating; the dossier lists no replays.
- Ruled out: a user funds lock: unfreezeCoin and lendingStake withdrawals need only the NFT owner as msg.sender, no signature (lines 506-537, 367-408).
- Ruled out: user deposits held here: the USDT balance equals feeBalances[USDT] (1,000,000 units), the CAV balance is 0 and ETH is 0, so what it holds is fee income.
- Ruled out: other copies: the dossier lists none in use besides this proxy; the implementation 0xb7dd...d373 runs the code only behind it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
