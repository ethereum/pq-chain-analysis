---
id: contract-79513c52-wallets-fixed-signers
format: 2
title: Empty BitGo-style wallet would lock once all three signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code still approves by calling the wallet; funds lock only once all three signers
  have real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  code: decompiled
  code_url: code/0x2ee9610dc4b5d29a9ce3981aa26bd19cab34cbe60ee46aed0e256239350093e0.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Send no new funds here; have a signer move anything received to a wallet with replaceable signers before
  the last signer takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  has: 630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c3575b
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - action
- id: callergate
  bytecode: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  has: 6104e633610ad5565b15156104f157600080fd5b
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  has: 6020810390808403906000865af1158015610e07
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  has: 5b600186828585
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  has: 610cfe81610ad5565b1515610d0957600080fd5b
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610d4257600080fd5b
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x8365c63000b5ed2a545d96e1a19e524315847ed7'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x104464276b222a36e5f2834b5b12be3aee28438e'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x75994abb849db112c69a5b90c1029352b718e4c2'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0x8365c63000b5ed2a545d96e1a19e524315847ed7'
  is: empty
  says: signer 0 has no code
  for:
  - notes
- id: c1
  code: '0x104464276b222a36e5f2834b5b12be3aee28438e'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: c2
  code: '0x75994abb849db112c69a5b90c1029352b718e4c2'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: safe
  call: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79513c52a771830fb97b3912e47cde50f0227f53'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: payout
  tx: '0x0a0c3b26cff9e518a56e32eedf8a434e2f1f68a5843f094e90dba2b5f245f94a'
  to: '0x79513c52a771830fb97b3912e47cde50f0227f53'
  ok: true
  says: a signed send from signer 0 on this wallet succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-79513c52, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet: the caller must be a signer and a different signer''s ECDSA signature
    is recovered; a real signed send succeeded 80 days before the block. Re-rated HIGH to INFORMATIONAL, PQ-17:
    locks only once all three signers have real code. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves; it holds no ETH at the block. A signer with real code can still call but no longer co-sign, so funds lock only once all three have real code. An EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x79513c52a771830fb97b3912e47cde50f0227f53#code) requires a signer as caller and recovers a different second signer with ecrecover.
- [A signed send](https://etherscan.io/tx/0x0a0c3b26cff9e518a56e32eedf8a434e2f1f68a5843f094e90dba2b5f245f94a) on this wallet succeeded at block 25,864,021.

## Reviewer notes

### Mechanism

Unverified code in the BitGo WalletSimple layout (signers array at slot 0), read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) pass msg.sender to the isSigner routine at 0x0ad5 and revert unless it is a signer (the JUMPI target 0x04f1 is a JUMPDEST after the revert). They then recover the second signature by a CALL to precompile 1 forwarding all remaining gas, require the recovered address to pass isSigner (target 0x0d09) and to differ from msg.sender (EQ, ISZERO, jump to 0x0d42 past the revert). Every other CALLER use is an event field or the same signer gate (flushForwarderTokens, activateSafeMode, sequence id); none jumps past the recovery. The dispatcher has no function that writes the signers array, and no delegatecall. Three signers at the block; signers(3) reverts. Safe mode is off.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second, different signer's recovered ECDSA signature.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no signer setter or delegatecall in the dispatcher.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
