---
id: synthetixbridgeescrow-5fd79d46-fault-proof-blob-opening
format: 2
title: "Synthetix's OP Mainnet escrow pays out all its SNX on a forged withdrawal"
status: confirmed
severity: MEDIUM
justification: "A forged withdrawal empties the escrow; Synthetix's Safe can approve a new bridge, once a safe one is built."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  name: "SynthetixBridgeEscrow"
  project: synthetix
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xeb3107117fead7de89cd14d463d340a2e6917769"
value:
  usd: 3791405
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Build a bridge that also asks for a post-quantum approval, and have the Safe approve it instead of today's."
evidence_level: executed
checks:
- id: respected
  call: "0xbeb5fc579115071764c7423a4f12edde41f106ed"
  fn: "respectedGameType()(uint32)"
  is: 9
  says: "OP Mainnet's portal settles withdrawals on games of type 9"
  for: [what, notes]
- id: vm
  call: "0xbc0962c9ff40e3e0298bb6183de7d5380b2ee867"
  fn: "vm()(address)"
  is: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  says: "the latest of those games ends in this VM"
  for: [what, evidence-1, notes]
- id: game
  call: "0xbc0962c9ff40e3e0298bb6183de7d5380b2ee867"
  fn: "gameType()(uint32)"
  is: 9
  says: "and it is a game of that type"
  for: [notes]
- id: oracle
  call: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  fn: "oracle()(address)"
  is: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  says: "which reads batch data from this oracle"
  for: [what, evidence-1, notes]
- id: opening
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  line: 351
  has: "0x0A, // point evaluation precompile address"
  says: "the oracle keeps a blob value once the KZG precompile accepts its opening"
  for: [what, evidence-1, justification, notes]
- id: held
  call: "0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"]
  is: 32902935708622360340617404
  says: "the escrow holds 32,902,935.71 SNX"
  for: [what, evidence-2, whose, notes]
- id: sender
  source: "0x39ea01a0298c315d149a490e34b59dbf2ec7e48f"
  file: SynthetixBridgeToOptimism.sol
  line: 1699
  has: "require(_messenger.xDomainMessageSender() == counterpart(), \"Only a counterpart bridge can invoke\");"
  says: "the bridge trusts the sender the messenger names"
  for: [what, notes]
- id: pays
  source: "0x39ea01a0298c315d149a490e34b59dbf2ec7e48f"
  file: SynthetixBridgeToOptimism.sol
  line: 2267
  has: "synthetixERC20().transferFrom(synthetixBridgeEscrow(), to, amount);"
  says: "and pays the amount the message names from the escrow"
  for: [what, evidence-2, notes]
- id: payout
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000220000000000000000000000000beb5fc579115071764c7423a4f12edde41f106ed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000144d764ad0b0001000000000100000000000000000000000000000000000000000000000007000000000000000000000000136b1ec699c62b0606854056f02dc7bb80482d6300000000000000000000000039ea01a0298c315d149a490e34b59dbf2ec7e48f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007a12000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044f4f7b41a000000000000000000000000c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c70000000000000000000000000000000000000000001b3777b804b75329fc58bc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c700000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000001b3777b804b75329fc58bc"
  override: {"0xbeb5fc579115071764c7423a4f12edde41f106ed": {"code": "0x60003560e01c63d764ad0b1415603e5736600060003760006000366000347325ace71c97b33cc4729cf772ae268934f7ab5fa15af1603c57600080fd5b005b36600060003760006000366000733fdbe48f21e9509f815c7482ab213c16403cd4145af4503d600060003e3d6000f3", "stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000032": "0x0000000000000000000000004200000000000000000000000000000000000007"}}}
  says: "one forged message takes all of it; the portal is made to deliver it"
  for: [what, evidence-2, justification, notes]
