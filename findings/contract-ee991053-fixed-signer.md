---
id: contract-ee991053-fixed-signer
format: 2
title: Trading bot's signed buys stop if its owner key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed buys fail once the owner's account has real code; the owner is set once and nothing replaces
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee991053c362fe6d40af54117d50130bcb1ac786'
  code: bytecode
  code_url: https://etherscan.io/address/0xee991053c362fe6d40af54117d50130bcb1ac786#code
  proxy_of: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  copies: 168
  family: 57a7e58c5ee0388b1deb9bd62d829aec
  upgradeable: 'no'
  admin: '0x1cf958f46bc155e8e0f911203a2ba16271719ede'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Before moving the owner key to real code, pull the funds with rescue and deploy a new copy under a key that
  can still sign.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xee991053c362fe6d40af54117d50130bcb1ac786'
  has: 73aad30a8204e9662582a0d28a8e3b27684d0af68e5af4
  says: the address is a minimal proxy that delegates every call to the code at 0xaad30a82
  for:
  - what
- id: recover-compare
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 5b86546001600160a01b0390811691160361028157
  says: holderBuy compares the recovered address with the owner in slot 0 and jumps to the revert when they differ
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 638baa579f60e01b
  says: the mismatch reverts with InvalidSignature()
  for:
  - notes
- id: ecrecover
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 60015afa
  says: the signature is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: init-once
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 5b8354926001600160a01b03928385166100bf57
  says: initialize writes the owner to slot 0 only when slot 0 is empty, else reverts with AlreadyInitialized()
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-transfer
  selector: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - what
- id: no-setowner
  selector: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  fn: setOwner(address)
  absent: true
  says: the code has no setOwner function
  for:
  - justification
  - what
- id: swap
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 737a250d5630b4cf539739df2c5dacb4c659f2488d
  says: the buys go through the Uniswap V2 router
  for:
  - what
- id: owner
  call: '0xee991053c362fe6d40af54117d50130bcb1ac786'
  fn: owner()(address)
  is: '0x1cf958f46bc155e8e0f911203a2ba16271719ede'
  says: the owner of this address at the block
  for:
  - evidence-2
- id: owner-code
  code: '0x1cf958f46bc155e8e0f911203a2ba16271719ede'
  is: empty
  says: the owner's account has no code at the block, so it signs today
  for:
  - evidence-2
- id: nonce-slot
  storage: '0xee991053c362fe6d40af54117d50130bcb1ac786'
  slot: '0x1'
  is: 10
  says: 'the signed-buy nonce stands at 10: ten signed buys have gone through'
  for:
  - evidence-2
  - what
- id: signed-tx
  tx: '0x964d96c8d7297624fc3cb1d0ace813210f5f8d4e8f493c064d4f24f5b2fc26b6'
  to: '0xee991053c362fe6d40af54117d50130bcb1ac786'
  ok: true
  says: a holderBuy call to this address succeeded at block 26,408,645
  for:
  - evidence-2
  - what
- id: mevbuy-owner
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 6001600160a01b0316330361038057
  says: mevBuy requires the caller to be the owner, with no signature
  for:
  - what
  - whose
- id: mevsell-owner
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 8316330361059c57
  says: mevSell requires the caller to be the owner, with no signature
  for:
  - what
- id: rescue-owner
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 6001600160a01b0316330361032857
  says: rescue requires the caller to be the owner, with no signature
  for:
  - action
  - what
  - whose
- id: rescue-transfer
  bytecode: '0xaad30a8204e9662582a0d28a8e3b27684d0af68e'
  has: 63a9059cbb
  says: rescue moves a token balance out by transfer (ETH by a plain call)
  for:
  - action
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xee991053c362fe6d40af54117d50130bcb1ac786'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee991053, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified trading-bot clone: signed buys (holderBuy) accept only the owner key, written once at
    setup with no setter, so they fail if the owner''s account moves to real code; the owner still trades and withdraws
    by direct call, so nothing is locked. INFORMATIONAL PQ-17 fixed-signer, candidate from bytecode. Refuter agreed;
    no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show holderBuy compares ecrecover with the set-once owner in slot 0 and spends SELFBALANCE for a recipient; owner, no code, nonce 10 and zero ETH re-read on the node"
  claims: "ce9c5e7dfe977261c2524d1fafc35286c3f61de03fe65ea1cd9ba90134c3232e"
related: []
---

## What happens

This trading bot spends its own ETH to buy a token for a recipient when its owner key signs. The owner is set once; nothing replaces it. If its account moves to real code, signed buys fail; an EIP-7702 delegation keeps working. The owner still trades and withdraws by direct calls. It holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0xaad30a8204e9662582a0d28a8e3b27684d0af68e#code) recovers the signer of a buy with ecrecover and reverts unless it equals the owner stored once at setup.
- The owner [0x1cf9…19ede](https://etherscan.io/address/0x1cf958f46bc155e8e0f911203a2ba16271719ede) has no code; a [signed buy](https://etherscan.io/tx/0x964d96c8d7297624fc3cb1d0ace813210f5f8d4e8f493c064d4f24f5b2fc26b6) is among the ten made.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal proxy (clone) that delegates to unverified code at 0xaad30a82. holderBuy (selector 0xad5c5581, bytecode 0xf2-0x2a5) requires the nonce argument to equal slot 1, hashes address(this), a uint, the token, the recipient and a uint, wraps it in the Ethereum Signed Message prefix, recovers it with the 0x01 precompile (all gas forwarded, 0x86d), and at 0x220-0x233 compares the result with the owner in slot 0, reverting with InvalidSignature() otherwise. It then increments the nonce and swaps up to the given amount of the contract's ETH balance for the token through the Uniswap V2 router (swapExactETHForTokensSupportingFeeOnTransferTokens), the tokens going to the recipient. Slot 0 is written only by initialize (0x91-0xca), which reverts with AlreadyInitialized() when slot 0 is set; the only other SSTORE is the nonce (0x23a). mevBuy (payable), mevSell and rescue each require CALLER == owner and need no signature: rescue sends the whole ETH balance or a token balance to any address.

### Checks

- Header facts: this address alone, at block 26,438,999; 168 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: the code has no call to isValidSignature and no EXTCODESIZE on the signer; its only EXTCODESIZE checks are on the router.
- Ruled out: a direct path for the same act (signed-shortcut-lost): mevBuy buys with the owner's msg.value and keeps the tokens in the contract, and rescue then moves them by transfer; the signed path is a buy sent by the recipient with the contract's ETH, so it is not the same act.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (bytecode 60015afa); the family's replay under EIP-8151 alone succeeds and fails only with code at the signer.
- Ruled out: a replay as evidence: the family's replayed transaction calls another clone (0x185eaadc) with another signer, so it is not cited for this address.
- Ruled out: the 167 other clones of this code run with their own owners and balances; this card covers this address only.
- Ruled out: locked funds: rescue moves ETH and tokens out by a direct owner call, and the contract holds no ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
