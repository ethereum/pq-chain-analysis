---
id: tokenrouter-70287c79-rotate-signer-before-migrating
format: 2
title: Wormhole Liquidity Layer fills stop if seven guardians take real code
status: confirmed
severity: "HIGH"
justification: "Redeemers submit guardian signatures; seven guardians with real code stop fills, and the owner can upgrade the router."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  name: TokenRouter
  project: wormhole
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x70287c79ee41c5d1df8259cd68ba0890cd389c47#code
  proxy_of: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Plan an upgrade to another verifier, or have the guardians rotate, before any Wormhole guardian's account takes real
  code.
evidence_level: source
checks:
- id: core
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the router verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: verify
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 302
  has: (vaa, valid, reason) = _wormhole.parseAndVerifyVM(encodedVaa);
  says: a fill starts by having the core bridge verify the message's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: fill
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/TokenRouter/assets/RedeemFill.sol
  line: 51
  has: (IWormhole.VM memory vaa,, uint256 amount,,, bytes memory payload) = verifyVaaAndMint(
  says: redeemFill verifies the message, mints through Circle, and takes the amount and payload from the message
  for:
  - what
  - evidence-1
- id: pay
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/TokenRouter/assets/RedeemFill.sol
  line: 70
  has: SafeERC20.safeTransfer(_orderToken, msg.sender, amount);
  says: the router pays that amount of USDC to the caller
  for:
  - what
  - evidence-1
  - justification
- id: with-caller
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 124
  has: cctpNonce = _tokenMessenger.depositForBurnWithCaller(
  says: sending routers burn USDC naming the destination router as Circle's caller
  for:
  - what
  - evidence-1
- id: t-caller
  source: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  file: MessageTransmitter.sol
  line: 3420
  has: if (_msg._destinationCaller() != bytes32(0)) {
  says: Circle's transmitter lets only the named caller receive such a message
  for:
  - what
  - evidence-1
- id: immutable
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 55
  has: IWormhole immutable _wormhole;
  says: the router's Wormhole verifier is an immutable
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/Admin.sol
  line: 83
  has: function upgradeContract(address newImplementation) external onlyOwner {
  says: the owner can replace the router's code
  for:
  - evidence-2
  - upgradeable
  - action
  - justification
- id: owner
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: getOwner()(address)
  is: '0x420e8aa32c31626f7f31d6fcc154eeccd6e6e9cb'
  says: the owner is 0x420e8aa3
  for:
  - evidence-2
  - action
  - justification
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-docs/blob/9341a2573c8d67570c84473bcd2653b84ede7112/products/reference/contract-addresses.md
  says: Wormhole's own documentation lists this address as the Ethereum Settlement Token Router
  for:
  - project
- id: project-source
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/TokenRouter/assets/State.sol
  line: 20
  has: abstract contract State is ITokenRouterState, WormholeCctpTokenMessenger {
  says: the implementation's verified source builds the router on Wormhole's CCTP token messenger
  for:
  - project
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover and compares it with the guardian at its index
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
  - action
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: the current guardian set is set 8
  for:
  - what
  - action
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set is installed only from a governance message
  for:
  - justification
  - action
  - evidence-2
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - justification
  - action
  - evidence-2
- id: set8tx
  tx: '0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc'
  to: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  ok: true
  says: set 8 was installed by a submitNewGuardianSet in block 26,653,327 sent by an account that is not a guardian
  for:
  - justification
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
- id: owner-live
  nonce: '0x420e8aa32c31626f7f31d6fcc154eeccd6e6e9cb'
  min: '1'
  says: the owner is a live account that can send the upgrade
  for:
  - justification
  - action
  - notes
- id: upgrade-owner
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  data: '0xeb2c0223000000000000000000000000e33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  from: '0x420e8aa32c31626f7f31d6fcc154eeccd6e6e9cb'
  is: 0x
  says: upgradeContract passes when the router's owner sends it
  for:
  - justification
  - upgradeable
  - action
  - evidence-2
- id: upgrade-other
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  data: '0xeb2c0223000000000000000000000000e33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x36b6b895'
  says: upgradeContract reverts with NotTheOwner for another account
  for:
  - justification
  - upgradeable
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (WormholeCctpTokenMessenger.sol 302), immutable core (55), with-caller/t-caller and owner upgrade (Admin.sol 83) settle it"
  claims: "e7f83b6b47f31c269ccef1a3c3958b62647f24c5faf2a116ee3cf19509efc217"
- who: "CPerezz:lead-01a252b1.TeamNames4199, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the fill, verify and upgrade checks re-run ok, and the project claim (wormhole) is now backed by a re-run source check: the router's verified State contract inherits Wormhole's own CCTP token messenger. No other finding here covers this issue."
  claims: "d2c174ead9ff044fa0e3609b142bf64f362814c2a066d4ddda5fb39f62fc5602"
related:
- tokenrouter-70287c79-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

This router pays a fill in USDC only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures, which the redeemer submits; Circle lets only it receive those transfers. Its verifier is fixed in its code, so seven guardians with real code strand fills until its owner upgrades it.

## Evidence

- [redeemFill](https://etherscan.io/address/0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965#code) pays only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures; senders name this router as Circle's only caller.
- The [verifier](https://etherscan.io/address/0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965#code) is an immutable; only the owner's upgrade replaces it, and new guardian sets need the current set.

## Reviewer notes

### Mechanism

redeemFill (RedeemFill.sol 26-70) calls verifyVaaAndMint (51): the immutable Wormhole core (WormholeCctpTokenMessenger.sol 55) verifies the message (302) and Circle's transmitter receives the matching transfer (356); the router then pays the redeemer (70). Sending routers burn with this router as Circle's destination caller (124), and the transmitter lets only that caller receive (3420). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch, and new guardian sets need the current set (Governance.sol 79, 197-199). Redeemers submit, so a guardian's code never runs to vouch. Seven guardians with code leave 12, below 13: fills stay burned until the owner upgrades the router (Admin.sol 83).

### Checks

- eth_getCode at block 26,660,000: 209 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965
- EIP-1967 admin slot empty and upgradeable is yes, by the upgrade path the checks cite
- Sourcify/Blockscout/Routescan for 0x70287c79ee41c5d1df8259cd68ba0890cd389c47: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965: verified, name TokenRouter
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The owner upgrades the router; no function replaces the verifier.
- The router holds no USDC between fills; what waits is USDC burned on other chains for it.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-22: team name backed by a re-run check (#4199).
- 2026-12-26: INFORMATIONAL to HIGH (R4; the owner, 2026-12-26): users' fills stay burned if seven guardians take real code, and the owner can upgrade the router.
