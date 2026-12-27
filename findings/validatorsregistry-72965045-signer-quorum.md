---
id: validatorsregistry-72965045-signer-quorum
format: 2
title: "Validator registry checks Sonic bridge updates with ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pass a fake bridge state; the update manager's admin can upgrade or switch verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x72965045a6691e5a74299d1e878f303264d4d910"
  name: "ValidatorsRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x72965045a6691e5a74299d1e878f303264d4d910#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
value:
  usd: 2756658
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the update manager at a registry that checks post-quantum signatures, and move its admin Safe's owners to post-quantum accounts."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x72965045a6691e5a74299d1e878f303264d4d910"
  file: "contracts/ValidatorsRegistry.sol"
  line: 82
  has: "address signer = ECDSA.recover(messageHash, signatures[i]);"
  says: "each update signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "weight"
  source: "0x72965045a6691e5a74299d1e878f303264d4d910"
  file: "contracts/ValidatorsRegistry.sol"
  lines: [83, 84]
  has: "require(signerWeight > 0, \"Invalid signer\");"
  says: "a recovered address without stored weight makes the whole update revert"
  for:
  - evidence-1
- id: "fast"
  source: "0x72965045a6691e5a74299d1e878f303264d4d910"
  file: "contracts/ValidatorsRegistry.sol"
  lines: [91, 98]
  has: "if (weight > (totalWeight * 2 / 3)) {"
  says: "the signed weight must exceed two thirds of the total, or the lower quorum of getQuorum"
  for:
  - evidence-1
  - what
- id: "setvals"
  source: "0x72965045a6691e5a74299d1e878f303264d4d910"
  file: "contracts/ValidatorsRegistry.sol"
  lines: [29, 57]
  has: "validatorAddress[id] = newAddr;"
  says: "setValidators, owner only, replaces a validator's address"
  for:
  - evidence-2
- id: "owner"
  call: "0x72965045a6691e5a74299d1e878f303264d4d910"
  fn: "owner()(address)"
  is: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  says: "the registry's owner is the update manager proxy"
  for:
  - evidence-2
- id: "um-setvals"
  source: "0x50c42deacd8fc9773493ed674b675be577f2634b"
  file: "contracts/UpdateManager.sol"
  lines: [66, 86]
  has: "updateVerifier.setValidators(newValidators);"
  says: "the update manager calls setValidators only within a relayed update that verifyUpdate accepted"
  for:
  - evidence-2
- id: "um-verifier"
  call: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  fn: "updateVerifier()(address)"
  is: "0x72965045a6691e5a74299d1e878f303264d4d910"
  says: "the update manager's verifier is this registry"
  for:
  - evidence-2
- id: "td-root"
  source: "0xade2ef0101278fe11490f2ee2aad7915a094ade9"
  file: "contracts/TokenDeposit.sol"
  line: 96
  has: "lastValidState(), proof);"
  says: "the bridge deposit pays a withdrawal only against the oracle's last state"
  for:
  - evidence-3
- id: "td-oracle"
  call: "0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"
  fn: "stateOracle()(address)"
  is: "0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f"
  says: "the bridge deposit reads the oracle these updates write"
  for:
  - evidence-3
- id: "td-weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"]
  is: 1301041582694054689480
  says: "0xa1e2481a holds 1,301.04 WETH9 at the block"
  for:
  - evidence-3
- id: "td-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"]
  is: 11216080698
  says: "the bridge deposit holds 11,216.08 USDC at the block"
  for:
  - evidence-3
- id: "quorum"
  call: "0x72965045a6691e5a74299d1e878f303264d4d910"
  fn: "getQuorum()(uint256)"
  is: 533
  says: "the quorum at the block is 533"
  for:
  - what
- id: "total"
  call: "0x72965045a6691e5a74299d1e878f303264d4d910"
  fn: "totalWeight()(uint256)"
  is: 800
  says: "the validators' total weight is 800"
  for:
  - what
- id: "relay"
  call: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7", "0x11b0e7bef4046dd43b09489926f30514584b1161"]
  is: true
  says: "the relayer that sent the last update holds RELAY_ROLE"
  for:
  - what
- id: "upgrade"
  source: "0x50c42deacd8fc9773493ed674b675be577f2634b"
  file: "contracts/UpdateManager.sol"
  line: 63
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}"
  says: "the admin role can upgrade the update manager"
  for:
  - justification
  - action
- id: "admin"
  call: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0"]
  is: true
  says: "a Safe holds the update manager's admin role, which can upgrade it and grant roles"
  for:
  - justification
  - action
- id: "lasttx"
  tx: "0x538f4a52b48792aa2342bab9d4323a88342eb8ba40b88bdbe9ad1771c7e82219"
  to: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  ok: true
  says: "the last relayed update, with six validator signatures, succeeded"
  for:
  - notes
- id: "td-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"]
  is: 694391057043
  says: "the bridge deposit holds 694,391.06 USDT at the block"
  for:
  - evidence-3
- id: "td-deposit"
  source: "0xade2ef0101278fe11490f2ee2aad7915a094ade9"
  file: "contracts/TokenDeposit.sol"
  lines: [71, 78]
  has: "IERC20(token).safeTransferFrom(msg.sender, address(this), amount);"
  says: "the tokens it holds are users' deposits, to be claimed on the other chain"
  for:
  - whose
  - evidence-3
- id: "eth-usd"
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "latestAnswer()(int256)"
  is: 155935806288
  says: "the ETH / USD feed gives 1,559.36 at the block"
  for:
  - notes
- id: fix-um-impl
  storage: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000050c42deacd8fc9773493ed674b675be577f2634b'
  says: the update manager runs this implementation behind its proxy
  for:
  - notes
