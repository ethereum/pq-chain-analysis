---
id: contract-54d5a9df-7702-own-key-only
format: 2
title: Batch-call account's funds lock if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation keeps
  it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54d5a9dfddf49971c8a1b5d2fbecb4e019c6278a'
  code: decompiled
  code_url: code/0x31d681a4c20d9268a48bd6d93a5a8e7071e7adf4917a35b66716caf75e0bf74a.sol
  copies: 11
  family: '0x88b01f8bd8fb90301eb15681b9a2a4c25f760d41320cb4e13545b0aaf18025c0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move the funds out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x54d5a9dfddf49971c8a1b5d2fbecb4e019c6278a'
  is: delegation
  target: '0xecefcc07594bdb97cc80beabddf9d1c2568ef315'
  says: the account's code is an EIP-7702 delegation to the batch-call logic
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dispatch
  bytecode: '0xecefcc07594bdb97cc80beabddf9d1c2568ef315'
  has: 608060405260043610610033575f3560e01c806329113bc8146100375780636171d1c914610087578063affed0e01461009c575b5f5ffd
  says: the dispatcher knows only three selectors and reverts on anything else, including empty calldata
  for:
  - action
  - what
- id: hash
  bytecode: '0xecefcc07594bdb97cc80beabddf9d1c2568ef315'
  has: 5b5f80546040513092916100db91469185918a908a90602001610621565b60405160208183030381529060405280519060200120
  says: the signed batch hashes the stored nonce, ADDRESS, CHAINID and the calls
  for:
  - what
- id: cmp
  bytecode: '0xecefcc07594bdb97cc80beabddf9d1c2568ef315'
  has: 826001600160a01b0316816001600160a01b03161461016757
  says: the recovered address is compared with address(this); a mismatch jumps away from the batch to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0xecefcc07594bdb97cc80beabddf9d1c2568ef315'
  has: 454950373730323a20696e76616c6964207369676e6174757265
  says: 'the revert reason ''EIP7702: invalid signature'' is in the code'
  for:
  - evidence-1
- id: ecall
  bytecode: '0xecefcc07594bdb97cc80beabddf9d1c2568ef315'
  has: 0184905260019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - notes
- id: batchnonce
  call: '0x54d5a9dfddf49971c8a1b5d2fbecb4e019c6278a'
  fn: nonce()(uint256)
  is: '1'
  says: one signed batch has run through this account
  for:
  - what
- id: lasttx
  tx: '0x999ba56bfb029cb6e05a392d4da6de69ff59c792d8ea34aa8f02d5d905ca3127'
  to: '0x54d5a9dfddf49971c8a1b5d2fbecb4e019c6278a'
  ok: true
  says: the account's signed batch at block 26,301,826 succeeded
  for:
  - evidence-3
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x54d5a9dfddf49971c8a1b5d2fbecb4e019c6278a'
  is: '46161722885000'
  says: the account's ETH balance
  for:
  - evidence-2
  - what
- id: replay
  replay: '0x9bac9dbe8cc1d30f6b60ae6acfb9e3a4c109d5c01968d0310097b7f57f537fbf'
  run: eip8151
  ok: true
  says: a signed batch of an account delegated to the same logic still succeeds under EIP-8151
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54d5a9df, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified batch logic 0xecefcc07 that runs batches only on its
    own signature; its 0.000046 ETH would lock if it took the logic as real code. PQ-20 INFORMATIONAL candidate.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the delegate logic runs a batch only when the signature recovers to the account, no 1271, no other path; live delegation. Candidate on bytecode; PQ-20 INFORMATIONAL, funds-locked fits."
  claims: "175750662e7461dfd79d5ea19007b232e4be8c87fb85b007f01a1d78ffec4f10"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: logic reverts 'EIP7702: invalid signature' unless the signer is the account itself, its signed batch ran, EIP-8151 replay succeeded; the open question is not a claim."
  claims: "9c22c52dbcf6645e2c2896f43efb46bae24be81a7c9f878c773bb6daf813b118"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "324767f2fd0e39da62e7fbe72b7c21e14c0341fada55e8b7c4c48f2b548d72cf"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: family is the hash of the account's delegation code (to 0xecefcc07); 11 accounts hold that code there, all read on the node and in the list. Judgment unchanged."
  claims: "56543fed7a878722616449c7d3d8ce21e96d2b5abe55baaca78d4a8800534304"
related: []
---

## What happens

This account runs unverified batch-call logic through an EIP-7702 delegation and is in use. A batch runs only when the signature recovers to the account itself; there is no other key or unsigned path. If the account takes this logic as real code, its signatures stop counting and its funds lock.

## Evidence

- [The logic](https://etherscan.io/address/0xecefcc07594bdb97cc80beabddf9d1c2568ef315#code) reverts with "invalid signature" unless the recovered signer is the account itself.
- [The account](https://etherscan.io/address/0x54d5a9dfddf49971c8a1b5d2fbecb4e019c6278a) delegates to this logic and holds about 0.000046 ETH.
- [Its last batch](https://etherscan.io/tx/0x999ba56bfb029cb6e05a392d4da6de69ff59c792d8ea34aa8f02d5d905ca3127), signed by the account, ran and sent USDC out.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xecefcc07 (unverified, 2,179 bytes). Its dispatcher has three selectors: 0x29113bc8 (returns the constant 0xc1039cc8...), 0x6171d1c9 (the signed batch) and 0xaffed0e0 (the nonce in slot 0); anything else, including empty calldata, reverts. 0x6171d1c9 hashes the nonce, ADDRESS, CHAINID and the calls with keccak256, recovers the signer through STATICCALL to precompile 1 with all gas (GAS), checks length 65, v 27/28, low s and a non-zero signer, then requires the recovered address to equal address(this) ('EIP7702: invalid signature'), bumps the nonce and makes each call; a value of type(uint256).max sends SELFBALANCE. There is no owner, no second key and no ERC-1271 path. Under EIP-8151 a recovery of an account with real code returns nothing, so with this logic as real code no batch can run, and EIP-3607 stops the account's own transactions; a delegation keeps recovering. The batch nonce is 1 at the block: the one batch, tx 0x999ba56b at block 26,301,826, sent 2.21 USDC to 0xc1039cc8.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 accounts delegate to its logic, 0xecefcc07.
- Ruled out: an ERC-1271, owner or unsigned path: the dispatcher has only the signed batch and two views; other calldata reverts (bytecode 0x00-0x36).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 is given GAS (all remaining gas).
- Ruled out: breaking by itself: the family's replayed batch transaction 0x9bac9dbe (another account delegated to the same logic) succeeds under EIP-8151.
- Ruled out: copies: 10 other accounts delegate to the same logic; this card is this account's own.

- Settled: the key holder and the owner of the funds are named neither by the code nor on chain: the one batch sent USDC to 0xc1039cc8..., the address the logic returns from selector 0x29113bc8, as the card says. The header's value.usd is 0, so value.whose stays empty, and the card claims no owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; the key-holder question settled as a scope note (see Checks).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: keyed by the delegate, and `copies` 324 -> 11, the accounts on it at the block (#4933, #4188).
