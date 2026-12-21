---
id: contract-98bc31ea-wallets-fixed-signers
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
  address: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  code: decompiled
  code_url: code/0x0bbbe59db782bfb9a4a3612ddaf398043d0240f4749f25502a0c0fd298d559bc.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the funds to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  has: 80630dcd7a6c146101425780632079fb9a146102095780632da034091461027657806339125215146102d957806373bb0cb5146103c65780637df73e2714610413578063a0b7967b1461046e578063a275425914610499578063a68a76cc1461055c578063abe3219c146105a6578063d258967b146105d5578063ed9989c114610672578063fc0f392d146106b357
  says: the wallet's function list; none replaces a signer or upgrades the code
  for:
  - what
- id: callergate
  bytecode: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  has: 610e65336114b6565b1515610ed9
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  has: 6020810390808403906000865af115
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  has: 816114b6565b15156121b3
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561225557
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: slen
  storage: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  says: signer 0
  for:
  - action
- id: s1
  call: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  says: signer 1
  for:
  - action
- id: s2
  call: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  says: signer 2
  for:
  - action
- id: s3
  call: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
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
- id: safe
  call: '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32'
  is: '17800000'
  says: the wallet holds 17.8 USDT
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
- who: r-98bc31ea, the row's refuter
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

This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 17.8 USDT locks only once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x98bc31ea2bf7283f4e87c15ef28cf3a386dbad32#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code in the 2017 BitGo WalletSimple layout (signers array at slot 0), read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) first pass msg.sender to the isSigner routine and revert otherwise, then recover the second signature by a CALL to precompile 1 forwarding all remaining gas, require the recovered address to pass isSigner and to differ from msg.sender. The signers array holds three addresses at the block; signers(3) reverts. The dispatcher has no function that writes the signers array and no delegatecall or upgrade path. Safe mode is off at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no signer setter in the dispatcher.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount; the ETH payout call also forwards all gas.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
