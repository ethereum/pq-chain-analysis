---
id: contract-3334212a-fixed-signer
format: 2
title: 0x order wallet trusts one signer key that no function can replace
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; nothing in this contract can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3334212a6cd34ea1178b5f36150747767725f44b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer account 0xfda2…71e free of real code for as long as this wallet's 0x orders must still fill.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  has: 60025490915073ffffffffffffffffffffffffffffffffffffffff80831691161415
  says: after the ecrecover call, the recovered address is compared with the value in storage slot 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  has: 7fb0671381
  says: on a match isValidSignature returns 0xb0671381, the 0x v3 legacy wallet magic value
  for:
  - what
- id: signer
  storage: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  slot: '0x2'
  is: '0xfda2a17aec9ce1f4e98a9c232b7e09ebc479b71e'
  says: the trusted signer in slot 2 is 0xfda2…71e
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0xfda2a17aec9ce1f4e98a9c232b7e09ebc479b71e'
  is: empty
  says: the signer account has no code at the block, so it signs today
  for:
  - action
- id: no-signer-store
  bytecode: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  has: '600255'
  absent: true
  says: 'no PUSH1 0x02 SSTORE: nothing writes the signer slot (the four SSTOREs write slots 0x33, 3, 0x32 and the
    slot-4 mapping)'
  for:
  - evidence-1
  - justification
  - what
- id: set-gas-threshold
  bytecode: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  has: '600355'
  says: setGasThreshold writes slot 3, the gas-price cap, not the signer
  for:
  - notes
- id: exchange
  storage: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  slot: '0x0'
  is: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  says: slot 0 holds the 0x v3 Exchange, which the wallet's cancel calls
  for:
  - what
- id: junk-sig
  call: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x1b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  from: '0x000000000000000000000000000000000000dEaD'
  is: '0x00000000'
  says: a signature that does not recover the stored key is refused with 0x00000000
  for:
  - what
- id: gas-guard
  bytecode: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  has: 6301312d004510
  says: the owner modifier requires block.gaslimit < 20,000,000
  for:
  - evidence-2
  - what
- id: owner-gate
  bytecode: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  has: 73fda2a17aec9ce1f4e98a9c232b7e09ebc479b71e33
  says: the owner functions require the caller to be the hard-coded 0xfda2…71e
  for:
  - whose
- id: owner-reverts
  call: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  fn: setGasThreshold(uint256)()
  args:
  - 5
  from: '0xfda2a17aec9ce1f4e98a9c232b7e09ebc479b71e'
  reverts: true
  says: an owner function called by the owner reverts at the block, on the gas-limit guard
  for:
  - evidence-2
  - what
- id: sweep-to-origin
  bytecode: '0x3334212a6cd34ea1178b5f36150747767725f44b'
  has: 63a9059cbb60005232
  says: withdrawTokens transfers the token balance to tx.origin, the owner
  for:
  - whose
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3334212a6cd34ea1178b5f36150747767725f44b'
  is: 1000000000000000
  says: the wallet holds 0.001 WETH
  for:
  - notes
- id: weth-allowance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0x3334212a6cd34ea1178b5f36150747767725f44b'
  - '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  is: 0
  says: the wallet's WETH allowance to 0x's ERC20 proxy is zero, so no WETH order fills
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3334212a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to fixed-signer, PQ-17, INFORMATIONAL, as the author found.
    0x3334212a is an unverified 0x order wallet whose isValidSignature accepts a signature only when ecrecover returns
    the key in slot 2 (0xfda2..71e, no code, 551 transactions), and nothing writes slot 2, so the key cannot be
    replaced (setGasThreshold writes slot 3). Its owner functions all revert at the block because they need a block
    gas limit under 20,000,000. Order signing still works for any unblocked sender, and whether any token allowance
    lets an order fill is the card''s open question, so the path is not shown closed and it stays a candidate. The
    recovery is not a fixed gas amount. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover result with slot 2 (0xfda2\u202671e, codeless) and has no SSTORE to slot 2; owner functions revert at 60M gas limit per the owner-reverts call"
  claims: "ec9136e07a32344552b38f3ebf6771cc6401d9dbb9284cdf7ec917c75b809b65"
related: []
---

## What happens

This 0x order wallet accepts a signature only when ECDSA recovers one key set at deployment; nothing replaces it. If that account takes real code, its orders fail; an EIP-7702 delegation still works. Its owner functions revert at today's block gas limit.

## Evidence

- The [bytecode](https://etherscan.io/address/0x3334212a6cd34ea1178b5f36150747767725f44b#code) compares the recovered address with a stored key, 0xfda2…71e, and no function writes that key.
- Every owner function in the [bytecode](https://etherscan.io/address/0x3334212a6cd34ea1178b5f36150747767725f44b#code) requires a block gas limit under 20,000,000, so the owner can neither withdraw nor change settings.

## Reviewer notes

### Mechanism

Unverified code (solc 0.4 era), read from the disassembly. isValidSignature(bytes32,bytes) (0x1626ba7e) requires a 65-byte signature, tx.gasprice at most slot 3 (10 gwei at the block), and tx.origin not flagged in mapping slot 4; it splits v,r,s (v first), calls the ecrecover precompile forwarding all gas minus 25,710 (not a fixed amount), and returns 0xb0671381 (0x v3's legacy wallet magic value) only when the recovered address equals slot 2, else 0. Slot 2 holds 0xfda2a17aec9ce1f4e98a9c232b7e09ebc479b71e, an account without code at the block. The code has four SSTOREs: slot 0x33 (gas-token refill), mapping slot 4 (tx.origin flags, owner), slot 3 (setGasThreshold, owner) and slot 0x32 (gas-token burn); none writes slot 2, and the code has no DELEGATECALL, so the key cannot be replaced. Slot 0 is the 0x v3 Exchange 0x61935cbd…b7ef, slot 1 WETH. Every owner function (withdraw, withdrawTokens, approve, setGasThreshold, cancel, deposit and unwrap of WETH) checks CALLER == 0xfda2…71e, hard-coded, and block.gaslimit < 20,000,000; the block gas limit is 60,000,000, so they all revert. withdrawTokens sends the whole token balance to tx.origin, withdraw sends ETH to the caller: the holdings are the operator's. At the block the wallet holds 0.001 WETH and its WETH allowance to 0x's ERC20 proxy is 0, so no WETH order can fill.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replaceable signer (the old row's claim): setGasThreshold writes slot 3, a gas-price cap, not the signer in slot 2; no SSTORE writes slot 2.
- Ruled out: an ERC-1271 or second path for a signer with code: isValidSignature has only the ECDSA comparison with slot 2; the wallet cannot pre-sign on the exchange either, since it has no function that calls preSign and its owner functions revert.
- Ruled out: a gas amount fixed in the code: the recovery call forwards all gas minus 25,710 (PUSH2 0x646e GAS SUB CALL), so it pays the new price.
- Ruled out: an upgrade path: the tool reads the address as not upgradeable and the code has no DELEGATECALL.
- Ruled out: copies: the dossier lists none, and no proxies point here.

### Questions

- Does this wallet hold any token other than WETH with a non-zero allowance to 0x's ERC20 proxy 0x95e6f48254609a6ee006f7d493c8e5fb97094cef, so that an order signed by 0xfda2…71e could still fill today? Listing those tokens needs their Approval logs. If none does, the signed path stays dormant unless the block gas limit falls below 20,000,000, which would revive the owner's approve function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