- id: after-switch
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000220000000000000000000000000beb5fc579115071764c7423a4f12edde41f106ed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000144d764ad0b0001000000000100000000000000000000000000000000000000000000000007000000000000000000000000136b1ec699c62b0606854056f02dc7bb80482d6300000000000000000000000039ea01a0298c315d149a490e34b59dbf2ec7e48f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007a12000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000044f4f7b41a000000000000000000000000c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c70000000000000000000000000000000000000000001b3777b804b75329fc58bc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c7c700000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  override: {"0xbeb5fc579115071764c7423a4f12edde41f106ed": {"code": "0x60003560e01c63d764ad0b1415603e5736600060003760006000366000347325ace71c97b33cc4729cf772ae268934f7ab5fa15af1603c57600080fd5b005b36600060003760006000366000733fdbe48f21e9509f815c7482ab213c16403cd4145af4503d600060003e3d6000f3", "stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000032": "0x0000000000000000000000004200000000000000000000000000000000000007"}}, "0x5b1b5fea1b99d83ad479df0c222f0492385381dd": {"stateDiff": {"0x4bcc2acc49477b81b7c56a5cea38a7307c93ead36c657f7cc50b6e02929621e3": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  says: "once the escrow allows the bridge nothing, the same forged message pays nothing"
  for: [evidence-3, justification, action, notes]
- id: owner
  call: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  fn: "owner()(address)"
  is: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  says: "the escrow's owner is Synthetix's Safe"
  for: [justification, action, evidence-3, notes]
- id: safe
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe acts on 4 of 7 signatures"
  for: [evidence-3, notes]
- id: switch-revoke
  call: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  data: "0x38e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f00000000000000000000000039ea01a0298c315d149a490e34b59dbf2ec7e48f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  is: "0x"
  says: "the Safe can take the approval from the bridge in one call"
  for: [justification, action, evidence-3]
- id: switch-approve
  call: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  data: "0x38e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f000000000000000000000000d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"
  from: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  is: "0x"
  says: "and approve another contract in one more"
  for: [justification, action, evidence-3]
- id: switch-other
  call: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  data: "0x38e499cd000000000000000000000000c011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f00000000000000000000000039ea01a0298c315d149a490e34b59dbf2ec7e48f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: project
  source: "0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f"
  file: SynthetixBridgeEscrow.sol
  line: 8
  has: "Synthetix: SynthetixBridgeEscrow.sol"
  says: "the verified source names Synthetix"
  for: [project]
- {"id": "respected-type", "call": "0xbeb5fc579115071764c7423a4f12edde41f106ed", "fn": "respectedGameType()(uint32)", "is": 9, "says": "OP Mainnet's portal settles on games of type 9", "for": ["notes"]}
- {"id": "open-game", "call": "0xbc0962c9ff40e3e0298bb6183de7d5380b2ee867", "fn": "gameType()(uint32)", "is": 9, "says": "a recent game of that type", "for": ["notes"]}
- {"id": "no-proposer", "call": "0xbc0962c9ff40e3e0298bb6183de7d5380b2ee867", "fn": "proposer()(address)", "reverts": true, "says": "it has no proposer role: anyone may post a state", "for": ["notes"]}
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OP game type 9 reads PreimageOracle KZG openings (:351); bridge pays from escrow holding 32.9M SNX (SynthetixBridgeToOptimism.sol:2267); owner Safe 4/7 can revoke and approve"
  claims: "913b805c82c45c9d1d4d7b375fe37ee9d6ff42a95359c6490bd6290abbb070af"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 19 checks hold; new reads show OP Mainnet's portal respects type 9, a recent game is type 9, and that game has no proposer() role, backing the notes"
  claims: "40ec048737786601765dab85c4dd41ae4e3192afcf63b85059387a1504303710"
related:
- preimageoracle-1e1d7353-fault-proof-blob-opening
---

## What happens

This escrow holds 32.9 million SNX for Synthetix's users on OP Mainnet, and Synthetix's bridge pays it out on messages from OP Mainnet. OP Mainnet's disputes trust KZG openings, so a quantum attacker who settles a false state can forge a withdrawal and take it all.

## Evidence

- OP Mainnet's [dispute games](https://etherscan.io/address/0xbc0962c9ff40e3e0298bb6183de7d5380b2ee867#code) read blob data from [an oracle](https://etherscan.io/address/0x1e1d73536a081ef2f355d29794547a9770aeb1e0#code) that trusts a KZG opening.
- Synthetix's [bridge](https://etherscan.io/address/0x39ea01a0298c315d149a490e34b59dbf2ec7e48f#code) pays whatever its messages name from [the escrow](https://etherscan.io/address/0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f), which holds 32,902,935.71 SNX.
- Synthetix's [Safe](https://etherscan.io/address/0xeb3107117fead7de89cd14d463d340a2e6917769) (4 of 7) decides who may spend the escrow. It can approve another contract in one call.

## Reviewer notes

### Mechanism

OP Mainnet's portal settles withdrawals on dispute games of type 9, open to anyone. Their last step reads blob values from the PreimageOracle, which stores a value once precompile 0x0a accepts its KZG opening. With the setup's secret, an opening for any value passes, so a false state can win. The oracle's own card has that step. A settled false state lets anyone deliver any message from OP Mainnet. Synthetix's bridge (0x39ea01a0) checks only that the call comes from the messenger and that the message's sender is its own bridge on OP Mainnet (0x136b1ec6); then it moves the amount named from this escrow, with no cap.

### Checks

- eth_getCode at block 26,700,000: 1,713 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xeb3107117fead7de89cd14d463d340a2e6917769
- Sourcify for 0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f: verified, name SynthetixBridgeEscrow
- value at block 26,700,000: 0.00 ETH + 1 priced token = $3,791,405
- The false state itself was not forged here: the check makes the portal deliver the message, as a settled false state would.
- The value uses the approved SNX price.
- The money is not counted twice: preimageoracle-1e1d7353 counts the portal, lockbox and standard bridge of three chains only.
- Holder rule: Synthetix can fix its own escrow without the chain, so it has its own card (#5394).
- Rated MEDIUM: one Safe can point the escrow at a new bridge and the funds stay recoverable, but the new check has to be built, on both chains.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000, for #5394.
- 2026-12-26: finder: checks added for facts the notes stated without one.
