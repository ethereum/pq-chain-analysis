---
id: contract-a46766ca-7702-own-key-only
format: 2
title: Delegated account's signed calls stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  code: bytecode
  code_url: https://etherscan.io/address/0xa46766caf6d23bbf173720ee6874abc21c7caf4f#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  is: delegation
  target: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  says: the account's code is an EIP-7702 delegation to 0x577a...847f
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  is: 10
  says: the account's nonce is 10
  for:
  - evidence-2
  - whose
- id: counter
  call: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  fn: nestedNonce()(uint256)
  is: '2'
  says: the logic's signed-call counter reads 2 for this account
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  is: '3268508171000'
  says: the account holds 3,268,508,171,000 wei
  for:
  - evidence-2
  - what
  - whose
- id: own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x4ae00041000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041a9cb773d258002a214d16e1e6096db4a01930b6d0b6b8da136c8724ce22657053bd7a25db4d5312c0b9cf04668881ad1cd275f710b08b95e5b975091534de52a1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an account delegating to this logic runs a call relayed from 0x9ccc...b294 and signed by its own key, and
    returns true
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x4ae00041000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041dca5777dc7a59ca36e525d81e2ef5cc0568cea918f11b395fd6bc2087593c2414af33bb9a0c6a623607cd74ece98ccc1f91edccdc74d42599acd6f47e4526a841c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  reverts_with: '0x37e8456b'
  says: the same call signed by one other key reverts with SignatureInvalid()
  for:
  - action
  - evidence-1
  - what
- id: self
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0x4ae00041000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041a9cb773d258002a214d16e1e6096db4a01930b6d0b6b8da136c8724ce22657053bd7a25db4d5312c0b9cf04668881ad1cd275f710b08b95e5b975091534de52a1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef0100577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same call signed by the account's own key, sent by the account itself, returns true
  for:
  - notes
- id: unauth
  call: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  data: '0x4ae00041000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041a9cb773d258002a214d16e1e6096db4a01930b6d0b6b8da136c8724ce22657053bd7a25db4d5312c0b9cf04668881ad1cd275f710b08b95e5b975091534de52a1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: a call to the signed entry from 0x...dEaD reverted with Unauthorized()
  for:
  - notes
- id: relay
  call: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  fn: PROPOSER_MULTICALL()(address)
  is: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  says: the logic names 0x9ccc...b294 as its relay
  for:
  - notes
- id: no1271
  selector: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: gas
  bytecode: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  has: 60015afa
  says: the logic's STATICCALL to the ecrecover precompile (address 1) forwards all remaining gas
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: dispatch
  bytecode: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  has: 5b5f3560e01c80631a59cfd11461006f5780631a912f3e1461006a578063331762e5146100655780634ae0004114610060578063521372551461005b576384b0196e0361000e5761035256
  says: the dispatcher compares six selectors and jumps to STOP for any other
  for:
  - notes
- id: guarded-call
  bytecode: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  has: 337f0000000000000000000000009ccc2f3ecde026230e11a5c8799ac7524f2bb2946001600160a01b03161415806106d2575b6106c45761059e9181019061044f565b9282919242116106b5575f516020610a775f395f51905f525483036106a6576105ec5f928761011f6020966105de898b6040519586948c860198896104a5565b03601f19810183528261017f565b838201516040808401516060948501518251948552861a6020850152908301919091529181019190915281805260809060015afa156106a1575f51306001600160a01b0390911603610692575f928392602083519301915af1
  says: the signed entry gates the sender, recovers the signer and requires it to equal the account before its CALL
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
  pattern: PQ-20
reviews:
- who: r-a46766ca, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account in use (nonce 10, signed-call counter 2) delegating to unverified logic 0x577a5a5a,
    whose row is removed: its only CALL runs after the recovered signer equals the account, whether the account
    itself or the relay the logic names sends it, with no ERC-1271 path. INFORMATIONAL PQ-20, funds-locked: it holds
    ETH. Refuter agrees; card checked and stamped.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, own/other/self overrides and guarded-call bytecode show 7702 logic whose only CALL runs after ecrecover == address(this); no 1271, no TSTORE, so PQ-20 holds"
  claims: "0d7a1df5278cc7a6ea12c828205402d92117719e4235ba9a5010bff12bfdc60a"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == the immutable PROPOSER_MULTICALL or ADDRESS, together with a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "f64acd457ed3c4a4354b96cbe434ed321ee797a3755447b0a1508aabff8ccdab"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (13 ok, 1 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "b77216582d1cccd3b227a68d0dc983df2d262d9ec7e9c522d7cf3284672372b7"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working under EIP-8151. Run as a test account's logic, it executed a call signed by that account's key and reverted on one signed by another key. Its signed-call counter here reads 2, and it holds ETH.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f#code) executed a call signed by the account's own key and reverted with SignatureInvalid for another key.
- The [account](https://etherscan.io/address/0xa46766caf6d23bbf173720ee6874abc21c7caf4f) delegates to this logic, has nonce 10, a signed-call counter of 2 and holds 3,268,508,171,000 wei.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f (unverified). A call to it from 0x...dEaD reverted with Unauthorized (0x82b42900); a call relayed from 0x9ccc...b294, the address the logic names as its relay, and one sent by the account itself both ran. The logic recovers the signer through the ecrecover precompile with all remaining gas and has no ERC-1271 isValidSignature selector. Under the delegation placed at test account 0x7e5f...5bdf, a call to 0x...dEaD signed by that account's key returned true, and the same call signed by another key reverted with SignatureInvalid (0x37e8456b); the calldata differs only in the signature. The logic's signed-call counter reads 2 for this account, and its nonce is 10.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the logic has no isValidSignature(bytes32,bytes) selector, and a signature by another key reverted with SignatureInvalid.
- Ruled out: unused-implementation: this is the delegating account in use (nonce 10, signed-call counter 2), not the logic.
- Ruled out: breaks-by-itself: the logic's STATICCALL to the precompile forwards all remaining gas, and an EIP-7702 delegation keeps recovering, so nothing breaks with nobody migrating.
- Ruled out: direct-path: a call to the signed entry from 0x...dEaD reverted with Unauthorized; the account's own call and the relay's call both carried a signature by the account's key.
- Ruled out: rechecked-later: the signature is checked when the call runs, and the account itself ran a call signed by its own key.
- Ruled out: no-other-value-path: the dispatcher compares six selectors and stops on any other, and the signed entry reaches its CALL only after the sender gate and the test of the recovered address against the account.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the relay 0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 or ADDRESS, together with a signature recovering ADDRESS.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
