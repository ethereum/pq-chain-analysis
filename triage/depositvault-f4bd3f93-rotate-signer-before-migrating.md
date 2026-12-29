---
id: depositvault-f4bd3f93-rotate-signer-before-migrating
format: 2
title: "Users' stablecoins stay locked if seven Wormhole guardians take real code"
status: candidate
severity: CRITICAL
justification: "If seven guardians' accounts take real code, users' stablecoins lock; only guardians can change keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  name: "DepositVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have Wormhole's guardians install a new set, signed by 13 of them, before seven guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: third-party
checks:
- id: users-deposit
  source: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  file: "src/DepositVault.sol"
  line: 238
  has: "tokenContract.safeTransferFrom(msg.sender, address(this), amount);"
  says: "deposit moves the user's tokens into the vault"
  for: [what, justification, notes, whose]
- id: withdraw-by-message
  source: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  file: "src/DepositVault.sol"
  line: 357
  has: "function submitWithdrawalVAA("
  says: "a withdrawal starts with a Wormhole message"
  for: [what, justification, notes]
- id: core
  call: '0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7'
  file: src/DepositVault.sol
  line: 359
  has: '(IWormhole.VM memory vm_, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVAA);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7'
  file: src/DepositVault.sol
  line: 34
  has: 'IWormhole public immutable wormhole;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: treasury-withdraw
  source: '0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7'
  file: src/DepositVault.sol
  line: 609
  has: 'function emergencyTreasuryWithdraw(address token, uint256 amount) external onlyRole(TREASURY_ROLE) {'
  says: 'the treasury role moves any token out to the treasury by a direct call'
  for:
  - notes
- id: treasury-role
  call: '0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe1dcbdb91df27212a29bc27177c840cf2f819ecf2187432e1fac86c2dd5dfca9'
  - '0xa449e66e38abce72f2b727d0c90e4f0f72f46d1f'
  is: true
  says: 'the treasury address holds the treasury role at the block'
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args: ['0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7']
  is: 0
  says: "the vault holds no USDC"
  for: [notes]
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7']
  is: 0
  says: "the vault holds no USDT"
  for: [notes]
---

## What happens

Users deposit stablecoins here to use them on Sui and get them back only through a Wormhole message. Once seven of the 19 guardians' accounts take real code, no message passes and the money stays locked. The treasury role can take it, but only to the team's own address.

## Evidence

- [Contract](https://etherscan.io/address/0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. deposit (line 212) takes users' tokens; submitWithdrawalVAA (357) is the only way they come back. emergencyTreasuryWithdraw (609) pays the fixed treasury: an owner's own choice to pay is no way out for users (the census on #6055). No update path in the vault: CRITICAL.

### Checks

- Ruled out: the treasury as users' way out: 0xa449e66e holds TREASURY_ROLE, and emergencyTreasuryWithdraw (line 609) sends any token to it, by its own choice.
- The vault holds no USDC and no USDT at the block; what it holds decides neither the finding nor its rating.
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; quorum wording corrected, and impact liveness, since the treasury role withdraws without a message.
- 2026-12-28: INFORMATIONAL to CRITICAL: depositors wait on the guardians' signatures, and the treasury's sweep pays the team (the census's rule on #6055, #6070).
- 2026-12-29: its empty balances were read (#6034).
