---
id: contract-2d28272e-rotate-signer-before-migrating
format: 2
title: "Tokens sent to this bridge lock once three of five signers take real code"
status: candidate
severity: CRITICAL
justification: "Releases and new signers both need three of five signers; nobody else can release, replace them or upgrade."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  label: 'deployed by Soulink: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d28272ebfb04f21a675e9955df09507c6b28b25#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Have the signers sign in new keys before a third signer's account takes real code."
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas, at its only recovery site
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a signer with real code is not asked another way
  for:
  - evidence-1
  - what
- id: signers
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  fn: getSigners()(address[])
  is:
  - '0x8b2a97bf13d44fb1a2b3eb5a14a69f75aff1eeb1'
  - '0x8033ceb86c71ebbf575ff7015fcb8f1689d90ac1'
  - '0xdb1671fb7bd1de1ba358b7130bf8e663d8c4ae11'
  - '0x97e699de72211383faedde1e00ce5555a1eb0564'
  - '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  says: the stored signer set has five addresses
  for:
  - evidence-2
  - what
- id: quorum
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  fn: quorum()(uint256)
  is: 3
  says: three signer signatures are needed
  for:
  - action
  - evidence-2
  - what
- id: paused
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: addnosig
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xaf94411c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INSUFFICIENT_SIGNERS
  says: addSigner refuses a call without signer signatures
  for:
  - evidence-2
  - what
- id: addecdsa
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xaf94411c000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222211111111111111111111111111111111111111111111111111111111111111132222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: addSigner recovers each of three signatures with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rmnosig
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xa9ac06d900000000000000000000000004977f55aadf5b24a1d7c5a2bb5bc8988572d57800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INSUFFICIENT_SIGNERS
  says: removeSigner refuses a call without signer signatures
  for:
  - what
- id: rmecdsa
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xa9ac06d900000000000000000000000004977f55aadf5b24a1d7c5a2bb5bc8988572d57800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222211111111111111111111111111111111111111111111111111111111111111132222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: removeSigner recovers each of three signatures with ECDSA
  for:
  - action
  - evidence-2
  - justification
- id: qnosig
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0x3f63bafd000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INSUFFICIENT_SIGNERS
  says: updateQuorum refuses a call without signer signatures
  for:
  - what
- id: feeecdsa
  call: '0x2d28272ebfb04f21a675e9955df09507c6b28b25'
  data: '0xfd06fdc1000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222211111111111111111111111111111111111111111111111111111111111111132222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: updateFeeDB recovers each of three signatures with ECDSA
  for:
  - what
- id: s1
  code: '0x8b2a97bf13d44fb1a2b3eb5a14a69f75aff1eeb1'
  is: empty
  says: signer 0x8b2a97bf13d44fb1a2b3eb5a14a69f75aff1eeb1 has no code at the block
  for:
  - notes
- id: s2
  code: '0x8033ceb86c71ebbf575ff7015fcb8f1689d90ac1'
  is: empty
  says: signer 0x8033ceb86c71ebbf575ff7015fcb8f1689d90ac1 has no code at the block
  for:
  - notes
- id: s3
  code: '0xdb1671fb7bd1de1ba358b7130bf8e663d8c4ae11'
  is: empty
  says: signer 0xdb1671fb7bd1de1ba358b7130bf8e663d8c4ae11 has no code at the block
  for:
  - notes
- id: s4
  code: '0x97e699de72211383faedde1e00ce5555a1eb0564'
  is: empty
  says: signer 0x97e699de72211383faedde1e00ce5555a1eb0564 has no code at the block
  for:
  - notes
- id: s5
  code: '0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578'
  is: empty
  says: signer 0x04977f55aadf5b24a1d7c5a2bb5bc8988572d578 has no code at the block
  for:
  - notes
- id: release-unsigned
  call: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  data: "0xfb1a408700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bfc000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000eacb1e79425236dacd5df3d0bd3f73e3dc6fb11e00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000967616961746f6b656e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: INSUFFICIENT_SIGNERS
  says: "a release of 1 GAIA is refused without signatures"
  for: [what, evidence-1, justification, notes]
- id: release-anyone
  call: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  data: "0xfb1a408700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bfc000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000eacb1e79425236dacd5df3d0bd3f73e3dc6fb11e00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000967616961746f6b656e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2d28272ebfb04f21a675e9955df09507c6b28b25":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with the stored quorum set to zero, the same release goes through for a stranger: signatures are its only gate"
  for: [what, evidence-1, justification, notes]
- id: eth-unsigned
  call: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  data: "0xd05ad241000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d10000000000000000000000000000000000000000000000000000000000000bfc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: INSUFFICIENT_SIGNERS
  says: "a release of ETH is refused without signatures"
  for: [what, justification, notes]
- id: add-unsigned
  call: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  data: "0xaf94411c000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: INSUFFICIENT_SIGNERS
  says: "a new signer is refused without signatures"
  for: [what, evidence-3, justification, action, notes]
