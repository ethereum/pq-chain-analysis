---
id: contract-c8291c06-rotate-signer-before-migrating
format: 2
title: Fills stop verifying once the engine signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the engine signer moves its account to real code, and the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  code: bytecode
  code_url: https://etherscan.io/address/0xc8291c0603c8d06ae3c56be036dedc57c3b57169#code
  proxy_of: '0x33650f7267902b3660e9260d953cc48806daf45f'
  copies: 2
  family: 5988adb8830808934dcfe6942af0d901
  upgradeable: 'yes'
  admin: '0xded76bed9338c130ae602344436802dc592b911e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 271
impact: liveness
action: Call setEngineSigner with a new key before the current engine signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x33650f7267902b3660e9260d953cc48806daf45f'
  has: 6020604051602081039080840390855afa
  says: the code recovers the 65-byte signature with ecrecover (OpenZeppelin ECDSA)
  for:
  - evidence-1
  - what
- id: badsig
  bytecode: '0x33650f7267902b3660e9260d953cc48806daf45f'
  has: 635cd5d233
  says: a recovery that does not give the expected address reverts BadSignature()
  for:
  - evidence-1
  - what
- id: signer
  call: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  fn: engineSigner()(address)
  is: '0xdEd76bed9338C130ae602344436802dC592B911e'
  says: the stored key the fill compares against is 0xdEd76bed
  for:
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  slot: '0x9ec14acf9e6384234dd545230f110088827011555df7a4c4b22f7dfc88709b00'
  is: '0x000000000000000000000000ded76bed9338c130ae602344436802dc592b911e'
  says: the engine signer is held in this address's storage
  for:
  - evidence-2
  - what
- id: fill
  call: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  data: '0xa023068c00000000000000000000000000000000000000000000000000000000000024730000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000047df8f101aef2aa37c1232af02ed7e6ed5ff43470000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000243d5000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000af88d065e77c8cc2239327c5edb3a432268e58313039ca5ba51f6ff92b45da8b66711d4d20bf1dd13691de35ff026507cbc77e4f000000000000000000000000000000000000000000000000000000000001284a0000000000000000000000000000000000000000000000000000000000000208000000000000000000000000000000000000000000000000000000006aec475d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aeca788000000000000000000000000000000000000000000000000000000006aec7d580000000000000000000000000000000000000000000000000001c6bf526340000000000000000000000000001231deb6f5749ef6ce6943a275a1d3e7486f4eae000000000000000000000000fb648b334f9b5492b9523e82d4c4f479b918241900000000000000000000000082af49447d8a07e3bd95bd0d56f35241523fbab100000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000004101d292fd8449aa29f4adc2c8efe1df73a4e867c3e94aa9e224416f89ba9ed31a069154ba077dcb19fed32e8b9f17432e4e2714047c055ac00a9fd6f5c8e2c4d81c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x47df8f101aef2aa37c1232af02ed7e6ed5ff4347'
  at: 26347585
  is: 0x
  says: the real fill calldata passes one block before it was mined
  for:
  - evidence-3
  - what
- id: wrong-signer
  call: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  data: '0xa023068c00000000000000000000000000000000000000000000000000000000000024730000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000047df8f101aef2aa37c1232af02ed7e6ed5ff43470000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000243d5000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000af88d065e77c8cc2239327c5edb3a432268e58313039ca5ba51f6ff92b45da8b66711d4d20bf1dd13691de35ff026507cbc77e4f000000000000000000000000000000000000000000000000000000000001284a0000000000000000000000000000000000000000000000000000000000000208000000000000000000000000000000000000000000000000000000006aec475d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aeca788000000000000000000000000000000000000000000000000000000006aec7d580000000000000000000000000000000000000000000000000001c6bf526340000000000000000000000000001231deb6f5749ef6ce6943a275a1d3e7486f4eae000000000000000000000000fb648b334f9b5492b9523e82d4c4f479b918241900000000000000000000000082af49447d8a07e3bd95bd0d56f35241523fbab100000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000000000000000000000000000000000000000004101d292fd8449aa29f4adc2c8efe1df73a4e867c3e94aa9e224416f89ba9ed31a069154ba077dcb19fed32e8b9f17432e4e2714047c055ac00a9fd6f5c8e2c4d81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x47df8f101aef2aa37c1232af02ed7e6ed5ff4347'
  at: 26347585
  reverts_with: '0x5cd5d233'
  says: the same fill with one byte of the signature changed reverts BadSignature
  for:
  - evidence-3
  - what
- id: rotate-owner
  call: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  data: '0x4a6c356f0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xded76bed9338c130ae602344436802dc592b911e'
  is: 0x
  says: the owner can replace the engine signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-stranger
  call: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  data: '0x4a6c356f0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused by OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc8291c0603c8d06ae3c56be036dedc57c3b57169'
  fn: owner()(address)
  is: '0xdEd76bed9338C130ae602344436802dC592B911e'
  says: the owner that may rotate the key is the engine signer itself
  for:
  - what
