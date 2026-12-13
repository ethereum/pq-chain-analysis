---
id: contract-5bcb2211-rotate-signer-before-migrating
format: 2
title: Signed actions stop if this campaign's signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  code: bytecode
  code_url: https://etherscan.io/address/0x5bcb2211f5f7071404206851e00cd308ce6a1799#code
  copies: 2
  family: b752484c6f2ec27d3c770d800c214abf
  upgradeable: 'no'
  admin: '0xbba85d354ce879696c318efe2f0fd97736e6d0d2'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  has: 6020600160805f60015afa
  says: the code calls the ECDSA recovery precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  has: 61350a610b14565b6001600160a01b0316146125825760405163
  says: the recovered address is compared with the stored signer, else the call reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: slot
  bytecode: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  has: 7fe324de090914c0e33bf1b52a97e1a5645f72eca28ce8b824551b86f4fd31c400
  says: the signer is kept in this namespaced storage slot
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  slot: '0xe324de090914c0e33bf1b52a97e1a5645f72eca28ce8b824551b86f4fd31c400'
  is: '0x000000000000000000000000cc78c5df2430689da4c36e53703641374c3d3016'
  says: the stored signer is 0xcc78...3016
  for:
  - notes
- id: signer
  call: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  fn: signer()(address)
  is: '0xcc78c5df2430689da4c36e53703641374c3d3016'
  says: signer() returns the stored key
  for:
  - what
- id: setter
  bytecode: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  has: 5b611160611f31565b
  says: setSigner's body starts with the owner check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-write
  bytecode: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  has: 61119b6120e4565b80546001600160a01b031916
  says: setSigner overwrites the signer slot
  for:
  - notes
- id: setter-sel
  selector: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  fn: setSigner(address)
  says: the code has setSigner(address)
  for:
  - notes
- id: owner-only
  bytecode: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  has: 638b78c6d819543314610d8b576382b42900
  says: the owner check reverts with Unauthorized unless the caller is the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  fn: owner()(address)
  is: '0xbba85d354ce879696c318efe2f0fd97736e6d0d2'
  says: the owner is 0xbba8...d0d2
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xbba85d354ce879696c318efe2f0fd97736e6d0d2'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-live
  nonce: '0xbba85d354ce879696c318efe2f0fd97736e6d0d2'
  is: 7
  says: the owner has sent 7 transactions
  for:
  - notes
- id: asset
  call: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  fn: paymentAssetAddress()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the campaign takes USDC
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  is: 1000189
  says: the contract holds 1.000189 USDC
  for:
  - evidence-2
  - what
  - whose
- id: total-invested
  call: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  fn: totalInvested()(uint256)
  is: 1000189
  says: 1.000189 USDC has been invested in total
  for:
  - evidence-2
  - what
  - whose
- id: owner-invested
  call: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  fn: userInvested(address)(uint256)
  args:
  - '0xbba85d354ce879696c318efe2f0fd97736e6d0d2'
  is: 1000189
  says: all of it was invested by the owner
  for:
  - evidence-2
  - what
  - whose
- id: invest-tx
  tx: '0x5d6f0b7c6349fd0001344bd6997b84b487135daa8f2aeb1ad97e6d25c8d53b33'
  to: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  ok: true
  says: the owner's signed investment succeeded
  for:
  - evidence-2
- id: window
  call: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  from: '0xbba85d354ce879696c318efe2f0fd97736e6d0d2'
  data: '0x69ea07de00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000bba85d354ce879696c318efe2f0fd97736e6d0d200000000000000000000000000000000000000000000000000000000000f42fd000000000000000000000000000000000000000000000000000000000000001c824cac29673c6838e2861ab09c7ef949224a1b83359df922172585d50037fbe000a07d569f07b2616f9d53043903709adb78ee655b76a3085d8c18ddc657049b000000000000000000000000000000000000000000000000000000000000002466386265616239392d356133352d346637642d393861372d63656461613237663730353700000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x1ee1d8f9'
  says: resending the owner's investment now reverts with the window error, not InvalidSignature
  for:
  - what
- id: phase-tx
  tx: '0xd47438a19b4ce97cda3acb2e7f54500caa072afe23e628187be08d27083ae0ff'
  to: '0x5bcb2211f5f7071404206851e00cd308ce6a1799'
  ok: true
  says: the owner changed the campaign phase on 2026-09-02
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5bcb2211, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the campaign contract accepts
    signed actions only when ECDSA recovers its stored signer (no code, no ERC-1271 path); the live owner replaces
    it with setSigner. Investing has closed, but other signed functions still reach the signature check. Holds 1.000189
    USDC, the owner''s own investment. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: signed actions need ECDSA to recover the stored signer with no ERC-1271 path, and the live owner replaces it with setSigner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "27ddc6a7cde5d30916ddb1da6039f6d7fcf34997566373d0f5b27e0888c7e12e"
related: []
---

## What happens

This USDC campaign accepts a signature only if ECDSA recovers its stored signer key. If that account moves to real code, signed actions revert until the owner sets a new key; an EIP-7702 delegation still works. Its investment window has passed; it holds 1.000189 USDC, all the owner's.

## Evidence

- The [deployed code](https://etherscan.io/address/0x5bcb2211f5f7071404206851e00cd308ce6a1799#code) reverts with InvalidSignature unless the recovered address equals the stored signer; setSigner (owner only) replaces it.
- The [owner's own investment](https://etherscan.io/tx/0x5d6f0b7c6349fd0001344bd6997b84b487135daa8f2aeb1ad97e6d25c8d53b33) of 1.000189 USDC is the only one: total invested equals the owner's share and the USDC held.

## Reviewer notes

### Mechanism

Unverified code (Solady-style Ownable and ECDSA). The recovery helper at 0x3b22 calls the precompile with all remaining gas (PUSH1 0x20 PUSH1 0x01 PUSH1 0x80 PUSH0 PUSH1 0x01 GAS STATICCALL) and reverts InvalidSignature (0x8baa579f) when nothing returns. Its one caller (0x34ed, reached from three signed paths) compares the result with the value read by 0x0b14, which loads the namespaced slot 0xe324de09...c400, the same slot signer() returns (0xcc78...3016, an account without code). setSigner (body at 0x1158) first runs the Solady owner check (slot not(0x8b78c6d8), Unauthorized 0x82b42900), rejects the zero address, writes the slot and emits SignerUpdated. The owner is 0xbba8...d0d2, an account without code that has sent 7 transactions. Signed entry points (from the decompiler, a lead): invest 0x69ea07de and functions gated by later campaign phases (0x827d1725, 0x6017f0c2, 0xb0c0cc40, 0xc37a159d); the owner moves the phase with 0xa24b7c1e, which it last did on 2026-09-02. At the block, resending the owner's own investment reverts with 0x1ee1d8f9 before the signature check: the subscription start 0x6a9841b7 (2026-09-02) plus the 50-day period ended on 2026-10-22.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the code holds no isValidSignature selector (0x1626ba7e) and the helper only calls the precompile.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so the higher price alone breaks nothing.
- Ruled out: a path closed for good: the owner is a live account that changes the campaign phase (0xa24b7c1e, sent 2026-09-02), and later phases have their own signed functions, so the signer still matters after the investment window.
- Ruled out: a proxy: the tool read no proxy, and the signer and owner sit in this address's own storage.
- Ruled out: the other address with this code: not in the dossier, so not checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
