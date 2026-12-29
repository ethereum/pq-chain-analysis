---
id: contract-bf4cfccd-governor-self-renewal
format: 2
title: "A paused Strike vault stays shut for good once three governors take real code"
status: candidate
severity: HIGH
justification: "Only three governors can unpause, renew themselves or upgrade; without them a pause locks users' USDC for good."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbf4cfccd11257e568a936a7867d138f54a43cffa#code
  proxy_of: "0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x643381adf2f9a677539daef42a92cba2b12e17c6"
value:
  usd: 22328
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Have governors sign in replacement keys, or an upgrade, before a third governor's account takes real code."
evidence_level: bytecode
checks:
- id: "impl"
  storage: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000081bb05904e3102b4312f855ccee48904deaa0a7c"
  says: "the proxy runs the code at 0x81bb05904e3102b4312f855ccee48904deaa0a7c"
  for: [proxy_of, upgradeable, notes]
- id: "domain"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])"
  is: ["0x0f", "StrikeFinanceVault", "2", "1", "0xbf4cfccd11257e568a936a7867d138f54a43cffa", "0x0000000000000000000000000000000000000000000000000000000000000000", []]
  says: "the proxy's EIP-712 domain name is StrikeFinanceVault"
  for: [what]
- id: "governors"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "governors()(address[])"
  is: ["0x043a204e4c35382782eb48cc6267a4f8756ea39d", "0x26e2f57a6133908f2317a500428465880be1bd8d", "0x2b0b0ee395e5ec8c9444150e9aaa9d01a925f95b", "0x3e657bf5ee5a8aaea5dd5b8b76ab94f01a0fb5fe", "0xbb54b102933de67a92cb6ad86ef01bdbfe9c6aa5"]
  says: "the vault lists five governors"
  for: [what, evidence-1, notes]
- id: "gov-thr"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "governorThreshold()(uint64)"
  is: 3
  says: "three governor signatures are needed"
  for: [what, evidence-1, justification]
- id: "gov-upgrade-sel"
  selector: "0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23"
  fn: "proposeUpgrade(address,bytes,uint256,uint256,bytes[])"
  says: "the governance module has a proposeUpgrade function"
  for: [action, justification, upgradeable, notes]
- id: "gov-upgrade-gate"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x2aba9a280000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000018401230398000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xf2d0dde600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003"
  says: "an upgrade proposal sent through the vault's governance entry reaches the governor check: one bad signature, three needed"
  for: [justification, action, upgradeable, notes]
- id: "no-direct-up"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x4f1ef286000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x643381adf2f9a677539daef42a92cba2b12e17c6"
  reverts_with: "0x922cb675"
  says: "upgradeToAndCall reverts DirectUpgradeDisabled even from the owner"
  for: [justification, upgradeable, notes]
- id: "owner"
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "owner()(address)"
  is: "0x643381adf2f9a677539daef42a92cba2b12e17c6"
  says: "the vault's owner() is 0x643381adf2f9a677539daef42a92cba2b12e17c6"
  for: [notes, admin]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbf4cfccd11257e568a936a7867d138f54a43cffa"]
  is: "22117577124"
  says: "the vault holds 22,117.58 USDC"
  for: [what, evidence-3, whose]
- id: "dep1"
  tx: "0x88de1b96b31efc258b0626e61b97035b268ebb093282c80a90edaae072841efd"
  to: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  ok: true
  says: "a deposit by 0x2dd6e7c667784e4477e695e788b9ba43f1ca243f succeeded"
  for: [whose]
- id: "dep2"
  tx: "0xa87fbbf659a5dec66ae6be0fea7f61bf8aea0db18640a06d663da32c870f21a8"
  to: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  ok: true
  says: "a deposit by 0x16a533cf32d9961d4d77487b44bdc9b6ae57412f succeeded"
  for: [whose]
- id: rotate-gate
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x2aba9a28000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c4232097e9000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0xf2d0dde600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003"
  says: "a change of the governors themselves needs three governor signatures too"
  for: [what, evidence-1, justification, action, notes]
- id: rotate-sel
  selector: "0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23"
  fn: "proposeRotateRole(uint8,address[],uint64,uint256,uint256,bytes[])"
  says: "the governance module has proposeRotateRole"
  for: [what, evidence-1, notes]
- id: rec-mod
  bytecode: "0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23"
  has: "019060a0016020604051602081039080840390855afa"
  says: "the governance module recovers signatures by a call to address 1"
  for: [what, evidence-1, notes]
- id: no-1271-m
  bytecode: "0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23"
  has: "1626ba7e"
  absent: true
  says: "it holds no ERC-1271 selector, so a governor with real code can't sign another way"
  for: [what, notes]
- id: not-paused
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "isPaused()(bool)"
  is: false
  says: "the vault is not paused at the block"
  for: [notes]
