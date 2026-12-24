---
id: contract-e389f30f-fixed-signer
format: 2
title: Pet Carriers claims and redemptions stop if its fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the carrier mint or swap and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  code: bytecode
  code_url: https://etherscan.io/address/0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4ba29e49f4efef6a4069e51545c31e4df634cdea'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer account 0x918de5f6…2912 free of real code while claims and redemptions are open; nothing
  can replace it.
evidence_level: bytecode
checks:
- id: signer-claim
  bytecode: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  has: 73918de5f6a7411219d7ea785dce2d5d6b120b291273ffffffffffffffffffffffffffffffffffffffff166110b3828761239f
  says: the claim signature check compares the recovered address with the constant 0x918de5f6…2912
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-redeem
  bytecode: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  has: 73918de5f6a7411219d7ea785dce2d5d6b120b291273ffffffffffffffffffffffffffffffffffffffff16611d76828a61239f
  says: the redeem signature check compares the recovered address with the same constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-gate
  bytecode: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  has: 600e5460ff1615611bb2
  says: claimCarrier reverts when byte 0 of slot 14 (claiming disabled) is set
  for:
  - what
- id: redeem-gate
  bytecode: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  has: 600e54610100900460ff16156112fc
  says: redeemCarrier reverts when byte 1 of slot 14 (redeeming disabled) is set
  for:
  - what
- id: flags
  storage: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  slot: 14
  is: '0x10000'
  says: claiming and redeeming are enabled; only burning is disabled
  for:
  - action
  - what
- id: ecrecover
  bytecode: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a static call to precompile 1 with all remaining gas
  for:
  - what
- id: sel-claim
  selector: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  fn: claimCarrier(uint256,uint256,bytes)
  says: the claim function is in the code
  for:
  - evidence-1
- id: sel-redeem
  selector: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  fn: redeemCarrier(uint256[],uint256[],bytes)
  says: the redeem function is in the code
  for:
  - evidence-1
- id: redeem-cats
  bytecode: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  has: 73f03c4e6b6187aca96b18162cbb4468fc6e3391206342842e0e737d0b3f2f241caede2d6d885bb6d7f149ecdfba2433
  says: redeeming calls safeTransferFrom on Master Cats from the vault 0x7d0b3f2f…ba24 to the caller
  for:
  - evidence-2
  - whose
- id: approved
  call: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x7d0b3f2f241caede2d6d885bb6d7f149ecdfba24'
  - '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  is: true
  says: the vault has approved this contract to move its Master Cats
  for:
  - evidence-2
- id: vault-cats
  call: '0xf03c4e6b6187aca96b18162cbb4468fc6e339120'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d0b3f2f241caede2d6d885bb6d7f149ecdfba24'
  is: 379
  says: the vault holds 379 Master Cats
  for:
  - evidence-2
- id: supply
  call: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  fn: totalSupply()(uint256)
  is: 20
  says: 20 carriers are held by their owners
  for:
  - whose
- id: signer-eoa
  code: '0x918de5f6a7411219d7ea785dce2d5d6b120b2912'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: no-proxy
  storage: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: admin-mint
  selector: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  fn: adminClaimCarrier(uint256[],address[])
  says: an owner mint function is in the code
  for:
  - what
- id: admin-mint-owner
  bytecode: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  has: 60085473ffffffffffffffffffffffffffffffffffffffff163314611f45
  says: adminClaimCarrier requires the caller to be the owner stored in slot 8, and asks no signature
  for:
  - what
- id: owner
  call: '0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c'
  fn: owner()(address)
  is: '0x4ba29e49f4efef6a4069e51545c31e4df634cdea'
  says: the owner is set
  for:
  - what
- id: owner-live
  nonce: '0x4ba29e49f4efef6a4069e51545c31e4df634cdea'
  min: 82
  says: the owner account has sent 82 transactions
  for:
  - what
- id: "who-sends"
  tx: "0x92b6cc3965b9744cd4853a15fdff95161cb418cf3334877557f0dbcca2dfae6b"
  to: "0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e389f30f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: claim and redeem need the fixed signer; the owner still mints
    without a signature.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimCarrier and redeemCarrier compare with the constant 0x918de5f6..2912 with all gas; both open at the block; vault approved; owner mints directly"
  claims: "3cfa13fcca9cc40390d1a6902c5335ee2e84e06e3a8982c19067005c52dac7f5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: holders hold the key's signature and lose the carrier mint or swap; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "24f651d9a4110a2aa532cec5b6ce207b6f06de44713bf4ec88cd862c366698ca"
related: []
---

## What happens

Pet Carriers mints carriers and swaps them for Master Cats only on a signature from one key fixed in its code; both are open. If that key's account takes real code, both stop. Holders cannot make it vouch; an EIP-7702 delegation keeps working. The owner can still mint directly.

## Evidence

- In the [bytecode](https://etherscan.io/address/0xe389f30f9cc6a4c58582129c0b270f1dd9d47f5c#code), claimCarrier and redeemCarrier compare the recovered address with the constant 0x918de5f6…2912.
- Redeeming sends [Master Cats](https://etherscan.io/address/0xf03c4e6b6187aca96b18162cbb4468fc6e339120) from a vault that approved this contract and holds 379 of them.

## Reviewer notes

### Mechanism

claimCarrier(uint256,uint256,bytes) (0xce3dc5cf) checks the claiming flag (slot 14, byte 0), then hashes the caller with an amount, wraps it in the eth_sign prefix, recovers it through the precompile with all remaining gas, and requires the result to equal the PUSH20 constant 0x918de5f6a7411219d7ea785dce2d5d6b120b2912; it then mints up to the signed amount minus what the caller minted, capped by maxMint and maxSupply. redeemCarrier(uint256[],uint256[],bytes) (0x4193cdf8) checks the redeeming flag (slot 14, byte 1), recovers a signature over the carrier ids, the caller and the cat ids against the same constant, burns each carrier and calls safeTransferFrom on Master Cats (0xf03c4e6b…9120) from the vault 0x7d0b3f2f…ba24 to the caller. At the block slot 14 is 0x010000: claiming and redeeming are open, burning is disabled. The signer is an account without code. The contract is not a proxy and has no upgrade function, so the constant cannot change. adminClaimCarrier (0xf2a45298) lets the owner (0x4ba29e49…cdea, an account with 82 transactions) mint without a signature; no such path exists for redeeming. Amended text: holders send the key's signature and lose the carrier mint or swap when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) magic value appears in the bytecode.
- Ruled out: a fixed gas amount for the recovery: the call to precompile 1 passes GAS (0x5afa), so the price change alone breaks nothing.
- Ruled out: a signed path closed for good: the claiming and redeeming flags are both clear at the block, and the owner can toggle them.
- Ruled out: a signature another party relies on later: signatures are checked once, in the call that uses them.

### Questions

- Who holds the signer key 0x918de5f6…2912 (the Pet Carriers team's backend or another service)? The chain does not show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
