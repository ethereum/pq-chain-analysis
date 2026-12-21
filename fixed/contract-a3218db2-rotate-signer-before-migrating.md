---
id: contract-a3218db2-rotate-signer-before-migrating
format: 2
title: Purchases stop if the quote signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  code: bytecode
  code_url: https://etherscan.io/address/0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6939f54be6962c79ac5c8de7da3aabf15429ac4d'
value:
  usd: 531
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  fn: getSigner()(address)
  is: '0x3ff89c75ce0251d4cbd1ca8db616d316e76aef3d'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x3ff89c75ce0251d4cbd1ca8db616d316e76aef3d'
  is: empty
  says: the signer key's account has no code yet
  for:
  - notes
- id: owner
  call: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  fn: owner()(address)
  is: '0x6939f54be6962c79ac5c8de7da3aabf15429ac4d'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x6939f54be6962c79ac5c8de7da3aabf15429ac4d'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x6939f54be6962c79ac5c8de7da3aabf15429ac4d'
  min: 3
  says: the owner key has sent transactions
  for:
  - notes
- id: banker
  call: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  fn: getBanker()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no banker is set, so withdraw cannot be called until the owner sets one
  for:
  - notes
- id: prefix
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the quote hash is wrapped in the Ethereum Signed Message prefix before recovery
  for:
  - what
- id: cmp
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 5b6002549091506001600160a01b0380831691161461041a57
  says: the recovered address is compared with the signer stored in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: err
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 496e76616c6964207369676e6174757265206f722076616c7565
  says: a mismatch reverts with 'Invalid signature or value'
  for:
  - evidence-1
- id: ecdsa-err
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'an empty recovery result reverts with ''ECDSA: invalid signature'''
  for:
  - what
- id: staticcall
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 6020604051602081039080840390855afa158015610bda
  says: the call to the precompile forwards all remaining gas
  for:
  - notes
- id: setsigner
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 5b6105346107d2565b600280546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner runs the owner check and overwrites the signer in slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-sel
  selector: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  fn: setSigner(address)
  says: setSigner is in the dispatcher
  for:
  - notes
- id: onlyowner
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 5b6000546001600160a01b0316331461056857
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: banker-only
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 5b6003546001600160a01b031633146106b257
  says: withdraw is callable only by the banker in slot 3, an operator role
  for:
  - whose
- id: destination
  bytecode: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  has: 5b6001600160a01b03821660009081526004602052604090205460ff1661076c57
  says: withdraw pays only to a destination the owner approved
  for:
  - whose
- id: tx
  tx: '0x9101cbda988a8e4d7dee4ba87f81e19559a138d8ba49a47bb4f26f52bb291416'
  to: '0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff'
  ok: true
  says: a purchase with a signed quote succeeded in block 16,119,874
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3218db2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified sale contract: each ETH purchase needs a quote signed by one stored ECDSA signer;
    the live owner replaces it with setSigner. PQ-17 migration notice, INFORMATIONAL (re-rated from LOW), candidate
    on bytecode. Funds are the operator''s (banker-only withdrawal). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase (0x5df82d65) hashes id, deadline, msg.value with the signed-message prefix and reverts unless recovery equals slot 2; owner-only setSigner rewrites it; tx paid 0.00170099 ETH"
  claims: "5ba8ebc2b0b19f277e6749cfb3cc6f5741325441e43c21b6c2bcba9de35c784c"
related: []
---

## What happens

This contract takes ETH payments for purchases, each approved by a quote that one stored signer key signs with ECDSA. If that key's account moves to real code, every purchase is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa3218db2ccbaa4a05ccb2089b0086ee6eedcf9ff#code) compares the address recovered from the quote with the stored signer, else reverts.
- The [owner](https://etherscan.io/address/0x6939f54be6962c79ac5c8de7da3aabf15429ac4d), an account without code, can replace the signer with setSigner.
- A [purchase](https://etherscan.io/tx/0x9101cbda988a8e4d7dee4ba87f81e19559a138d8ba49a47bb4f26f52bb291416) paid 0.0017 ETH against a signed quote.

## Reviewer notes

### Mechanism

purchase(uint256 id, uint256 deadline, bytes sig) is payable. It hashes abi.encode(id, deadline, msg.value), applies the Ethereum Signed Message prefix and recovers the signer with OpenZeppelin's ECDSA (a staticcall to the precompile with all remaining gas). A zero result reverts 'ECDSA: invalid signature'; a result other than the signer in slot 2 reverts 'Invalid signature or value'. It then requires block.timestamp <= deadline and payments[id] == 0, adds msg.value to the balance in slot 1, stores payments[id] and emits an event. setSigner (owner only, slot 0) overwrites slot 2. withdraw(destination, amount) is callable only by the banker in slot 3, only up to the stored balance and only to a destination the owner approved. At the block the signer is 0x3ff8...ef3d (no code), the owner is 0x6939...ac4d (no code, nonce 3) and the banker is unset, so nothing can be withdrawn until the owner sets one. There is no fallback or receive function: purchase is the only way to pay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the recovery reverts on a zero result and the only comparison is with the stored signer (bytecode at 0x3b5 and 0xa55).
- Ruled out: a fixed gas amount: the staticcall to the precompile passes GAS (bytecode at 0xbc8), so nothing breaks under the change with nobody migrating.
- Ruled out: a signature checked later by another party: each quote is checked in the same call that pays, and payments[id] only blocks a second use.
- Ruled out: a direct path: the dispatcher reverts on calldata shorter than 4 bytes and on unknown selectors, so no payment is accepted without a quote.
- Ruled out: an unusable setter: the owner is an account without code at the block, not zero or dead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
