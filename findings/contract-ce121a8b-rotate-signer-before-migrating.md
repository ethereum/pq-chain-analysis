---
id: contract-ce121a8b-rotate-signer-before-migrating
format: 2
title: Payment orders stop verifying once the owner key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payments stop once the owner key's account takes real code; its holder can set a new key by direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  code: bytecode
  code_url: https://etherscan.io/address/0xce121a8ba7cae368cc43ce972c6fa340f5102f10#code
  proxy_of: '0xc9dfef6702fcafde7d6aae08967a0848a5248bdb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2e3a16669c7c83cca72a3e0621c3a8ced5280910'
value:
  usd: 3
  basis: held
activity: {}
impact: liveness
action: Set a new owner key with transferOwnership before moving this key's account to real code, so payment orders
  keep verifying.
evidence_level: executed
checks:
- id: proxy-code
  code: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  is: contract
  bytes: 163
  says: this address holds a 163-byte proxy
  for:
  - notes
- id: proxy-impl-slot
  storage: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c9dfef6702fcafde7d6aae08967a0848a5248bdb'
  says: its implementation slot names the payment code it runs
  for:
  - notes
- id: owner-slot
  storage: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0x0000000000000000000000002e3a16669c7c83cca72a3e0621c3a8ced5280910'
  says: the stored owner the payment check compares against sits in this contract's state
  for:
  - what
- id: owner-live
  call: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  fn: owner()(address)
  args: []
  is: '0x2e3a16669c7c83cca72a3e0621c3a8ced5280910'
  says: the stored owner key is set
  for:
  - notes
- id: owner-key-no-code
  code: '0x2e3a16669c7c83cca72a3e0621c3a8ced5280910'
  is: empty
  says: 'the stored owner is an ordinary key: no code at its account'
  for:
  - action
- id: owner-key-active
  nonce: '0x2e3a16669c7c83cca72a3e0621c3a8ced5280910'
  is: 38
  says: 'the owner key has sent 38 transactions: it is an active key'
  for:
  - notes
- id: payment-tx
  tx: '0xedcca63d41e85f188890baf7cfcba2be1608ea583995b69f3f8ab1d581394d90'
  to: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  ok: true
  says: a real payment reached this contract and succeeded (block 26,438,008)
  for:
  - evidence-1
  - what
- id: payment-event
  logs: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  topic: '0x0cbf87fe886464c6d79f0a1edbf62d510a3d3eeb3c708d23640ad2254965e921'
  topics:
  - '0x0000000000000000000000002e5add4581acd0084edece093eafa714417b28bf'
  from: 26438008
  to: 26438008
  has: 000000000000000000000000bdd212e8683063a625b3485cec4f21a1234c0517
  says: the payment's event at this contract names the payer and the recipient it paid
  for:
  - what
- id: recovers
  bytecode: '0xc9dfef6702fcafde7d6aae08967a0848a5248bdb'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code this contract runs calls the signature-recovery precompile
  for:
  - evidence-2
  - justification
  - what
- id: owner-read
  bytecode: '0xc9dfef6702fcafde7d6aae08967a0848a5248bdb'
  has: 9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300
  says: it reads the stored owner for the comparison
  for:
  - notes
- id: personal-hash
  bytecode: '0xc9dfef6702fcafde7d6aae08967a0848a5248bdb'
  has: 457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signature is over a personal-sign hash of the order
  for:
  - notes
- id: invalid-sig
  bytecode: '0xc9dfef6702fcafde7d6aae08967a0848a5248bdb'
  has: 496e76616c6964207369676e6174757265
  says: 'an order whose signature recovers elsewhere is refused: Invalid signature'
  for:
  - evidence-2
  - what
- id: no-erc1271
  bytecode: '0xc9dfef6702fcafde7d6aae08967a0848a5248bdb'
  has: 1626ba7e
  absent: true
  says: 'the code never asks a signer''s contract: no ERC-1271 fallback'
  for:
  - notes
