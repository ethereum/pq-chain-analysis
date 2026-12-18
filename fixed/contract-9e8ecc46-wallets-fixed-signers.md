---
id: contract-9e8ecc46-wallets-fixed-signers
format: 2
title: BitGo-style wallet locks its funds only once all three signers take real code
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
  address: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  code: decompiled
  code_url: code/0x5bd99a1cd5c5368b8ea55f97a20f95d43247af936a3d87c71c023e5f600bc270.sol
  copies: 43
  family: 7bb07ecc7311f6aabe81f327a7535588
  upgradeable: 'no'
value:
  usd: 8
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  has: 80630dcd7a6c146101a75780632079fb9a1461025d5780632da03409146102c057806339125215146103185780637df73e27146103f2578063a0b7967b14610443578063a68a76cc1461046c578063abe3219c146104c1578063f24ccbfe146104ee578063fc0f392d1461054357
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - what
- id: callergate
  bytecode: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  has: 61083733610b26565b1515610842
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  has: 6020810390808403906000865af115
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  has: 81610b26565b15156110e7
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561112057
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe3c4e792d77066a09886e035b3e6c967bab62a36'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xca5268c4336e9cce8389bba785698a48db564256'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0xe3c4e792d77066a09886e035b3e6c967bab62a36'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0xca5268c4336e9cce8389bba785698a48db564256'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0x30b9fe24fa7b1d0dbd7d205a4d560bf624bfca15'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: safe
  call: '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e8ecc46e68c7804e36b6522ba97aef518e3b861'
  is: '4250000000000000'
  says: the wallet holds 0.00425 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-9e8ecc46, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet: a stored signer calls and a different signer''s ECDSA signature
    is recovered; exactly three signers in storage, nothing writes them. Re-rated HIGH to INFORMATIONAL, PQ-17:
    locks only once all three signers have real code. Refuter agreed with no objection (token balances move through
    sendMultiSig with a transfer call; any deposit hook cannot touch the wallet''s storage or funds).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.00425 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x9e8ecc46e68c7804e36b6522ba97aef518e3b861#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code in the 2017 BitGo WalletSimple layout (signers array at slot 0), read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) first pass msg.sender to the isSigner routine and revert otherwise, then recover the second signature by a CALL to precompile 1 forwarding all remaining gas, require the recovered address to pass isSigner and to differ from msg.sender. The signers array holds three addresses at the block; signers(3) reverts. The dispatcher has no function that writes the signers array and no delegatecall or upgrade path. Safe mode is off at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 43 addresses run this code.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no signer setter in the dispatcher.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount; the ETH payout call also forwards all gas.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
