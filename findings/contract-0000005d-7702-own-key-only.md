---
id: contract-0000005d-7702-own-key-only
format: 2
title: Account's batch logic would refuse its own key once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000005d3584925bfe774d112b623469533d1655'
  code: decompiled
  code_url: code/0xc7a64b30e83ae611777673037c1eeafbc7082ed9ba1a467b6ae4f0f668194d36.sol
  copies: 2
  family: '0x8c84db13deb5107e22e88af5b9d7d8df713ccd25100ae59a01f1e8336b3ec54b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep the EIP-7702 delegation, or move funds out first, before this account takes real code that runs this
  logic.
evidence_level: bytecode
checks:
- id: delegated
  code: '0x0000005d3584925bfe774d112b623469533d1655'
  is: delegation
  target: '0x76c81ef8e8ab454ed4d4a730daedcd9fc3986f76'
  says: the account holds an EIP-7702 delegation to the batch logic
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: sent
  nonce: '0x0000005d3584925bfe774d112b623469533d1655'
  min: 206
  says: the account has sent 206 transactions with its own key
  for:
  - whose
- id: self-sig
  bytecode: '0x76c81ef8e8ab454ed4d4a730daedcd9fc3986f76'
  has: 6001600160a01b0381163014610389
  says: the recovered signer is compared with the address the code runs at (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  bytecode: '0x76c81ef8e8ab454ed4d4a730daedcd9fc3986f76'
  has: 3330146101bf57
  says: the unsigned batch runs only when the caller is the account itself (CALLER ADDRESS EQ)
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x76c81ef8e8ab454ed4d4a730daedcd9fc3986f76'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000005d3584925bfe774d112b623469533d1655'
  is: '22276335490500'
  says: the account holds about 0.0000223 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000005d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x0000005d is an account (206 transactions) delegated by EIP-7702 to
    unverified batch logic 0x76c81ef8 that runs calls only on the account''s own signature or a call from the account
    itself, with no ERC-1271 or stored key and all gas forwarded: if the account takes this logic as real code its
    balance (about 0.0000223 ETH plus stETH dust) locks, so PQ-20, INFORMATIONAL, funds-locked; the delegation keeps
    working. Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to 0x76c81ef8 and its ADDRESS-EQ signer check, CALLER==ADDRESS batch and absent isValidSignature all pass on the node; dispatcher has no other execute path."
  claims: "7ee6ce5f558460cca676fb4e6727a1debcfd776c6e7e5994254e6c7ab069ff85"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account delegates to batch logic that compares the recovered signer with its own address. All 6 checks re-ran ok on the node at block 26,438,999."
  claims: "3b73afa7f0bf7bdde85052de81f29f7708ab9028bed2db377f27d7a45476bccf"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (6 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "9522f418c7a8c5b91656d6a7e6384ff6b3e8ab5a0837f990dbe4fc2be370e712"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "caa665f53e9a81134145e615808b6b40b86a36a5789656d5fa0c32c769d7f79c"
related: []
---

## What happens

This account delegates to batch logic that runs calls only when the account calls itself or signs with its own key. An EIP-7702 delegation keeps working. If the account took this logic as real code, its signatures would stop counting and it could not send transactions, locking what it holds.

## Evidence

- The account [delegates](https://etherscan.io/address/0x0000005d3584925bfe774d112b623469533d1655) to [batch logic](https://etherscan.io/address/0x76c81ef8e8ab454ed4d4a730daedcd9fc3986f76#code) that compares the recovered signer with its own address.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x76c81ef8 (unverified). Its signed batch (selector 0x6171d1c9) hashes the calls with the stored nonce, recovers the signer with ecrecover (STATICCALL forwarding all gas, OpenZeppelin tryRecover shape at 0x675) and requires the recovered address to equal ADDRESS (0x348, revert 'Invalid signature'). The unsigned batch (0x3f707e6b) requires CALLER == ADDRESS (0x178, revert 'Invalid authority'). Both then CALL each target with value and data. No stored key, owner or ERC-1271 path exists, so with real code at the account neither path can be authorised: EIP-8151 returns nothing for a signer with real code, and EIP-3607 stops the account from sending the self-call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (bytecode 5afa), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 or second-key path: the logic has no isValidSignature selector, no owner storage, and compares only with ADDRESS or CALLER.
- Ruled out: the two transactions in the last 90 days (0xcd63361c..., 0x148d7b75...) were sent by other accounts to other contracts and recovered nothing at this address; they are not used as evidence.
- Ruled out: other copies: the family has 4 addresses; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 4 -> 2, every account on the delegate at block 26,438,999 (#3670).