- id: fix-oracle-owner
  call: '0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f'
  fn: owner()(address)
  is: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  says: the update manager owns the state oracle the bridge deposit reads
  for:
  - notes
- id: fix-safe-threshold
  call: '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe that holds the manager's admin role acts on three of four owners
  for:
  - notes
  - justification
  - action
- id: fix-safe-owners
  call: '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  fn: getOwners()(address[])
  is:
  - '0x80957d62c7cc252e5dd2f8691a9afb3087f88fa1'
  - '0x6e9f215876d210e5c8a197df598db2d8fe09f6c5'
  - '0xbb305ba7dba4a3109e9dc0a55b740dcde083a335'
  - '0x3bdbb422327dbd32ae593347e8b8404e77cfd040'
  says: the Safe has four owners, all plain accounts at the block
  for:
  - notes
- id: fix-safe-owner-1
  nonce: '0x80957d62c7cc252e5dd2f8691a9afb3087f88fa1'
  min: 100
  says: one Safe owner key has sent over a hundred transactions
  for:
  - notes
- id: fix-safe-owner-2
  nonce: '0x6e9f215876d210e5c8a197df598db2d8fe09f6c5'
  min: 100
  says: a second Safe owner key has sent over a hundred transactions
  for:
  - notes
- id: fix-safe-used
  call: '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  fn: nonce()(uint256)
  is: 36
  says: the Safe has executed 36 transactions
  for:
  - notes
- id: fix-safe-no-guard
  storage: '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: 0
  says: the Safe has no transaction guard
  for:
  - notes
- id: fix-safe-upgrades-manager
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  data: '0x4f1ef28600000000000000000000000050c42deacd8fc9773493ed674b675be577f2634b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  is: 0x
  says: the Safe can upgrade the update manager (run with its present implementation)
  for:
  - notes
  - justification
  - action
- id: fix-upgrade-stranger
  call: '0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4'
  data: '0x4f1ef28600000000000000000000000050c42deacd8fc9773493ed674b675be577f2634b00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: any other account is refused
  for:
  - notes
- id: fix-safe-own-path
  call: '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0'
  data: '0x6a761202000000000000000000000000b0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000644f1ef28600000000000000000000000050c42deacd8fc9773493ed674b675be577f2634b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004100000000000000000000000080957d62c7cc252e5dd2f8691a9afb3087f88fa100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000'
  from: '0x80957d62c7cc252e5dd2f8691a9afb3087f88fa1'
  override:
    '0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: through the Safe's own execTransaction, with one signature standing for three, the upgrade runs
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyUpdate accepts state updates on ECDSA validator weight above quorum; claimFor pays against that state from a deposit holding about $2.76M of users' tokens; a 3-of-4 Safe can upgrade the update manager or switch verifiers: MEDIUM fits."
  claims: "88af2c77cf26a52d042c71464ab50ef6eba5e43e5dc10f690cf9fa6a09893f77"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the 3-of-4 Safe holds the manager's admin role and upgrades it by its own execTransaction (fix-safe-own-path ok); action now also names the Safe's owners."
  claims: "d11196c4d5a7147ca92c698c76b16bb29cb40891eecaf6240f2db9b22b95d738"
related:
- validatorsregistry-72965045-rotate-signer-before-migrating
---

## What happens

This registry checks the validators' ECDSA signatures on each state update of the Sonic bridge. A quantum attacker who derives keys with over two thirds of the weight, and the relayer's key, can pass a false state and withdraw the bridge's tokens.

## Evidence

- [verifyUpdate](https://etherscan.io/address/0x72965045a6691e5a74299d1e878f303264d4d910#code) recovers each signature with ECDSA and requires a validator weight above the quorum.
- The [update manager](https://etherscan.io/address/0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4#code) is this registry's owner and installs new validator keys from a signed update.
- The [bridge deposit](https://etherscan.io/address/0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20#code) pays withdrawals against the state these updates set.

## Reviewer notes

### Mechanism

verifyUpdate (lines 74-99) recovers each signature with ECDSA, requires a stored weight above zero and ascending signers, and passes when the weight exceeds two thirds of totalWeight or getQuorum. The manager then writes the state root to the StateOracle (owned by the manager), and, when newValidators is not empty, calls setValidators (onlyOwner, lines 29-64), which replaces a validator's address or weight. getQuorum stays at two thirds while the oracle was updated within 5 days, slides to 55% by day 7 and to 33% after 182-189 days offline (lines 101-129). The manager has no pause. Its DEFAULT_ADMIN_ROLE is held by a Safe 1.4.1 (0x9fe65a54, 3 of 4 owners), which can upgrade the manager (_authorizeUpgrade, line 63) and could replace the verifier that way; the same Safe owns the bridge deposit. TokenDeposit.claimFor (line 96) verifies withdrawals against the oracle's last state. Rated MEDIUM (exposure rubric, step 3): the update manager can be upgraded or pointed to another registry.

### Checks

- eth_getCode at block 26,700,000: 4,595 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4
- Sourcify for 0x72965045a6691e5a74299d1e878f303264d4d910: verified, name ValidatorsRegistry
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Value: escrow, $2,756,658: what the bridge deposit 0xa1e2...ec20 holds at block 26,700,000 at the tools/tokens.json prices (ETH at $1,559.36): 1,301.04 WETH, 694,391 USDT, 17,609 crvUSD, 11,216 USDC, 1,181 UNI and small amounts. This registry holds nothing itself.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; value now what a forged update could release from the bridge deposit (escrow basis).
- 2026-12-27: #5798: fixer checks; the action adds the Safe owners' move.
