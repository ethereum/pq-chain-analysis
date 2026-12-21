---
id: contract-d511b30b-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer sell tokens by order
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a maker moves its account to real code; it then cannot have token orders filled.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  code: bytecode
  code_url: https://etherscan.io/address/0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f#code
  proxy_of: '0xd50c3fff3b070158f1313bf5d6bd45b3033801c3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5fa3422b1b919bab1b0fd31cc2716a90b86f73a1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have token orders filled before the maker's account takes real code; an ETH order placed by deposit needs
  no signature.
evidence_level: bytecode
checks:
- id: key
  call: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  data: '0x814cdef6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000064000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000174876e7ff'
  is: '0x3968f3ca8ad1c6d7b209c0c89471d0b5e335338da47dadfc2e1b91588bd1f175'
  says: keyOf(maker 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266, WETH, 100, USDC, 10, deadline) gives the order key
    the maker signs
  for:
  - evidence-1
- id: fill-signed-passes
  call: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  data: '0xb6728811000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000064000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004197fe085088e8e48e0ce5a32c6304f70504e04daf5e530abccb6b90968e9d53ba5af971dcd6fe278e3af4c3c05696a6a0c6b99edf6bb54ed1b02ea4506320d78b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '!balance'
  says: 0xb6728811 from 0x2222222222222222222222222222222222222222 with the maker's signature over the key reverts
    with !balance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fill-signed-rejects
  call: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  data: '0xb6728811000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000064000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041fe889436f24e62da386ac29e756b4fa8998219dcdcfcc708bb94a0ba7e6129e70b1fe2783bb214d8206a24e219d7938b45c5950d023289c389ae4ac903fcfcdb1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '!signature'
  says: the same call with that signer's signature over another key reverts with !signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fill-selector
  says: the implementation's runtime code contains PUSH4 0xb6728811
  bytecode: '0xd50c3fff3b070158f1313bf5d6bd45b3033801c3'
  has: 63b6728811
  for:
  - evidence-1
- id: no-1271-impl
  bytecode: '0xd50c3fff3b070158f1313bf5d6bd45b3033801c3'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code does not contain 0x1626ba7e
  for:
  - evidence-2
  - justification
  - what
- id: op-signed-passes
  call: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  data: '0xa5fdd7f6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000064000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000004197fe085088e8e48e0ce5a32c6304f70504e04daf5e530abccb6b90968e9d53ba5af971dcd6fe278e3af4c3c05696a6a0c6b99edf6bb54ed1b02ea4506320d78b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4'
  reverts_with: '!balance'
  says: 0xa5fdd7f6 from the operator for a WETH order with the maker's signature over its key reverts with !balance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op-signed-rejects
  call: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  data: '0xa5fdd7f6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000064000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000041fe889436f24e62da386ac29e756b4fa8998219dcdcfcc708bb94a0ba7e6129e70b1fe2783bb214d8206a24e219d7938b45c5950d023289c389ae4ac903fcfcdb1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4'
  reverts_with: '!signature'
  says: the same call with a signature over another key reverts with !signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth-nosig
  call: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  data: '0xa5fdd7f6000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000041fe889436f24e62da386ac29e756b4fa8998219dcdcfcc708bb94a0ba7e6129e70b1fe2783bb214d8206a24e219d7938b45c5950d023289c389ae4ac903fcfcdb1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4'
  reverts_with: '!balance'
  says: 0xa5fdd7f6 from the operator for an ETH order with a signature over another key reverts with !balance
  for:
  - action
  - what
- id: deposit
  bytecode: '0xd50c3fff3b070158f1313bf5d6bd45b3033801c3'
  has: '6334540829'
  says: the implementation's runtime code contains PUSH4 0x34540829, the selector of depositEth(address,uint256,uint256)
  for:
  - action
- id: impl
  storage: '0xd511b30b4a909cf1f17b6e98f5a2a3ee53864c2f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d50c3fff3b070158f1313bf5d6bd45b3033801c3'
  says: the proxy's EIP-1967 implementation slot holds 0xd50c3fff3b070158f1313bf5d6bd45b3033801c3
  for:
  - what
- id: lib-norecover
  bytecode: '0x87543e2ee90ff3b6899814960f3bbcb6d7078b2d'
  has: 60015afa
  absent: true
  says: the library's runtime code does not contain PUSH1 0x01 GAS STATICCALL
  for:
  - notes
- id: lib-no1271
  bytecode: '0x87543e2ee90ff3b6899814960f3bbcb6d7078b2d'
  has: 1626ba7e
  absent: true
  says: the library's runtime code does not contain 0x1626ba7e
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d511b30b-3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Added row (proxy running 0xd50c3fff3b070158f1313bf5d6bd45b3033801c3), moved to entry-by-own-signature-only
    (PQ-21), INFORMATIONAL candidate on bytecode: token-order fills need the maker''s ECDSA signature, no direct
    way. First author''s not-affected was refuted by the second refuter; the rewritten card''s refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "eb20a4c18856eb637cab56d143411cf87e51d7313095d74b13aa03ac273a4886"
related: []
---

## What happens

This limit-order contract fills a token order only with the maker's ECDSA signature over the order, whether the operator or any other caller fills it. A maker whose account takes real code loses token orders here; an EIP-7702 delegation keeps working, and ETH orders need no signature.

## Evidence

- [Code](https://etherscan.io/address/0xd50c3fff3b070158f1313bf5d6bd45b3033801c3#code): a fill with the maker's signature over the order reaches the balance check; a signature over another order is refused.
- [Code](https://etherscan.io/address/0xd50c3fff3b070158f1313bf5d6bd45b3033801c3#code): the operator's fill also refuses a token order without the maker's signature, and has no ERC-1271 path.

## Reviewer notes

### Mechanism

The proxy runs 0xd50c3fff3b070158f1313bf5d6bd45b3033801c3 (unverified). keyOf (0x814cdef6) hashes maker, sell token, amount, buy token, amount and deadline. The internal routine at 0x0f50 prefixes that key with the EIP-191 signed-message header, recovers a 65-byte signature with all gas, and compares the result with the maker. It is reached from the public fill 0xb6728811 (any caller, jump at 0x0a2d), from the operator fill 0xa5fdd7f6 (caller must be 0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 or the stored owner, jump at 0x138a) and from the read-only helper 0x781dc70a. Both fills revert !signature when the recovered address is not the maker. The operator fill skips the signature for an order selling ETH (0xeeee... sentinel), which the maker funds by calling depositEth itself. Neither the implementation nor the delegate-called library 0x87543e2ee90ff3b6899814960f3bbcb6d7078b2d contains 0x1626ba7e, and the library has no recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for token orders: both fill functions refuse a token order whose signature does not recover the maker; no function that records the caller as a token-order maker was found (depositEth takes ETH only), so this is an entry notice, not a signed shortcut beside a direct call.
- Ruled out: a fixed gas amount: the recovery forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: an earlier draft's removal, which read the helper 0x781dc70a as the only caller of the recovery; the jump target 0x080a is shared by three call sites.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
