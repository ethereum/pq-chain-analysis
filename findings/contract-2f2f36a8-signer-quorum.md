---
id: contract-2f2f36a8-signer-quorum
format: 2
title: "Bridge releases users' USDT on two of three validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release the locked tokens; the code is fixed, so validators must move funds to a new one."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4928
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum validator signatures and sign the funds over to it."
evidence_level: executed
checks:
- id: "quorum-bc"
  bytecode: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  has: "60045460099061248b90600561324c565b61249690600a61328f565b6124a09190613632565b82511015"
  says: "the signature count must be at least (validators.length x 5 + 10) / 9 (slot 4 is the validator list)"
  for:
  - what
  - evidence-1
  - justification
- id: "approve-bc"
  bytecode: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  has: "60a01b0381165f9081526005602052604090205490915060ff16801561259d57506001600160a01b0381165f9081526006602052604090205460ff16155b15"
  says: "each recovered address must be a validator not yet counted, else the approval flag is cleared"
  for:
  - evidence-1
- id: "ecrecover-bc"
  bytecode: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the signature is recovered by a STATICCALL to precompile 0x01 with all remaining gas"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "vlen"
  call: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  fn: "getValidatorsLength()(uint256)"
  is: 3
  says: "three validators at the block"
  for:
  - what
  - evidence-1
  - justification
- id: "add-one"
  call: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  fn: "addValidator(bytes[],address,uint256)()"
  args: [["0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b"], "0x000000000000000000000000000000000000dEaD", "100000000000000000000"]
  reverts_with: "quorum not met"
  says: "one signature is below the quorum"
  for:
  - evidence-1
- id: "add-two"
  call: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  fn: "addValidator(bytes[],address,uint256)()"
  args: [["0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b", "0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b"], "0x000000000000000000000000000000000000dEaD", "100000000000000000000"]
  reverts_with: "invalid signatures"
  says: "two signatures meet the quorum; signers that are not validators are rejected"
  for:
  - evidence-1
- id: "remove-two"
  call: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  fn: "removeValidator(bytes[],address,uint256)()"
  args: [["0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b", "0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b"], "0x69270b2d2a2cd2d2dc272b5c723b82e9f698ee7e", "100000000000000000000"]
  reverts_with: "invalid signatures"
  says: "removing a validator is gated by the same validator signatures"
  for:
  - notes
- id: "sel-add"
  selector: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  fn: "addValidator(bytes[],address,uint256)"
  says: "addValidator is in the code"
  for:
  - notes
- id: "sel-remove"
  selector: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  fn: "removeValidator(bytes[],address,uint256)"
  says: "removeValidator is in the code"
  for:
  - notes
- id: "tx"
  tx: "0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f"
  to: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  ok: true
  says: "a real completeTransfer with three validator signatures that paid out to its recipient"
  for:
  - evidence-2
  - what
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"]
  is: 1302473878
  says: "the bridge holds 1,302.47 USDT"
  for:
  - what
  - evidence-3
  - whose
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"]
  is: 1111163272
  says: "the bridge holds 1,111.16 USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "signs-now"
  tx: "0xfb9301c7e38936a4ce41a79bb816ec750c266507f696c7a5148f3c6f72ccba02"
  to: "0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab"
  ok: true
  says: "the validators signed a transfer in December 2026"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the quorum (3 x 5 + 10) / 9 is two of three validators, one signature is refused and two pass, a real transfer paid out, and the validators signed one in December 2026"
  claims: "bff272c5a1715161b0a81697104ddd76f6d6b3a26140108aa98a1df43995ec16"
related:
- contract-2f2f36a8-rotate-signer-before-migrating
---

## What happens

This bridge holds USDT and USDC users locked for transfers. It releases them on ECDSA signatures from two of its three validators. A quantum attacker who derives two keys can sign transfers of all of it to any address.

## Evidence

- [The code](https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab#code) needs signatures from five ninths of the validators, two of three, and recovers each with ecrecover.
- [A transfer](https://etherscan.io/tx/0x79da0bc325af7e17269d77cbdd41df09925a17f6ed484595a542c8b8404efe7f) paid its recipient on validator signatures.
- It holds [1,302 USDT](https://etherscan.io/address/0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab) and 1,111 USDC.

## Reviewer notes

### Mechanism

Unverified. completeTransfer (0x8392e88b), the validator changes, the token settings, fee claims and pauses all take a bytes[] of signatures. The shared check needs (validators x 5 + 10) / 9 signatures, two at the block, recovers each by STATICCALL to address 1 and requires a listed validator not yet counted. No owner and no proxy: two validators' keys run everything. The recipient or its sender submits a transfer. Rated MEDIUM (exposure rubric, step 3): a new bridge must be deployed and the validators must sign the funds over; they still sign, last in December 2026.

### Checks

- eth_getCode at block 26,700,000: 14,311 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x2f2f36a88dd5ff8d53ba2505b2dbc0c153d910ab: not verified
- value at block 26,700,000: 0.00 ETH + 4 priced tokens = $4,928
- Ruled out: one signature being enough: the call fails with 'quorum not met'.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: a new bridge that the validators sign the funds over to).
