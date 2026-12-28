---
id: contract-52e26495-guardian-signatures
format: 2
title: "Codex bridge pays USDC out on forgeable Wormhole signatures"
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures release the USDC held here; its admins can change neither the check nor where USDC goes."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  name:
  project:
  label:
  code: decompiled
  code_url: code/8e89d60caae1edceb5745bb89e9e7cbdf6f67580377fbd1aadb418c3641a72b8.sol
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
action: "Send no more USDC here, and use a contract with a post-quantum check."
evidence_level: source
checks:
- id: "core"
  call: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  has: "0x607ec5ef"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "receiveencodedmsg-fn"
  selector: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  fn: "receiveEncodedMsg(bytes)"
  says: "anyone may submit a message"
  for: [evidence-1, notes]
- id: "real-tx"
  tx: "0x13655a42a964751ae4b53151d6b9bbc77b3941a6210123a5e270f7df6efeb629"
  to: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  ok: true
  says: "a real guardian-signed withdrawal passed"
  for: [what, evidence-1, notes]
- id: "real-pay"
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000052e26495c71d1ba2802c7bc5912ab650630028ac"]
  from: 19692146
  to: 19692146
  min: 1
  says: "that withdrawal paid USDC out of the contract"
  for: [what, evidence-1, notes]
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
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x52e26495c71d1ba2802c7bc5912ab650630028ac"]
  is: "170000"
  says: "the contract holds this USDC balance"
  for: [whose]
- id: "no-setter"
  selector: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  fn: "setWormhole(address)"
  absent: true
  says: "no function sets another Wormhole address"
  for: [action, evidence-3, justification, notes]
- id: "no-upgrade"
  selector: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo"
  for: [evidence-3, justification, notes]
- id: "no-upgrade2"
  selector: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall"
  for: [evidence-3, justification, notes]
- id: "admin-sender"
  selector: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  fn: "setRegisteredSender(uint16,bytes32)"
  says: "an admin can register a sender on another chain"
  for: [action, evidence-3, notes]
- id: "admin-domain"
  selector: "0x52e26495c71d1ba2802c7bc5912ab650630028ac"
  fn: "setCCTPDomain(uint16,uint32)"
  says: "an admin can set a Circle domain"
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
  claims: "3b2f39d1672c7757462f8b2c2fbdcfe0f9d877845d89dac0a0f284de33533c9d"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled receiveEncodedMsg has the fixed Wormhole core verify a message and pays USDC; admins can only register senders and domains, and the core takes 13 of 19 guardian ECDSA signatures."
  claims: "36ed230ce77fa6868f5752e09d6fef1d3a4ec5ebed0d1d30d3d84eadac97a85c"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-52e26495-rotate-signer-before-migrating
---

## What happens

This contract pays USDC it holds when a Wormhole message from its other chains asks for a withdrawal. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take the USDC it holds.

## Evidence

- [receiveEncodedMsg](code/8e89d60caae1edceb5745bb89e9e7cbdf6f67580377fbd1aadb418c3641a72b8.sol) has Wormhole's core bridge verify a message, then pays USDC, as in this [transaction](https://etherscan.io/tx/0x13655a42a964751ae4b53151d6b9bbc77b3941a6210123a5e270f7df6efeb629).
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- [Its admins](code/8e89d60caae1edceb5745bb89e9e7cbdf6f67580377fbd1aadb418c3641a72b8.sol) can register senders and domains on other chains, but no function changes the Wormhole address or moves the USDC without a message.

## Reviewer notes

### Mechanism

Decompiled code. receiveEncodedMsg calls the core bridge's parseAndVerifyVM, checks the registered emitter and that the action is a withdrawal, and pays USDC from the balance. The core bridge's address is in storage with no setter, and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 9,923 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x52e26495c71d1ba2802c7bc5912ab650630028ac: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a limit on the amount: the message sets it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: its admins can register senders, token contracts and Circle domains for other chains. None of these functions changes the core bridge's address or pays USDC, and the contract is not a proxy. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
