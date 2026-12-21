---
id: contract-39ef04d1-wallets-fixed-signers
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
  address: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  code: decompiled
  code_url: code/0x21538299c97e4bb84fe84b23651d224df99ff799cc30ad7bfa051aa7c22c6c9a.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have two signers move the USDT to a wallet with replaceable signers before the last of the three signer
  accounts takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 00000000000000000000900463ffffffff1680630dcd7a6c146101425780632079fb9a146102095780632da034091461027657806339125215146102d957806373bb0cb5146103c65780637df73e2714610413578063a0b7967b1461046e578063a275425914610499578063a68a76cc1461055c578063abe3219c146105a6578063d258967b146105d5578063ed9989c114610672578063fc0f392d146106b357
  says: the wallet's function list
  for:
  - what
- id: gateeth
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 610d293361137a565b1515610d9d57
  says: sendMultiSig passes msg.sender to the isSigner routine and reverts unless the caller is a signer
  for:
  - evidence-1
  - justification
  - what
- id: gatetok
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 6106d53361137a565b151561074957
  says: sendMultiSigToken does the same caller check
  for:
  - justification
  - what
- id: ecrec
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 6020810390808403906000865af115
  says: the second signature is recovered by a call forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: precomp
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 5b6001868285
  says: the recovery call goes to precompile 1 (ecrecover)
  for:
  - what
- id: issigner
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 6123c7565b90506120038161137a565b1515612077
  says: the recovered address must pass the isSigner check
  for:
  - evidence-1
  - justification
  - what
- id: notself
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415612119
  says: the recovered address must differ from msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: slen
  storage: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three entries
  for:
  - action
  - justification
  - what
- id: s0
  call: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  says: signer 1
  for:
  - action
- id: s1
  call: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  says: signer 2
  for:
  - action
- id: s2
  call: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  says: signer 3
  for:
  - action
- id: s3
  call: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - action
  - what
- id: safe
  call: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  is: 2000000
  says: the wallet holds 2 USDT
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 1626ba7e
  absent: true
  says: the code never asks an signer through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x39ef04d18c51725de822cd325718e3b77f35fefc'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0xe110abb2e909e7e1d2177b59b44f5a465edf062e'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c1
  code: '0xd4e678e050d1840beab60ef7aef54c338f0ec23b'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: c2
  code: '0xeda319933e36ef3dc813842b9da448d353819f9f'
  is: empty
  says: signer 3 has no code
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
- who: r-39ef04d1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style wallet (2 USDT): a signer calls and a different signer''s ECDSA signature
    is recovered; three fixed signers; the four undecoded selectors write and call nothing (traced by the refuter).
    Re-rated HIGH to INFORMATIONAL, PQ-17: locks only once all three have real code. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the submitting signer still passes the caller check (a plain storage lookup; an account with real code sends its own frame transaction) and calls the co-signer''s wallet first in the same transaction, whose code vouches for the second signature; the payout call forwards all remaining gas, so nothing else locks'
related: []
---

## What happens

This wallet pays out when one of its three fixed signers calls it and a second, different signer's ECDSA signature approves. A signer with real code can still call, but its signature no longer recovers; an EIP-7702 delegation keeps working. Its 2 USDT locks once all three signers have real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x39ef04d18c51725de822cd325718e3b77f35fefc#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.

## Reviewer notes

### Mechanism

Unverified code in the BitGo WalletSimple layout (signers array slot 0, safeMode slot 1, sequence ids from slot 2), read from the disassembly. sendMultiSig (0x39125215) and sendMultiSigToken (0x0dcd7a6c) first pass msg.sender to the isSigner routine and revert otherwise, then call the verify routine: it checks the expiry, recovers the signature by a CALL to precompile 1 forwarding all remaining gas, requires the recovered address to pass isSigner ('Could not verify other signature') and to differ from msg.sender, and records the sequence id. The runtime's SSTOREs write only safeMode and the sequence ids; the third SSTORE and the CREATE2 bytes lie in the embedded forwarder code. Four selectors not in public lists (0x73bb0cb5, 0xa2754259, 0xd258967b, 0xed9989c1) contain no CALL and no SSTORE. No delegatecall. signers(3) reverts; safeMode is off.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the same act by a direct call alone: every payout also needs a second signer's recovered ECDSA signature, so the wallet locks once all three signers have real code.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer or upgrade: no runtime SSTORE writes slot 0; no delegatecall.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount.
- Ruled out: signers already with code: all three signer accounts are empty at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
