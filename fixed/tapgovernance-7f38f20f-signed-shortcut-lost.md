---
id: tapgovernance-7f38f20f-signed-shortcut-lost
format: 2
title: TapGovernance holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  name: TapGovernance
  code: bytecode
  code_url: https://etherscan.io/address/0x7f38f20f2c1eca6caab7ece9be35d93692857454#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1f032d4125e1511d162a45fb1c63e5a9694b6b2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell gTTT holders to delegate by calling delegate from their own account once it takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  fn: name()(string)
  args: []
  is: TapGovernance
  says: the token names itself TapGovernance
  for:
  - name
  - what
- id: typehash
  call: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  fn: DELEGATION_TYPEHASH()(bytes32)
  args: []
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: the token signs delegations with the Compound Delegation type hash
  for:
  - what
- id: sel-bysig
  selector: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
- id: sel-delegate
  selector: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  fn: delegate(address)
  says: the code has delegate
  for:
  - evidence-2
- id: recover
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: '6000600182888888'
  says: delegateBySig sets up a call to the ecrecover precompile (address 1) with the digest, v, r and s
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: gas
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: 039080840390855afa
  says: the recovery STATICCALL is given all remaining gas (GAS before STATICCALL)
  for:
  - notes
- id: nonzero
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: 6001600160a01b038116610cb657
  says: after the recovery the code jumps on only when the recovered address is not zero, else it reverts
  for:
  - evidence-1
  - what
- id: nonce
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: 8914610cfc57
  says: the nonce argument must equal the signer's stored nonce, which is incremented
  for:
  - evidence-1
- id: expiry
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: 87421115610d1c57
  says: the call reverts once block.timestamp is past the expiry
  for:
  - evidence-1
- id: to-delegate
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: 610d26818b610f5b56
  says: delegateBySig then jumps to the internal delegate step at 0x0f5b with the recovered signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: 6106a13382610f5b56
  says: delegate(address) jumps to the same internal delegate step with CALLER as the delegator
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  fn: totalSupply()(uint256)
  args: []
  is: '700000000000000000000000'
  says: the supply is 700,000 gTTT
  for:
  - evidence-3
- id: big-holder
  call: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  is: '688563650896290000000000'
  says: 0xe2fa1bde holds 688,563.65 gTTT
  for:
  - evidence-3
- id: big-holder-code
  code: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  is: contract
  says: the largest holder is a contract
  for:
  - evidence-3
- id: owner-balance
  call: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb1f032d4125e1511d162a45fb1c63e5a9694b6b2'
  is: '0'
  says: the owner holds no gTTT
  for:
  - notes
- id: mint-log
  logs: '0x7f38f20f2c1eca6caab7ece9be35d93692857454'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 12310238
  to: 12312237
  count: 1
  has: e2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7
  says: the 700,000 gTTT moved to 0xe2fa1bde at block 12,311,974
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7f38f20f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TapGovernance (gTTT), unverified (bytecode, so a candidate): Compound-style delegateBySig recovers
    the signer through precompile 1 with ECDSA only, no ERC-1271; delegate(address) runs the same internal step
    for the caller. A holder that moves to real code loses only signed delegation. Live: no gate. 700,000 gTTT,
    of which contract 0xe2fa1bde holds 688,563.65. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed (bytecode
    disassembled). No corrections; the author''s question on which contract counts the votes stays open.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned bytecode checks establish live ECDSA delegation and the surviving direct delegate path; balance checks support the holdings, and no duplicate is filed."
  claims: "b92707b2ab2abcf23472e9c99ad60e94ffaa5807fee1edf10f3b246ee010b8f0"
related: []
---

## What happens

TapGovernance (gTTT) lets a holder delegate its votes with an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses only the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x7f38f20f2c1eca6caab7ece9be35d93692857454#code) recovers the signer with ecrecover, checks its nonce and expiry, then moves the signer's votes.
- [delegate](https://etherscan.io/address/0x7f38f20f2c1eca6caab7ece9be35d93692857454#code) moves the caller's votes through the same step, with no signature.
- [One contract](https://etherscan.io/address/0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7) holds 688,563.65 of the 700,000 gTTT.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. delegateBySig(delegatee, nonce, expiry, v, r, s) builds an EIP-712 digest from the Compound domain type hash, the name TapGovernance, the chain id and this address, and the delegation type hash; it calls the ecrecover precompile (address 1) with all remaining gas; it reverts on a zero result ('Comp::delegateBySig: invalid sig'), requires nonce == nonces[signer]++ (slot 6) and block.timestamp <= expiry, then jumps to the internal delegate step at 0x0f5b with the recovered signer. delegate(address) jumps to the same step with CALLER. The step writes delegates[delegator] (slot 3), emits DelegateChanged and moves the delegator's balance as votes. No pause, flag or owner check sits on either path, so the signed path is live at the block. Under EIP-8151 a holder whose account has real code recovers to nothing and the call reverts with 'invalid sig'; the same holder can still call delegate directly. The 700,000 gTTT were minted at deployment (block 12,292,238) and moved at block 12,311,974 to the contract 0xe2fa1bde, which holds 688,563.65 at the block; the owner 0xb1f032d4 holds none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount on the recovery: the only STATICCALL forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a guard that closes the signed path: delegateBySig checks only the recovered signer, its nonce and the expiry before the delegate step.
- Ruled out: a proxy: the tool found no DELEGATECALL and empty proxy slots.

### Questions

- Which contract, if any, counts gTTT votes (getPriorVotes)? The code is unverified and no dependent is recorded, so the reader cannot tell what delegation decides.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
