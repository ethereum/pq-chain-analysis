---
id: contract-30e39b55-rotate-signer-before-migrating
format: 2
title: USDT payments and withdrawals stop if the operator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  code: bytecode
  code_url: https://etherscan.io/address/0x30e39b55126b09ea02fac4d8e2e5063b54412107#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d5638599f19aeb94de89714607896db35131361'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setAuthAddr before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  has: 60019060a0016020604051602081039080840390855afa1580156110fb573d5f803e3d5ffd5b505050602060405103516001600160a01b031614
  says: the code calls the ecrecover precompile with all gas and compares the recovered address with the stored
    key it loaded from slot 2
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  fn: authAddr()(address)
  is: '0xD4F0D8E978b69de5618134A19205e4C89F6277B0'
  says: the stored signing key at the block
  for:
  - evidence-1
  - justification
  - what
- id: signerslot
  storage: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  slot: '0x2'
  is: '0x000000000000000000000000d4f0d8e978b69de5618134a19205e4c89f6277b0'
  says: slot 2, which the recovery compares with, holds the signing key
  for:
  - notes
- id: signercode
  code: '0xd4f0d8e978b69de5618134a19205e4c89f6277b0'
  is: empty
  says: the signing key's account has no code yet
  for:
  - notes
- id: set
  bytecode: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  has: 5b600280546001600160a01b0319166001600160a01b039290921691909117905556
  says: setAuthAddr writes the new key into slot 2 after its owner check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setguard
  bytecode: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  has: 5b6009546001600160a01b031633146109fc57
  says: setAuthAddr requires the caller to be the owner stored in slot 9
  for:
  - notes
- id: setsel
  selector: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  fn: setAuthAddr(address)
  says: setAuthAddr is in the dispatcher
  for:
  - action
  - evidence-1
- id: owner
  call: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  fn: owner()(address)
  is: '0x7d5638599f19Aeb94De89714607896dB35131361'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x7d5638599f19aeb94de89714607896db35131361'
  is: 5
  says: the owner is a live account that has sent transactions
  for:
  - action
- id: usdt
  call: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  fn: supportTokens(uint256)(address)
  args:
  - 1
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the supported token at id 1 is USDT
  for:
  - what
- id: payout
  bytecode: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  has: 5b6008546001600160a01b03163003610821575f8981526005602052604090205461081c906001600160a01b03163388610f8e565b61084a565b6008545f8a81526005602052604090205461084a916001600160a01b0391821691163389610f1d565b
  says: after the signature check the withdrawal pays the caller the supported token, from this contract or from
    withdrawAddr
  for:
  - what
- id: withdrawaddr
  call: '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  fn: withdrawAddr()(address)
  is: '0x30e39B55126b09eA02FaC4D8e2e5063b54412107'
  says: withdrawals are paid from this contract itself
  for:
  - notes
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30e39b55126b09ea02fac4d8e2e5063b54412107'
  is: '1204'
  says: the contract holds 0.001204 USDT at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-30e39b55, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (migration notice), a candidate on bytecode evidence: USDT payment and withdrawals
    check one stored ECDSA key (authAddr) the live owner replaces with setAuthAddr. Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Checks rec, set, setguard and owner confirm the ecrecover result is compared with slot 2 and that only the live owner (nonce 5) can rewrite it. No ERC-1271 path or pause flag, and no duplicate card."
  claims: "2e351734594f14739b879651ae9bf04b94541244791e79c629bf3673227232a3"
related: []
---

## What happens

This contract handles USDT payments and withdrawals that go through only with an ECDSA signature from one stored operator key. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [contract code](https://etherscan.io/address/0x30e39b55126b09ea02fac4d8e2e5063b54412107#code) recovers the signer and compares it with the stored key authAddr; setAuthAddr, callable by the owner, replaces it.

## Reviewer notes

### Mechanism

Unverified bytecode. The signed entry points (selectors 0x01b9d008 payable, 0x2746b1b0, 0xe98e9e68; view 0x9c46874f) build an EIP-712 struct (typehash 0xfe000aec...) over the caller or a named address and the order fields, hash it with the domain separator in slot 0, call the ecrecover precompile with all gas (0x10a1-0x110f) and require the result to equal slot 2 (authAddr(), 0xd4f0d8e9..., an EOA with nonce 0). A mismatch fails an assert and the call reverts. 0x2746b1b0 then marks the nonce and order used and pays the caller from supportTokens[id] (USDT at id 1) by transfer from this contract, since withdrawAddr() is the contract itself (0x07e8-0x084a); 0x01b9d008 pulls tokens from the caller and sends a fee share to slot 6's address. setAuthAddr (0x722f1016, 0x09d2-0x0a1d) requires caller == slot 9 (owner(), 0x7d5638..., an EOA with nonce 5) and writes slot 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: the only check is the precompile result compared with slot 2 (0x10a1-0x110f).
- Ruled out: a fixed gas amount: the precompile call passes GAS (0x10eb), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a rated rechecked-signature finding: the signatures are the operator's own authorisations with a deadline check, and the owner can void outstanding ones by replacing authAddr without migrating.
- Ruled out: the key unset or already a contract: authAddr is 0xd4f0d8e978b69de5618134a19205e4c89f6277b0, with empty code and nonce 0 at the block.
- Ruled out: an owner unable to act: owner() is 0x7d5638599f19aeb94de89714607896db35131361, an EOA that has sent 5 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
