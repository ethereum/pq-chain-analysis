---
id: contract-6c9665cc-7702-own-key-only
format: 2
title: Delegated account's signed batches stop if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  code: bytecode
  code_url: https://etherscan.io/address/0x6c9665ccbf12c5885c8f409756bb254573c1574e#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  is: delegation
  target: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  says: the account's code is an EIP-7702 delegation to 0x8058...1994
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: used
  call: '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  fn: nonces(address)(uint256)
  args:
  - '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  is: '1'
  says: the logic's nonces() reads 1 for this account
  for:
  - evidence-2
  - what
- id: own
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xd570ea2f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041412278470c591b1e5b1fa65e6819523d0a16d4dc1557cdaf5c4bb24ae5c8a28d589c914bc14cd6847713600bca73637b75083085b0704edd56a8cac7e1b243bf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01008058318996d99adcfc0370ab2ab3ae45f92e1994'
  is: 0x
  says: an account given the delegation to this logic runs a batch signed by the key at the account address
  for:
  - action
  - evidence-1
  - what
- id: other
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xd570ea2f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419eab883a0eb723782a84354a76f85b217dec7d9250c541257f9a38056a87adbd2fad038c50897d322ad9750349397df81825113f64b28e36141eeb1a2c1bae581c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0xef01008058318996d99adcfc0370ab2ab3ae45f92e1994'
  reverts_with: '0x8baa579f'
  says: the same batch signed by one other key reverts with InvalidSignature()
  for:
  - action
  - evidence-1
  - what
- id: noerc1271
  selector: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: gas
  bytecode: '0x8058318996d99adcfc0370ab2ab3ae45f92e1994'
  has: 5afa
  says: the logic's STATICCALL is preceded by GAS, forwarding all remaining gas
  for:
  - notes
- id: direct
  call: '0x6c9665ccbf12c5885c8f409756bb254573c1574e'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0'
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: a call to execute from 0x...dEaD reverted with Unauthorized()
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-6c9665cc, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to unverified batch logic 0x8058318996d99adcfc0370ab2ab3ae45f92e1994:
    its signed batch runs only when the signature recovers the account''s own address, with no ERC-1271 path, so
    its signed batches stop if it takes that logic as real code. INFORMATIONAL PQ-20, liveness (holds 0 ETH). The
    study counts two more accounts on this logic, unnamed: copy hunt. Refuter agrees; card checked and stamped.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the 7702 delegation to 0x8058...1994; own/other calls show the logic runs only a batch signed by the account's own key; no ERC-1271 selector; fits PQ-20"
  claims: "5eb93325187deb916e46753990a3f5f5d6d2566dcdba356c1dc09d71b2751a5a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "91c7e76b2be43d5fd664f31aadc5204cf3fb43205cf6f5f52e8c547ff919261b"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working under EIP-8151. Run as a test account's logic, it executed a batch signed by that account's key and reverted on one signed by another key. Its signed-batch counter here reads 1.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x8058318996d99adcfc0370ab2ab3ae45f92e1994#code) executed a batch signed by the account's own key and reverted with InvalidSignature for another key.
- The [account](https://etherscan.io/address/0x6c9665ccbf12c5885c8f409756bb254573c1574e) delegates to this logic, has nonce 1, a signed-batch counter of 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator to 0x8058318996d99adcfc0370ab2ab3ae45f92e1994 (unverified, 4,904 bytes). Its selector 0xd570ea2f takes a batch of calls, a nonce and a 65-byte signature: it requires the nonce to equal the stored counter (BadNonce), hashes the batch (digestFor, 0x9943fb6d), recovers the signer through the ecrecover precompile with all remaining gas, and requires the recovered address to equal address(this) (InvalidSignature 0x8baa579f), then raises the counter and runs the calls. execute and executeBatch run only for the account itself (Unauthorized 0x82b42900). There is no ERC-1271 isValidSignature selector and no stored key. Under the delegation placed at test account 0x7e5f...5bdf, a batch to 0x...dEaD at nonce 0 signed by that account's key returned, and the same batch signed by another key reverted with 0x8baa579f; the calldata differs only in the signature. The study counts two more addresses running this code; neither is named here.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 path or another key: the logic has no isValidSignature(bytes32,bytes) selector, and the only signed entry compares the recovered address with address(this).
- Ruled out: a fixed gas amount for the recovery: the one STATICCALL in the logic is preceded by GAS, so it forwards all remaining gas.
- Ruled out: a direct path: execute and executeBatch run for a call from the account itself; a call to execute from 0x...dEaD reverted with Unauthorized (0x82b42900).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