- id: owner-live
  nonce: '0xded76bed9338c130ae602344436802dc592b911e'
  min: 1
  says: the owner is a live account that has sent transactions
  for:
  - action
  - what
- id: realfill
  tx: '0x5eac36676d0cdfe7bc8d13c9918abfbfa6958ae17524fd0d4b103913caca85bd'
  to: '0x47dF8f101aEF2Aa37c1232af02ED7E6eD5fF4347'
  ok: true
  says: the fill was mined and succeeded
  for:
  - evidence-3
- id: eoa
  code: '0xded76bed9338c130ae602344436802dc592b911e'
  is: empty
  bytes: 0
  says: the engine signer's account holds no code today
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xc8291c06, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This is a proxy (implementation 0x33650f72, upgradeable) whose fill entries recover one 65-byte
    signature with OpenZeppelin ECDSA and compare it with the engine signer kept at the ERC-7201 slot 0x9ec14acf...b00,
    reverting BadSignature (0x5cd5d233) otherwise; setEngineSigner writes that slot and only the owner (0xdEd76bed,
    nonce 520) can call it. PQ-17, INFORMATIONAL from LOW: only that key must be rotated before its account takes
    real code, and the owner can do it first. The payer''s own authorisation does accept ERC-1271; only the engine
    check is ECDSA-only, which the card states. It is in use: a real fill succeeded at block 26,347,585 and reverts
    BadSignature with one byte changed, and the same calldata reverts QuoteExpired at the pinned block because the
    order carries a deadline. Code unverified, so the card is a candidate at bytecode level. Refuter agreed with
    no objection.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-slot and signer show one stored engine key, ecdsa and badsig show the fill recovers with ecrecover and reverts on a mismatch, and rotate-owner shows the owner replaces it."
  claims: "3b24a41688c8a168afffe61c24e6fd4af2ac2ad03d1349d2267e1b43d2904688"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: behavioral checks re-ran at the block: the real fill passes, a one-byte-changed signature reverts BadSignature, setEngineSigner is owner-only, and the stored signer is a live plain key"
  claims: "3b24a41688c8a168afffe61c24e6fd4af2ac2ad03d1349d2267e1b43d2904688"
related: []
---

## What happens

The contract fills orders, and a fill passes only when a 65-byte signature recovers to the engine signer it keeps in storage. If that key's account takes real code, ecrecover no longer returns it, so fills fail until a new key is set. The owner can install a new key with setEngineSigner first.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc8291c0603c8d06ae3c56be036dedc57c3b57169#code) recovers a fill's signature with ecrecover and reverts BadSignature if it is not the engine signer.
- The engine signer is [0xdEd76bed](https://etherscan.io/address/0xdEd76bed9338C130ae602344436802dC592B911e), an account with no code that also owns the contract; only the owner can replace it.
- A [real fill](https://etherscan.io/tx/0x5eac36676d0cdfe7bc8d13c9918abfbfa6958ae17524fd0d4b103913caca85bd) succeeds with this signature and reverts BadSignature when one byte of it changes.

## Reviewer notes

### Mechanism

The fill entry a023068c takes an order and one 65-byte signature; it checks the signature with OpenZeppelin's ECDSA.tryRecover (ecrecover, s at most n/2) and compares the recovered address with the engine signer, then reverts BadSignature() (0x5cd5d233) when they differ. The other payable fill entry, b1f510b2, and the 357c821d entry reach the same check. The engine signer is the address at the ERC-7201 slot 0x9ec14acf...b00; setEngineSigner(address) writes it after _checkOwner, so only the owner can rotate it. The payer's own authorisation, used when the payer is not the caller, goes through SignatureChecker and does accept ERC-1271; the engine check does not.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the engine signer: the fill calls ECDSA.recover and reverts BadSignature, and an eth_call of the real fill with the engineSigner slot overridden to a contract address still reverts BadSignature.
- Ruled out: the owner key instead of the engine signer: in the same eth_call, overriding the Ownable slot leaves the fill succeeding while overriding the engineSigner slot makes it revert BadSignature.
- Ruled out: which error the change produces: the fill uses ECDSA.recover, which reverts with the library's invalid-signature error when nothing is recovered and with BadSignature when a different address is; the card does not name either.
- Ruled out: a gas amount fixed in the code: the recovery is called with all gas, so the change's higher cost does not break it, and the study's replay of a family transaction also passes under the change.
- Ruled out: the payer's own signature: it is checked with SignatureChecker, which asks a contract signer through ERC-1271; here the payer is an EIP-7702 smart account and that check is not the engine check.
- Ruled out: not in use: 271 calls in the 90 days to the block, and a real fill at block 26,347,586.
- Ruled out: the second address that runs this code: it is its own row, not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
