---
id: contract-7da587ee-wallets-fixed-signers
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
  address: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  code: decompiled
  code_url: code/0x0818486ff902316724ebf2bb5825532d8bc3586a7f6e34711abf4aa38a1205c7.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the ETH to a wallet with replaceable signers before the last of the three signer accounts
  takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  has: 80630dcd7a6c1461011d5780632079fb9a146101e457806339125215146102515780637df73e271461033e578063a0b7967b14610399578063abe3219c146103c4578063fc0f392d146103f357
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - what
- id: callergate
  bytecode: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  has: 6107a933610bfc565b1515610843
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  has: 6020810390808403906000865af115
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  has: 81610bfc565b1515611040
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561110857
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x8fc2b3bc8da4240ef5eb817d535ff90c70e57d9d'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x8c392cddfcbf772cbe593b79002b5506b28bc164'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x7af281b9f79d3ef301b6d4dbfce3c796bf758e80'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: c0
  code: '0x8fc2b3bc8da4240ef5eb817d535ff90c70e57d9d'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0x8c392cddfcbf772cbe593b79002b5506b28bc164'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0x7af281b9f79d3ef301b6d4dbfce3c796bf758e80'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: safe
  call: '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a'
  is: '300000000000000'
  says: the wallet holds 0.0003 ETH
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
- who: r-7da587ee, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet (0.0003 ETH): isSigner(CALLER) plus a second ecrecover, isSigner
    and not-self gate on every path; safe mode only restricts the recipient. Re-rated HIGH to INFORMATIONAL, PQ-17:
    locks only once all three signers have real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 0.0003 ETH locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x7da587ee1bd672cf05ed31a0909b62cbbb278d2a#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code in the 2017 BitGo WalletSimple layout (signers array at slot 0), read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) first pass msg.sender to the isSigner routine and revert otherwise, then recover the second signature by a CALL to precompile 1 forwarding all remaining gas, and require the recovered address to pass isSigner and to differ from msg.sender. The signers array holds three addresses at the block; signers(3) reverts. The only storage writes are the safe-mode flag and the sequence IDs; no signer setter, no DELEGATECALL. Safe mode is off at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no signer setter in the dispatcher.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
