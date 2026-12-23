---
id: contract-8d6695f3-signed-shortcut-lost
format: 2
title: Token subscriptions stop for subscribers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a subscriber moves to real code; the subscriber can already stop the pull by revoking
  its allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  code: bytecode
  code_url: https://etherscan.io/address/0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pay the publisher directly once a subscriber's account takes real code; an EIP-7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: to
  call: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: requiredToAddress()(address)
  is: '0xe87529a6123a74320e13a6dabf3606630683c029'
  says: every pull pays the fixed publisher 0xe875...c029
  for:
  - evidence-2
  - what
- id: period
  call: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: requiredPeriodSeconds()(uint256)
  is: 30
  says: the period between pulls is 30 seconds
  for:
  - evidence-2
  - what
- id: pull
  bytecode: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  has: 23b872dd
  says: the code calls the token's transferFrom to move the subscriber's tokens
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: msg
  bytecode: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  has: 496e76616c6964205369676e6174757265
  says: the code holds the revert reason Invalid Signature
  for:
  - evidence-1
- id: signer
  call: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: getSubscriptionSigner(bytes32,bytes)(address)
  args:
  - '0x94959f3b51a3a8be779769bc86a5a9925e33a737ffac52db13538662ee54b504'
  - '0x615161634b661fee1306a8bf8365c4cf99d293ea8e37fbaa7a97343db574f9ea0ef33ca79ea57a28382cc5a8e254d45b7e9833065402a183aa7a7085df91a2241c'
  is: '0xd7a473fb58cb9e9acfd8228149d516d4005b90f3'
  says: the contract recovers the subscriber's address from an ECDSA signature of the subscription hash
  for:
  - what
- id: exec-ok
  call: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xd7a473fb58cb9e9acfd8228149d516d4005b90f3'
  - '0xe87529a6123a74320e13a6dabf3606630683c029'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  - 30
  - 0
  - '0x615161634b661fee1306a8bf8365c4cf99d293ea8e37fbaa7a97343db574f9ea0ef33ca79ea57a28382cc5a8e254d45b7e9833065402a183aa7a7085df91a2241c'
  reverts_with: 'ERC20: transfer amount exceeds allowance'
  says: with the subscriber's own signature the pull passes the signature check and stops only at the token allowance
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
  - whose
- id: exec-bad
  call: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xd7a473fb58cb9e9acfd8228149d516d4005b90f3'
  - '0xe87529a6123a74320e13a6dabf3606630683c029'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  - 30
  - 0
  - '0xc240d036b70d7287121da7ca6174d68cdec913536ebd6308a15ccf0450e58e1c69f656c2470cf9a53d81fb094dafc05a8a7288ba12e33c1c5a3cc47b21a79d1b1c'
  from: '0xd7a473fb58cb9e9acfd8228149d516d4005b90f3'
  reverts_with: Invalid Signature
  says: a signature that does not recover to the subscriber is refused, even when the subscriber sends the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel-ok
  call: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xd7a473fb58cb9e9acfd8228149d516d4005b90f3'
  - '0xe87529a6123a74320e13a6dabf3606630683c029'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  - 30
  - 0
  - '0x615161634b661fee1306a8bf8365c4cf99d293ea8e37fbaa7a97343db574f9ea0ef33ca79ea57a28382cc5a8e254d45b7e9833065402a183aa7a7085df91a2241c'
  is: true
  says: cancellation succeeds with the subscriber's signature
  for:
  - what
- id: cancel-bad
  call: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xd7a473fb58cb9e9acfd8228149d516d4005b90f3'
  - '0xe87529a6123a74320e13a6dabf3606630683c029'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 1
  - 30
  - 0
  - '0xc240d036b70d7287121da7ca6174d68cdec913536ebd6308a15ccf0450e58e1c69f656c2470cf9a53d81fb094dafc05a8a7288ba12e33c1c5a3cc47b21a79d1b1c'
  from: '0xd7a473fb58cb9e9acfd8228149d516d4005b90f3'
  reverts_with: Invalid Signature for subscription cancellation
  says: cancellation needs the subscriber's signature, even when the subscriber sends the call
  for:
  - what
- id: no-1271
  bytecode: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no-owner
  selector: '0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c'
  fn: transferOwnership(address)
  absent: true
  says: the code has no owner function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-8d6695f3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19, INFORMATIONAL): the subscriber can already stop pulls without
    migrating, by revoking the allowance or a signed cancel; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: node checks settle every claim: pull and cancel need the subscriber's ECDSA (exec-bad, cancel-bad) and the pull is a transferFrom gated by allowance (exec-ok); no duplicate; PQ-19 fits."
  claims: "fcb7b72ab4ad6aab41faa7ce9d0e85417d11264c5e664a7558403e1d853e5b88"
related: []
---

## What happens

It pulls a subscriber's tokens to a fixed publisher each period on one ECDSA signature. Each pull and cancel recovers it and accepts only the subscriber's address. A subscriber whose account takes real code can no longer be charged or cancel by signature; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c#code) reverts a pull with "Invalid Signature" unless the signature recovers to the subscriber named in the call.
- The [code](https://etherscan.io/address/0x8d6695f3eaec9c935ff8cb7c23e3bd7206bd1b7c#code) pays a fixed publisher every 30 seconds through the token's transferFrom, so the subscriber can stop it by revoking its allowance.

## Reviewer notes

### Mechanism

Unverified bytecode with the selectors of Austin Griffith's early EIP-1337 token subscription (executeSubscription, cancelSubscription, isSubscriptionReady, getSubscriptionHash, getSubscriptionSigner). getSubscriptionHash hashes this address, from, to, token, amount, period and gasPrice; getSubscriptionSigner recovers it as an eth_sign message with ecrecover, forwarding all gas (PUSH1 0, DUP7, GAS, CALL). executeSubscription requires the recovered address to equal from ('Invalid Signature'), the period to have passed, the stored requirements to match (to 0xe875...c029, any token, amount 1, period 30, gasPrice 0), then calls token.transferFrom(from, to, amount). cancelSubscription recovers the same signature and sets nextValidTimestamp to max. Calls at the block with a fresh key and USDC: a correct signature passes the check and reverts in transferFrom for lack of allowance; another key's signature reverts with Invalid Signature, also when sent from the subscriber itself. The contract holds no funds; the subscriber's tokens stay in its own wallet until each pull.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked (rated): the publisher relies on a signature, but the subscriber can already withdraw what the publisher relies on without migrating by revoking the token allowance, which transferFrom needs (exec-ok reverts on the allowance); so migrating adds nothing and this is a notice.
- Ruled out: fixed gas: the ecrecover call forwards all gas (GAS opcode before CALL), and the pull has no gas constant.
- Ruled out: an ERC-1271 path or a direct cancel: the code has no isValidSignature selector, and cancelSubscription sent from the subscriber with a wrong signature still reverts.
- Ruled out: an owner or upgrade path: no owner(), transferOwnership or upgradeTo selector; the address was deployed at block 6,441,179 and has made no contract (nonce 1).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
