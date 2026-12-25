---
id: contract-fcdaa9fd-guardian-signatures
format: 2
title: "Early Mayan Circle bridge pays USDC to whom forged Wormhole messages name"
status: confirmed
severity: CRITICAL
justification: "A forged message sends USDC on its way here to anyone; nothing in the contract can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  name:
  project:
  label:
  code: decompiled
  code_url: code/f2a5727f2b9cebcf3a7b1271c2f67195eb490eb4b8c8e25874734a15a9385759.sol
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
impact: funds-loss
action: "Stop transfers through this contract, finish the open ones, and move to one that checks post-quantum signatures."
evidence_level: source
checks:
- id: "core"
  call: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "redirect"
  call: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  data: "0x958c09370000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000f8000000000000000500000000000000000003db4fa65fc943419a5ad590042fd67c9791fd015acf53a54cc823edb8ff81b9ed722e000000000000000000000000bd3fa81b58ba92a82136038b25adec7066af315500000000000000000000000026cafc452a1cf2f0eb56b028f9edc88201fdaed300000000c6fa7af3bedbad3a3d65f36aabc97431b1bbe4c2d2f6e0e47ca60203452f5d61000000000000000000000000fcdaa9fdda483747baf0d0c08796d7a51f2787d500000000000000000000000000000000000000000000000000000000011164d5b20f7494187c8934efcb88b891d8b929d6d9dc47b210d1fa80454a0be77974ae00000000000000000000000000000000000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x98f3c9e6e3face36baad05fe09d375ef1464288b": {"code": "0x5f3560e01c63c0fd8bde146022575f3560e01c639a8a05921460011b5f5260205ff35b6102606100305f396102605ff3000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000175233cdd3dab6c9f3134860c2b2443e80072b0880a3405b2bd87234f024711bc000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000001c07b005b9cd47c82983c45628678e0a695fc1b271bdbd239daf91249ed55c2c7aa000000000000000000000000000000000000000000000000000000000000003e0301000000000003db4f00000005000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"}, "0x0a992d191deec32afe36203ad87d7d289a738f81": {"code": "0x60015f5260205ff3"}}
  is: "0x"
  says: "with Wormhole's and Circle's checks stubbed, redeemWithFee passes for a message that names any recipient"
  for: [what, evidence-1, justification]
- id: "redirect-zero"
  call: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  data: "0x958c09370000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000f8000000000000000500000000000000000003db4fa65fc943419a5ad590042fd67c9791fd015acf53a54cc823edb8ff81b9ed722e000000000000000000000000bd3fa81b58ba92a82136038b25adec7066af315500000000000000000000000026cafc452a1cf2f0eb56b028f9edc88201fdaed300000000c6fa7af3bedbad3a3d65f36aabc97431b1bbe4c2d2f6e0e47ca60203452f5d61000000000000000000000000fcdaa9fdda483747baf0d0c08796d7a51f2787d500000000000000000000000000000000000000000000000000000000011164d5b20f7494187c8934efcb88b891d8b929d6d9dc47b210d1fa80454a0be77974ae00000000000000000000000000000000000000000000000000000000000000000000000000000001010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x98f3c9e6e3face36baad05fe09d375ef1464288b": {"code": "0x5f3560e01c63c0fd8bde146022575f3560e01c639a8a05921460011b5f5260205ff35b6102606100305f396102605ff3000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000175233cdd3dab6c9f3134860c2b2443e80072b0880a3405b2bd87234f024711bc000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000001c07b005b9cd47c82983c45628678e0a695fc1b271bdbd239daf91249ed55c2c7aa000000000000000000000000000000000000000000000000000000000000003e0301000000000003db4f00000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"}, "0x0a992d191deec32afe36203ad87d7d289a738f81": {"code": "0x60015f5260205ff3"}}
  reverts_with: "ERC20: transfer to the zero address"
  says: "with address zero named, the USDC transfer to it fails, so the message sets who is paid"
  for: [what, evidence-1, justification]