- id: paused-refuses
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x2fab5f5901010101010101010101010101010101010101010101010101010101010101010000000000000000000000007e57000000000000000000000000000000000abc000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  override:
    "0xbf4cfccd11257e568a936a7867d138f54a43cffa":
      stateDiff:
        "0x04aa7c294aef64a6bc5cf9f106cdb6581bffd90f60e8a19d7f608473d2a9a900": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0x1785c681"
  says: "with the pause flag set, a withdrawal is refused before its signatures are read"
  for: [what, evidence-2, justification, notes]
- id: open-reads-signatures
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x2fab5f5901010101010101010101010101010101010101010101010101010101010101010000000000000000000000007e57000000000000000000000000000000000abc000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x79c193d200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003"
  says: "without the pause the same call gets as far as the validators' signatures: three needed"
  for: [evidence-2, notes]
- id: unpause-gate
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  data: "0x3670173a00000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  override:
    "0xbf4cfccd11257e568a936a7867d138f54a43cffa":
      stateDiff:
        "0x04aa7c294aef64a6bc5cf9f106cdb6581bffd90f60e8a19d7f608473d2a9a900": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "0xf2d0dde600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003"
  says: "with the pause flag set, unpause needs three governor signatures"
  for: [what, evidence-2, justification, action, notes]
- id: pause-gate
  call: "0xbf4cfccd11257e568a936a7867d138f54a43cffa"
  fn: "pause(uint256,uint256,bytes[])()"
  args: [999, 99999999999, []]
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x8d8af41000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003"
  says: "three guardians can pause the vault"
  for: [what, evidence-2, justification, notes]
- id: gcode0
  code: "0x043a204e4c35382782eb48cc6267a4f8756ea39d"
  is: empty
  says: "this governor's account has no code at the block"
  for: [notes]
- id: gcode1
  code: "0x26e2f57a6133908f2317a500428465880be1bd8d"
  is: empty
  says: "this governor's account has no code at the block"
  for: [notes]
- id: gcode2
  code: "0x2b0b0ee395e5ec8c9444150e9aaa9d01a925f95b"
  is: empty
  says: "this governor's account has no code at the block"
  for: [notes]
- id: gcode3
  code: "0x3e657bf5ee5a8aaea5dd5b8b76ab94f01a0fb5fe"
  is: empty
  says: "this governor's account has no code at the block"
  for: [notes]
- id: gcode4
  code: "0xbb54b102933de67a92cb6ad86ef01bdbfe9c6aa5"
  is: empty
  says: "this governor's account has no code at the block"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-bf4cfccd-rotate-signer-before-migrating
- contract-bf4cfccd-signer-quorum
---

## What happens

StrikeFinanceVault holds traders' USDC. Three of its five governors must sign to unpause it, to replace a governor or to upgrade it. Three guardians can pause it, and then nobody can withdraw. Once three governors take real code, a pause can't be lifted, and users can't make a governor vouch.

## Evidence

- The [governance module](https://etherscan.io/address/0x62a012bdb4ddeb6b6ac4f48536855493e1c79c23#code) asks for three governor signatures, checked with ecrecover, also to replace the governors themselves.
- With the [vault](https://etherscan.io/address/0xbf4cfccd11257e568a936a7867d138f54a43cffa) paused, a withdrawal is refused, and only three governors can unpause. Three guardians can pause it.
- It holds 22,118 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xbf4cfccd11257e568a936a7867d138f54a43cffa) that traders deposited.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, split from the validators' and guardians' card, contract-bf4cfccd-rotate-signer-before-migrating (the census on #6259). callGovernanceModule (0x2aba9a28) delegate-calls the module 0x62a012bd, whose propose functions, proposeRotateRole and proposeUpgrade among them, need three governor signatures and wait 86,400 seconds. Role 1 is the governors: the set renews itself, with no other key above it. The owner can't upgrade directly (DirectUpgradeDisabled). unpause also needs three governors, while pause needs three guardians; the flag has no expiry. While the vault is open, users don't need a governor: the validators sign withdrawals, and executeLargeWithdrawal takes no signature. So the money waits on the governors only while the vault is paused. Amended text: a governor could vouch, but the users who lose can't make one do so: unfixed third-party.

Rating: an upgrade counts as an update path even when only those same signers can vote for it (AGENTS.md, "Signers who replace their own keys"), so HIGH, not CRITICAL.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- Header facts are those the tool read for contract-bf4cfccd-signer-quorum at the same block.
- Never paused so far: the vault has logged no event of its unpause since its creation, and its pause flag and pause epoch are 0.
- Governors: five accounts without code. None of them is a validator or a guardian.
- Ruled out: another way to unpause: unpause is the only function that clears the flag in the vault's dispatcher.

### History

- 2026-12-29: split from the validators' card for #6259 at block 26,700,000.
- 2026-12-29: the census first read it as INFORMATIONAL, since validators sign withdrawals without the governors. Re-rated to HIGH by the census (severity step 1): a pause closes that exit, and only the governors can lift it (#6259).
