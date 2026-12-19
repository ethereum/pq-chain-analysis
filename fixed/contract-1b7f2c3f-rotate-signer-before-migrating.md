---
id: contract-1b7f2c3f-rotate-signer-before-migrating
format: 2
title: Signed PEPA buybacks stop if the operator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator moves to real code; the owner can name a new operator by a direct call
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  code: bytecode
  code_url: https://etherscan.io/address/0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c55db92cfbae30ebfd05bdae13d0021acc530b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 84
impact: liveness
action: Name a new buyback operator with setBuybackOperator before moving the operator's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with STATICCALL forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: msghash
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  data: '0x6f1e07240000000000000000000000007657444ec7d146e28db582d8fa21a2f3513a9dd7'
  is: '0x741fe0ddfbb0504392f154801770abad7bce4d0faaed6bf138d07ec41d8f284e'
  says: the hook's view gives the message a caller's signature must cover
  for:
  - evidence-1
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x741fe0ddfbb0504392f154801770abad7bce4d0faaed6bf138d07ec41d8f284e000000000000000000000000000000000000000000000000000000000000001b4f997a750aa8ce9d58db21abfca5ffc68439a6d9e4b9e97a065c7f9277b6877721c97f166990b7571c0e3c1daaf82133047f2980eba6b3f3150d96fd8b78ebb91b'
  is: '0x0000000000000000000000002c55db92cfbae30ebfd05bdae13d0021acc530b0'
  says: the signature in the real buyback recovers the operator from that message
  for:
  - evidence-1
- id: signed-ok
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  from: '0x7657444ec7d146e28db582d8fa21a2f3513a9dd7'
  data: '0x3aed1ccd0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414f997a750aa8ce9d58db21abfca5ffc68439a6d9e4b9e97a065c7f9277b6877721c97f166990b7571c0e3c1daaf82133047f2980eba6b3f3150d96fd8b78ebb91b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x295dec0600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: from the caller it was signed for, the signature passes and the call stops only for lack of PEPE
  for:
  - what
- id: other-sender
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x3aed1ccd0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414f997a750aa8ce9d58db21abfca5ffc68439a6d9e4b9e97a065c7f9277b6877721c97f166990b7571c0e3c1daaf82133047f2980eba6b3f3150d96fd8b78ebb91b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xaca9361e'
  says: 'the same signature from another caller is refused (BadOperatorSignature): the caller is part of the signed
    message'
  for:
  - evidence-1
  - what
- id: override-op
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  from: '0x7657444ec7d146e28db582d8fa21a2f3513a9dd7'
  data: '0x3aed1ccd0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414f997a750aa8ce9d58db21abfca5ffc68439a6d9e4b9e97a065c7f9277b6877721c97f166990b7571c0e3c1daaf82133047f2980eba6b3f3150d96fd8b78ebb91b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000bb0101'
  reverts_with: '0xaca9361e'
  says: 'with another operator stored in slot 7 the same signed call is refused: the recovered address is compared
    with the stored operator'
  for:
  - what
- id: operator
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: buybackOperator()(address)
  is: '0x2c55db92cfbae30ebfd05bdae13d0021acc530b0'
  says: the stored buyback operator
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: owner()(address)
  is: '0x2c55db92cfbae30ebfd05bdae13d0021acc530b0'
  says: the owner is the same account as the operator
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0x2c55db92cfbae30ebfd05bdae13d0021acc530b0'
  is: empty
  says: the owner and operator account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x2c55db92cfbae30ebfd05bdae13d0021acc530b0'
  is: 87
  says: the owner and operator account has sent 87 transactions
  for:
  - notes
- id: setop-owner
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  from: '0x2c55db92cfbae30ebfd05bdae13d0021acc530b0'
  data: '0x3cdc32f800000000000000000000000000000000000000000000000000000000000000bb'
  is: 0x
  says: the owner can call setBuybackOperator directly, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setop-other
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x3cdc32f800000000000000000000000000000000000000000000000000000000000000bb'
  reverts_with: '0x118cdaa700000000000000000000000000000000000000000000000000000000000000aa'
  says: anyone else is refused (OwnableUnauthorizedAccount)
  for:
  - evidence-3
- id: setop-write
  bytecode: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  has: 600780547fffffffffffffffffffff0000000000000000000000000000000000000000ffff16620100006001600160a01b038416908102919091179091556040519081527fda71b30e601c489f2d4e2cd7b0edfef96f3dafe7c02409199d51455884cecbd3
  says: setBuybackOperator writes the new address into slot 7 at bit 16 and emits BuybackOperatorSet(address)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tx
  tx: '0xcf3f2179dfb0537a08de9f59a16686cc2252c09bb9915bf6aee409bf84caf94e'
  to: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  ok: true
  says: a signed executeBuyback call to the hook succeeded
  for:
  - evidence-2
- id: pepa-to-caller
  logs: '0xd0ed0d09aa9bb010c36171db9c508e7980754811'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000000000000004444c5dc75cb358380d2e3de08a90'
  - '0x0000000000000000000000007657444ec7d146e28db582d8fa21a2f3513a9dd7'
  from: 26437331
  to: 26437331
  count: 1
  says: in that block the Uniswap v4 pool manager sent PEPA to the signed caller
  for:
  - evidence-2
  - what