- id: owner-refused
  call: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  data: '0xa55a71b200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000098993c000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000543e55ed11de943c1be9c37b0000000000000000000000000000000000000000000000000000003cb42ebe410000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000006afce0de646e6e5f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e5add4581acd0084edece093eafa714417b28bf000000000000000000000000000000000000000000000000000000006afceec50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bdd212e8683063a625b3485cec4f21a1234c0517000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000041db558a96e691b139fd2ade273963e5b45e199dc58950f44cb5a68c02b1b59ebf0a2c2b21ed090e5c4a7ba664bb3f73c3f2f6125656735182357c6eb51656a3821c00000000000000000000000000000000000000000000000000000000000000'
  at: 26438007
  override:
    '0xce121a8ba7cae368cc43ce972c6fa340f5102f10':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: 'the real payment''s call, at its parent block, with the stored owner replaced: its own signature is refused,
    so the gate is that comparison'
  for:
  - evidence-2
  - justification
  - what
- id: owner-accepted
  call: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  data: '0xa55a71b200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000098993c000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000543e55ed11de943c1be9c37b0000000000000000000000000000000000000000000000000000003cb42ebe410000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000006afce0de646e6e5f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002e5add4581acd0084edece093eafa714417b28bf000000000000000000000000000000000000000000000000000000006afceec50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bdd212e8683063a625b3485cec4f21a1234c0517000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000027100000000000000000000000000000000000000000000000000000000000000041db558a96e691b139fd2ade273963e5b45e199dc58950f44cb5a68c02b1b59ebf0a2c2b21ed090e5c4a7ba664bb3f73c3f2f6125656735182357c6eb51656a3821c00000000000000000000000000000000000000000000000000000000000000'
  at: 26438007
  override:
    '0xce121a8ba7cae368cc43ce972c6fa340f5102f10':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x0000000000000000000000002e3a16669c7c83cca72a3e0621c3a8ced5280910'
  is: 0x
  says: 'the same call with the stored owner kept succeeds: the refusal above comes from that comparison alone'
  for:
  - evidence-2
  - what
- id: rotate-entry
  selector: '0xc9dfef6702fcafde7d6aae08967a0848a5248bdb'
  fn: transferOwnership(address)
  says: the code has the setter for the stored owner
  for:
  - action
  - evidence-3
  - what
- id: rotate-by-owner
  call: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2e3a16669c7c83cca72a3e0621c3a8ced5280910'
  is: 0x
  says: called by the stored owner, the setter runs
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-other-refused
  call: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: called by anyone else, the setter reverts (the ownable-account error)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: init-closed
  call: '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  data: '0x485cc9550000000000000000000000002e3a16669c7c83cca72a3e0621c3a8ced5280910000000000000000000000000c1d8ddf9769ed5e32931341a20237da9100b7e20'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xf92ee8a9'
  says: the initializer was used at deployment and refuses to run again (the already-initialized error), so nobody
    can reset the stored owner
  for:
  - evidence-3
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  is: 1750000
  says: this address holds 1.75 USDT in remnants
  for:
  - notes
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  is: 1750000
  says: this address holds 1.75 USDC in remnants
  for:
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce121a8ba7cae368cc43ce972c6fa340f5102f10'
  is: 0
  says: this address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ce121a8b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The payment contract in use (unverified 13,506-byte implementation behind this proxy; the copy
    row this card was added from): a payment goes through only when its signature recovers to the stored owner key
    (0x2e3a1666..., an EOA) at one slot - no ERC-1271 selector and no code-size branch on the verify path - so that
    key must be replaced via the owner-gated transferOwnership before its account takes real code; a delegation
    still verifies. The family''s real payment (tx 0xedcca63d, 9.75 USDT) re-ran both ways at its parent block:
    succeeds with the owner slot kept, reverts Invalid signature with the slot replaced, and a slot-override call
    shows the rotate authority follows the same slot, so the action works. The initializer is closed (0xf92ee8a9),
    so nobody can reset the key; the owner-gate is msg.sender-based, so after migrating the holder can still set
    a new key by direct call - the notice is an outage window for signed orders, liveness only. The contract holds
    about 3.50 dollars (1.75 USDT + 1.75 USDC, no ETH) whose ownership could not be established; no sentence rests
    on moving them. PQ-17, INFORMATIONAL (the row was LOW). Refuter agreed with no objections (23 re-run checks);
    reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: the ERC-1967 proxy's implementation slot names the 13,506-byte payment code it runs (re-read), the stored owner sits in this address's state at the namespaced slot and is a live ordinary key (38 transactions), and the observed payment reached this contract and succeeded, with the payment event naming payer and recipient. The deciding probes re-ran clean: the exact payment call at its parent block succeeds with the stored owner kept and reverts Invalid signature with the slot replaced by state override - the comparison is the gate - and the code has no ERC-1271 fallback. transferOwnership is the only other owner writer, owner-gated (any other caller gets the ownable error), and the initializer refuses to run again (0xf92ee8a9), so nobody can reset the key. PQ-17 and INFORMATIONAL fit: payments stop while the key's account has real code; the holder can set a new key by direct call even after migrating, so the impact is an outage window for signed orders, liveness only. The card honestly reports the ~3.50 dollars of token remnants (decimals re-read) with whose unset and no sentence resting on them. The two header-fact failures are the Blockscout outage plus no Sourcify match; Routescan's answer (the proxy is a verified ERC1967Proxy) confirms the proxy fact, the code the payment runs stays unverified bytecode as the card states, and the gate re-runs the facts before merge. No other card covers this address."
  claims: "7e944ca669c7fb59a251079126478cb0a6892e3cd50476fa136e660d46901191"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, GLM"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Parent-block replays settle the gate: the real order succeeds with the owner slot kept, reverts 'Invalid signature' with it replaced; only owner-gated transferOwnership writes the key; path live."
  claims: "e084a89b363e1a96921b6049a51743121be493677c622d058670c3f5228da2a3"
