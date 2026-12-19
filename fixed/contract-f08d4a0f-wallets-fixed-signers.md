---
id: contract-f08d4a0f-wallets-fixed-signers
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
  address: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  code: bytecode
  code_url: https://etherscan.io/address/0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the USDT to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  has: 630dcd7a6c146101425780632079fb9a146102095780632da034091461027657806339125215146102d957806373bb0cb5146103c65780637df73e2714610413578063a0b7967b1461046e578063a275425914610499578063a68a76cc1461055c578063abe3219c146105a6578063d258967b146105d5578063ed9989c114610672578063fc0f392d146106b357
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - what
- id: callergate
  bytecode: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  has: 610df633611447565b1515610e6a57
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  has: 6020810390808403906000865af115
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  has: 6120d081611447565b151561214457
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614156121e6
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  says: signer 0
  for:
  - action
- id: s1
  call: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  says: signer 1
  for:
  - action
- id: s2
  call: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  says: signer 2
  for:
  - action
- id: s3
  call: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: safe
  call: '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f'
  is: '1000000'
  says: the wallet holds 1 USDT
  for:
  - action
  - what
- id: c0
  code: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  is: empty
  says: signer 0 has no code
  for:
  - action
- id: c1
  code: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  is: empty
  says: signer 2 has no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f08d4a0f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet (1 USDT): the caller must be a signer and a co-signer''s ECDSA
    signature is still required (both caller branches land on the recovery). Re-rated HIGH to INFORMATIONAL, PQ-17:
    locks only once all three signers have real code. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 1 USDT locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xf08d4a0fb74d3b1e62e45a9cbc460bd48f6f763f#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified BitGo WalletSimple-style code (signers array at slot 0), read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) pass msg.sender to isSigner (0x1447) and revert unless it is a signer; the success branches land on JUMPDESTs at 0xe6a and 0x74a and continue into verifyMultiSig (0x1fa4). That routine checks safe mode and expiry, records the sequence id (again only for a signer caller), recovers the signature by a CALL to precompile 1 forwarding all remaining gas, requires the recovered address to pass isSigner (branch to 0x2144) and to differ from msg.sender. No CALLER branch skips the recovery. The other entries are views, flushForwarderTokens (moves forwarder tokens into the wallet), createForwarder and activateSafeMode; none writes the signers array, and there is no DELEGATECALL. Three signers at the block; signers(3) reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no function writes the signers array; no delegatecall.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