- id: enabled
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: buybackEnabled()(bool)
  is: true
  says: buybacks are switched on at the block
  for:
  - what
- id: pepe-bal
  call: '0x6982508145454ce325ddbe47a25d4ec3d2311933'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  is: 0
  says: the hook holds no PEPE
  for:
  - what
- id: pepa-bal
  call: '0xd0ed0d09aa9bb010c36171db9c508e7980754811'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  is: 0
  says: the hook holds no PEPA
  for:
  - notes
- id: nft-bal
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  is: 0
  says: the hook holds no Uniswap v4 position
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  is: 0
  says: the hook holds no ETH
  for:
  - notes
- id: lp
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: lpTokenId()(uint256)
  is: 0
  says: no liquidity position is recorded
  for:
  - notes
- id: nothing
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x3aed1ccd000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x295dec0600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'an unsigned buyback by anyone reverts NothingToBuyBack: there is no PEPE to spend'
  for:
  - what
- id: buytax
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: buyTaxBps()(uint256)
  is: 0
  says: the buy tax is zero
  for:
  - what
- id: selltax
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: sellTaxBps()(uint256)
  is: 0
  says: the sell tax is zero
  for:
  - what
- id: settax-owner
  call: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  from: '0x2c55db92cfbae30ebfd05bdae13d0021acc530b0'
  fn: setTax(uint256,uint256)()
  args:
  - 100
  - 100
  is: 0x
  says: the owner can set the taxes again
  for:
  - what
- id: no1271
  bytecode: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
- id: no1271-legacy
  bytecode: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - notes
- id: no-withdraw
  selector: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: withdraw()
  absent: true
  says: no withdraw()
  for:
  - notes
- id: no-recover20
  selector: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: recoverERC20(address,uint256)
  absent: true
  says: no recoverERC20
  for:
  - notes
- id: withdrawlp
  selector: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: withdrawLP(address)
  says: an owner function moves the liquidity position out
  for:
  - notes
- id: collectfees
  selector: '0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc'
  fn: collectLPFees(address)
  says: an owner function collects the position's fees
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b7f2c3f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified PEPA buyback hook (Uniswap v4): a caller gets the bought PEPA only with an ECDSA signature
    from the stored operator, who is also the owner and can name a new one. Candidate INFORMATIONAL PQ-17 from bytecode,
    dormant: it holds no PEPE and both taxes are 0; owner-raised taxes or PEPE sent to it restart it. The refuter
    agreed.'
- who: "reader-68"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Operator check settled by signed-ok, other-sender and override-op reverts; owner (same EOA) can rotate via setop-owner; dormant state read: enabled, PEPE 0, taxes 0, setTax"
  claims: "71e5fd0d7deacafc450062feb1d4e8f7cf004c5979bc45dbf54adb700c82a1f8"
related: []
---

## What happens

This hook buys PEPA with the PEPE it holds; a caller with the operator's ECDSA signature gets the PEPA. If the operator's account takes real code, signed buys revert; the owner can name a new operator. Dormant: buys are on, but it holds no PEPE and both taxes are zero; the owner can raise them.

## Evidence

- [The code](https://etherscan.io/address/0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc#code) recovers the operator's signature over the hook, the chain and the caller with ECDSA.
- [A real buyback](https://etherscan.io/tx/0xcf3f2179dfb0537a08de9f59a16686cc2252c09bb9915bf6aee409bf84caf94e) by a caller the operator signed for sent the PEPA bought to that caller.
- [The owner](https://etherscan.io/address/0x1b7f2c3fa0f887212130292dfa0e93a5f44bc0cc#readContract), the same account as the operator, can replace the operator.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode, a decompilation used only as a lead. executeBuyback(uint256,bytes) reverts BuybackDisabled unless the flag in slot 7 is set. With an empty signature the PEPE is swapped for PEPA that stays in the hook. With a 65-byte signature it builds keccak(abi.encode(this, chainid, msg.sender)) under the Ethereum signed-message prefix (view 0x6f1e0724 returns it), recovers it through the ecrecover precompile with all gas forwarded, compares it with the operator in slot 7 (bits 16-175) and reverts BadOperatorSignature otherwise; the PEPA bought then goes to msg.sender. setBuybackOperator (owner-only through the Ownable check, reverting OwnableUnauthorizedAccount) writes that slot and emits BuybackOperatorSet. Owner and operator are the same EOA (nonce 87, no code). At the block: buybackEnabled true, PEPE balance zero so any buyback reverts NothingToBuyBack, buy and sell tax 0 bps (setTax owner-only reopens), lpTokenId 0 (position withdrawn). All 74 recoveries of the dossier's trace window came back as the operator, blocks 26437331-26437348.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to address 1 forwarding GAS, so EIP-8151's higher price alone does not break it.
- Ruled out: a direct path for the same act: a call without a signature still buys, but the PEPA stays in the hook; only a signed call sends it to the caller.
- Ruled out: owner exits: withdrawLP and collectLPFees act on the position, and lpTokenId is 0; no common sweep selector (withdraw(), recoverERC20, rescueTokens, withdrawETH) is in the code.
- Ruled out: holdings: PEPE (the only ERC-20 it received), PEPA, the Uniswap v4 position NFT and ETH all read zero at the block.
- Ruled out: replays: the dossier lists a replay of the cited transaction failing with real code at the signer, but the published replay record has no run of it, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