related: []
---

## What happens

A payment processor that executes a signed order only when the signature recovers to the stored owner key. Its observed payment was signed by that key and paid the recipient the order named. When that key's account takes real code, payments stop until its holder sets a new key by direct call.

## Evidence

- The [observed payment](https://etherscan.io/tx/0xedcca63d41e85f188890baf7cfcba2be1608ea583995b69f3f8ab1d581394d90) reached this contract and succeeded.
- The [payment code](https://etherscan.io/address/0xc9dfef6702fcafde7d6aae08967a0848a5248bdb#code) refuses an order whose signature recovers elsewhere: Invalid signature.
- The same [code](https://etherscan.io/address/0xc9dfef6702fcafde7d6aae08967a0848a5248bdb#code) lets only the stored owner replace that key: any other caller is refused.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy: its implementation slot names an unverified 13,506-byte payment contract, and every call runs that code against this address's state. The payment functions decode an order (token, amount, parties, expiry, 65-byte signature), take a reentrancy lock, check the expiry against the block time (Nonce expired), mark the order processed (Payment already processed), hash it the personal-sign way and recover the signature with the precompile. The recovered address is compared with the stored owner read from the namespace slot above; a mismatch reverts Invalid signature. Only then does the payment move: it pulls the fee from the payer by allowance, pays the recipient, and emits this contract's payment event. Re-running the observed payment's exact call at its parent block succeeds with the stored owner kept and reverts Invalid signature with the slot replaced: the comparison is the gate. The stored owner sits in this address's state: an ordinary key with no code that has sent 38 transactions. A new owner is set by transferOwnership(address), which the stored owner alone may call (any other caller is refused with the ownable error). The initializer, the only other code that writes the owner, was used at deployment and refuses to run again. This address holds no ETH and about $3.50 in token remnants (1.75 USDT, 1.75 USDC). This is the proxy of the removed implementation row: the flagged rule runs here, against this address's live state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer whose account has code: the code never asks a signer's contract; the final ERC-1271 selector is absent from its bytecode.
- Ruled out: A second way to set the stored owner: the initializer also writes the owner and is closed (it reverts with InvalidInitialization); the owner-slot constant appears at two sites in the code, the getter the payment check uses and one write that emits the ownership-transferred event behind the owner-gated setter.
- Ruled out: The path already closed: the stored owner is set, has no code and transacts.
- Ruled out: A payment path that skips the signature check: among the dispatched functions, the two payment-shaped ones both flow through the same expiry, replay-mark and signature blocks, and the flagged function's re-run refuses the real order's signature when the stored owner is replaced.
- Ruled out: The removed implementation row's angle: that address was never initialized and holds nothing; this proxy holds the live owner and payment state and took the observed payment, so the finding is this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

### Questions

- The token remnants on this contract (1.75 USDT, 1.75 USDC): whose are they?
