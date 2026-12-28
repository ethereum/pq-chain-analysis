---
id: lockbox-963ad432-guardian-signatures
format: 2
title: "Solana lockbox pays USDT out on forgeable Wormhole signatures"
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures release all USDT; the owner can only pause, which leaves the deposits stuck."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  name: "Lockbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x963ad4326420ef293ebde641454bcd1938fc7510#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d7efffc797aa721c52e783485dc04e2d08246f7"
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have users bridge back while the guardians' keys can't be forged, then move to a lockbox with a post-quantum check."
evidence_level: source
checks:
- id: "core"
  call: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  file: "contracts/Lockbox.sol"
  line: 220
  has: "wormhole.parseAndVerifyVM(encodedVAA);"
  says: "redeem has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "pay"
  source: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  file: "contracts/Lockbox.sol"
  line: 245
  has: "USDT.safeTransfer(to, uint256(amount));"
  says: "the USDT goes to the recipient named in the message"
  for: [what, evidence-1, justification]
- id: "redeem-paused"
  source: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  file: "contracts/Lockbox.sol"
  line: 218
  has: "function redeem(bytes calldata encodedVAA) external whenNotPaused {"
  says: "the owner can stop redeem by pausing"
  for: [action, notes]
- id: "pause-ok"
  call: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  data: "0x8456cb59"
  from: "0x8d7efffc797aa721c52e783485dc04e2d08246f7"
  is: "0x"
  says: "the owner's pause call passes"
  for: [action, notes]
- id: "pause-no"
  call: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  data: "0x8456cb59"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x118cdaa7"
  says: "another account's pause reverts with OwnableUnauthorizedAccount"
  for: [notes]
- id: "owner-live"
  nonce: "0x8d7efffc797aa721c52e783485dc04e2d08246f7"
  min: 17
  says: "the owner account has sent transactions"
  for: [notes]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [notes]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [notes]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [notes]
- id: "balance-0"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x963ad4326420ef293ebde641454bcd1938fc7510"]
  is: "2000000"
  says: "the contract holds this USDT balance"
  for: [whose]
- id: "immutable"
  source: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  file: "contracts/Lockbox.sol"
  line: 20
  has: "IWormhole public immutable wormhole;"
  says: "the core bridge address is fixed at construction"
  for: [evidence-3, justification, notes]
- id: "pause-owner"
  source: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  file: "contracts/Lockbox.sol"
  line: 129
  has: "function pause() external onlyOwner {"
  says: "the owner can pause"
  for: [evidence-3, justification, notes]
- id: "fees-only"
  source: "0x963ad4326420ef293ebde641454bcd1938fc7510"
  file: "contracts/Lockbox.sol"
  line: 138
  has: "function withdrawFees(address to, uint256 amount) external onlyOwner {"
  says: "the owner can withdraw fees"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release or redeem path is source-checked, the consumer-side gates (pause, withdraw, upgrade or the roles) read at the block with the owner's calls passing, and the rating case under the ruling on live signers is stated"
  claims: "4bca51dd717a78c0ea3c55f2bbea21749cd817b991030f6443ee13e89d56839d"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source fixes the Wormhole core, lets the owner only pause and take fees, and pays deposits only on a verified message; a pause strands depositors and a forged quorum takes the USDT."
  claims: "60947277e614efbc481ae6fe451241d7e2b77d19440b2dbd3dd734c2c9d44b2a"
related:
- wormhole-98f3c9e6-guardian-signatures
- lockbox-963ad432-rotate-signer-before-migrating
---

## What happens

This lockbox holds users' USDT bridged to Solana and pays it out when a Wormhole message reports a return. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take all the USDT.

## Evidence

- [redeem](https://etherscan.io/address/0x963ad4326420ef293ebde641454bcd1938fc7510#code) has Wormhole's core bridge verify a message, then pays USDT to the recipient the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The Wormhole address is [fixed at construction](https://etherscan.io/address/0x963ad4326420ef293ebde641454bcd1938fc7510#code). The owner can pause payouts and withdraw fees, but can't move the deposits.

## Reviewer notes

### Mechanism

redeem calls wormhole.parseAndVerifyVM, checks the Solana emitter and pays the amount in the message. The core bridge's address is fixed at construction. The owner can pause redeem and withdraw fees, but no function moves deposits without a message. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 11,723 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8d7efffc797aa721c52e783485dc04e2d08246f7
- Sourcify for 0x963ad4326420ef293ebde641454bcd1938fc7510: verified, name Lockbox
- value at block 26,700,000: 0.00 ETH + 1 priced token = $2
- Ruled out: the owner moving deposits to safety: withdrawFees covers fees only.
- Ruled out: a balance-move replay of the redeem: the Solana emitter's message binds the amount and recipient and the USDT at stake is the contract's 2 USDT balance read at the block, so the payout proof is the verified source beside the balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: the owner can pause redeem, set limits and withdraw fees. A pause stops a forger but also every depositor, so it only closes the contract. No function moves deposits without a guardian-signed message. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the owner's pause gate and its liveness read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