- id: add-anyone
  call: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  data: "0xaf94411c000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2d28272ebfb04f21a675e9955df09507c6b28b25":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with the stored quorum set to zero the same new signer is accepted: the same signatures are its only gate"
  for: [what, evidence-3, justification, action, notes]
- id: sent-in
  tx: "0x177a8e309240e4995d77f7d1247e19b0bf979fa2c946edd871bc30f2498d8966"
  to: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  ok: true
  says: "an account sent 1 GAIA into the bridge, for another chain"
  for: [what, evidence-2, notes]
- id: sent-in-log
  logs: "0xeacb1e79425236dacd5df3d0bd3f73e3dc6fb11e"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008b2a97bf13d44fb1a2b3eb5a14a69f75aff1eeb1", "0x0000000000000000000000002d28272ebfb04f21a675e9955df09507c6b28b25"]
  from: 17292328
  to: 17292328
  count: 1
  has: "0000000000000000000000000000000000000000000000000de0b6b3a7640000"
  says: "the GAIA moved from that account to the bridge"
  for: [evidence-2, notes]
- id: holds-gaia
  call: "0xeacb1e79425236dacd5df3d0bd3f73e3dc6fb11e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2d28272ebfb04f21a675e9955df09507c6b28b25"]
  is: "2000000000000000000"
  says: "the bridge holds 2 GAIA"
  for: [what, evidence-2, notes]
- id: gaia
  call: "0xeacb1e79425236dacd5df3d0bd3f73e3dc6fb11e"
  fn: "symbol()(string)"
  is: GAIA
  says: "the token calls itself GAIA"
  for: [notes]
- id: no-upgrade
  selector: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for: [what, evidence-3, justification, notes, upgradeable]
- id: no-impl
  storage: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty
  for: [what, evidence-3, justification, notes, upgradeable]
- id: no-proxy-admin
  storage: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 admin slot is empty
  for: [what, evidence-3, justification, notes, upgradeable]
- id: no-beacon
  storage: "0x2d28272ebfb04f21a675e9955df09507c6b28b25"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 beacon slot is empty
  for: [what, evidence-3, justification, notes, upgradeable]
- id: search
  ref: https://github.com/ethereum/pq-chain-analysis/blob/3ffbf6d19d27b772e6322f8c17c2b431ddeb24c3/self-replacing-signers/README.md
  says: every function that sends money out or writes storage, and whether it needs signatures
  for: [what, justification, notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews: []
related: []
---

## What happens

This bridge takes tokens in and releases them only on ECDSA signatures of three of its five signers; anyone can send a release. If three signers' accounts take real code, nothing leaves. Only the same signatures can replace a signer, and nothing upgrades the code. It holds 2 GAIA now.

## Evidence

- [Its code](https://etherscan.io/address/0x2d28272ebfb04f21a675e9955df09507c6b28b25#code) refuses a release without signatures, and checks nothing about who sends it.
- [An account sent 1 GAIA in](https://etherscan.io/tx/0x177a8e309240e4995d77f7d1247e19b0bf979fa2c946edd871bc30f2498d8966) for another chain; the bridge holds 2 GAIA.
- [A new signer](https://etherscan.io/address/0x2d28272ebfb04f21a675e9955df09507c6b28b25#code) needs the same signatures, and the code has no upgrade.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and run. 0xbc78a768 and 0xe246cbae take tokens and ETH in for another chain. 0xfb1a4087 releases a token, 0xd05ad241 ETH and 0x1d2e11b9 a list of tokens; each wants at least the stored quorum (3) of compact signatures, recovers each through the ecrecover precompile with all remaining gas, and requires a stored signer (INVALID_SIGNERS). addSigner (0xaf94411c), removeSigner (0xa9ac06d9) and updateQuorum (0x3f63bafd) run the same check. An abstract run of every branch (check `search`) finds no other way out and no other writer of the signers.

Under EIP-8151 a signer with real code recovers to nothing, so three such signers leave two, below three. Whoever waits for a release can't make a signer's code vouch, and no gate limits the release to the signers: unfixed third-party (patterns.md PQ-17; the census on #6053).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Rating: no live admin and no upgrade; the signers' own vote is no update path ("Signers who replace their own keys"; the census on #6053): CRITICAL. What it holds doesn't change that.
- Whose money: by design tokens of whoever sends them in; the one transfer read here came from one of the signers.
- 2 GAIA isn't in `value.usd`: the token has no price here. No ETH is held.
- Ruled out: an ERC-1271 path (no 1626ba7e), and a pause: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: only signatures of the signers themselves change the set, and the signed bridge function takes a call from any sender. Moved from `fixed/` to `triage/`.
- 2026-12-29: INFORMATIONAL to CRITICAL, liveness to funds-locked (the census on #6053, 2026-12-29 02:17): the unknown functions were run and are the bridge's releases, which any account may send; only its own signers replace a signer, and nobody can upgrade it. The questions are answered and the old confirmations removed (#6034).