- id: "unlockfee-fn"
  selector: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  fn: "unlockFee(bytes)"
  says: "the contract also pays a locked fee on a message"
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
- id: "no-setter"
  selector: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  fn: "setWormhole(address)"
  absent: true
  says: "no function sets another Wormhole address"
  for: [evidence-3, justification, notes]
- id: "no-upgrade"
  selector: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo"
  for: [evidence-3, justification, notes]
- id: "no-upgrade2"
  selector: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall"
  for: [evidence-3, justification, notes]
- id: "pause-fn"
  selector: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  fn: "setPause(bool)"
  says: "the guardian account can pause new transfers"
  for: [evidence-3, notes]
- id: "core-constant"
  bytecode: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  has: "98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the core bridge's address is a constant in the code, so no call can switch the consumer to another verifier"
  for: [what, notes]
- id: "pause-ok"
  call: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc"
  is: "0x"
  says: "the contract's guardian can pause redeems with setPause(true)"
  for: [action, notes]
- id: "pause-no"
  call: "0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x82b42900"
  says: "another account's setPause reverts with the Unauthorized error"
  for: [notes]
- id: "guardian-live"
  nonce: "0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc"
  min: 40
  says: "the guardian account has sent transactions"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the recipient-selection probe and the zero-address revert show a forged message names who is paid, and the pause and core-constant checks settle the consumer-side paths"
  claims: "4622d6e02474f7da5874d2f57c1cdf858076f6a9f23f5ec3733277f0bbef7b76"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled code fixes the Wormhole core, limits admins to registering senders and domains, and pays USDC only on a verified message naming the recipient, so a forged quorum takes the funds."
  claims: "53ad18406f8b8a6130a4707143915741e137da17b4e4727f91435afe346693a2"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-fcdaa9fd-rotate-signer-before-migrating
---

## What happens

This Mayan bridge contract receives users' USDC from other chains, and a Wormhole message tells it whom to pay. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can send every transfer on its way here to itself.

## Evidence

- [redeemWithFee](code/f2a5727f2b9cebcf3a7b1271c2f67195eb490eb4b8c8e25874734a15a9385759.sol) pays the arriving USDC to the recipient in a message Wormhole's core bridge verified; simulated here with that check stubbed.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- [Mayan's guardian account](code/f2a5727f2b9cebcf3a7b1271c2f67195eb490eb4b8c8e25874734a15a9385759.sol) can pause new transfers, but no function changes the Wormhole address, and the contract is not a proxy.

## Reviewer notes

### Mechanism

Decompiled code. redeemWithFee takes Circle's message, Circle's attestation and a Wormhole message. It has the core bridge verify the last, matches the transfer's nonce and domain, receives the USDC from Circle and pays it to the recipient the Wormhole message names. Circle's attestation is public, so only the guardians' signatures protect the recipient. unlockFee and unlockFeeRefined also pay locked fees on such a message. No function changes the core bridge's address and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 24,105 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xfcdaa9fdda483747baf0d0c08796d7a51f2787d5: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: Circle's attestation stopping a forger: it covers the transfer to this contract, not the final recipient.
- Ruled out: a balance-move simulation of the payout: the crafted message's amount is zero, and the nonce and domain bind the rest of the message, so the transfer the zero-address probe shows cannot be replayed with a balance change; the recipient-selection proof stands.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: Mayan's guardian account can pause, set the fee manager and the consistency level, and hand over the role. A pause only stops new transfers. The recipient of USDC already on its way is set by a guardian-signed message, so users can't leave without the forgeable keys. rescueToken moves only what the contract already holds, not USDC on its way. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rated LOW in the first draft, MEDIUM since a simulation showed that a forged message names who gets the arriving USDC.
- 2026-12-25: confirmed by a second reader: the core address is a code constant, the guardian's setPause and its caller gate read at the block, and the guardian account is live; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
