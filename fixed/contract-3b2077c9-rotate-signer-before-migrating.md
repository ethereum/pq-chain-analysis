---
id: contract-3b2077c9-rotate-signer-before-migrating
format: 2
title: NFT mints stop if the mint signer moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the mint signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  code: bytecode
  code_url: https://etherscan.io/address/0x3b2077c9743eb2e58d67c273a786dad2a37385e6#code
  proxy_of: '0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca'
  copies: 1
  upgradeable: 'yes'
  admin: '0x09ab05ca521b46e6779824963dac6a398229bcbf'
value:
  usd: 307
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new mint signer with setMintSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca'
  says: the proxy runs implementation 0x06d9…beca
  for:
  - evidence-1
- id: name
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: name()(string)
  is: FAKE
  says: the token's on-chain name is FAKE
  for:
  - what
- id: mint-sel
  selector: '0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca'
  fn: mint((uint256,uint256,uint256,uint256),bytes)
  says: the implementation has a mint function that takes parameters and a signature
  for:
  - what
- id: recover
  bytecode: '0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca'
  has: 60019060a0016020604051602081039080840390855afa1580156124be
  says: the signature is recovered by a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca'
  has: 496e76616c6964207369676e6174757265
  says: a signature that does not match reverts with 'Invalid signature'
  for:
  - what
- id: signer-slot
  bytecode: '0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca'
  has: 610160546001600160a01b0316915061
  says: mint loads the signer address from storage slot 0x160 to compare with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  slot: '0x160'
  is: '0x3cdbfacb9b9257e51d89508a24d82475af85463b'
  says: the stored mint signer is 0x3cdb…463b
  for:
  - what
- id: signer-call
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: getMintSigner()(address)
  is: '0x3cdbfacb9b9257e51d89508a24d82475af85463b'
  says: getMintSigner returns the same signer
  for:
  - notes
- id: signer-code
  code: '0x3cdbfacb9b9257e51d89508a24d82475af85463b'
  is: empty
  says: the signer is an account without code, so it signs today
  for:
  - notes
- id: no-1271
  bytecode: '0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: paused
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: supply
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: totalSupply()(uint256)
  is: 4
  says: 4 tokens are minted
  for:
  - what
- id: max
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: MAX_SUPPLY()(uint256)
  is: 8888
  says: the global cap is 8,888 tokens
  for:
  - what
- id: owner
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: owner()(address)
  is: '0xe3370b221ed951b3504a990d667213c7294bf2a3'
  says: the owner is 0xe337…f2a3
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xe3370b221ed951b3504a990d667213c7294bf2a3'
  is: 146
  says: the owner is an account that has sent 146 transactions
  for:
  - evidence-2
- id: set-owner
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  data: '0xe84a97280000000000000000000000000000000000000000000000000000000000000001'
  from: '0xe3370b221ed951b3504a990d667213c7294bf2a3'
  is: ''
  says: the owner can call setMintSigner to install a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: setMintSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-other
  call: '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  fn: withdrawTo(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner withdraws the ETH paid for mints
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b2077c9743eb2e58d67c273a786dad2a37385e6'
  is: 170000000000000000
  says: the contract holds 0.17 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3b2077c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Open mint needs the stored mint signer''s ECDSA signature; the live owner can set a new one with
    setMintSigner: INFORMATIONAL under PQ-17 (was LOW). Bytecode evidence, stays a candidate. Refuter agreed; no
    reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation bytecode recovers via precompile 1 and compares with slot 0x160 signer (no 1271); owner-only setMintSigner (set-owner/set-other calls) settle rotate-first notice"
  claims: "7ced6646e149cd61353d6d54f22b050928ced659753b8c3d24dcf51fdbec2f56"
related: []
---

## What happens

This NFT contract, named FAKE on chain, mints to callers who bring an ECDSA signature from one stored mint signer. Minting is open: not paused, 4 of 8,888 tokens minted. If the signer's account takes real code, mints stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x06d9e8dac118feac73c4a9b343a1146ce0ddbeca#code) recovers the mint signature with ecrecover and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0xe3370b221ed951b3504a990d667213c7294bf2a3), an account that has sent 146 transactions, can replace the signer with setMintSigner.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x06d9…beca (unverified). mint((uint256,uint256,uint256,uint256),bytes) checks in order: the paused flag (slot 0x12d) is clear; the first parameter equals the current series (slot 0x164); the second equals msg.value; the digest keccak(abi.encode(msg.sender, the four parameters)) is not yet used (mapping at slot 0x161), then marks it used; the signature (65 bytes) over the Ethereum Signed Message hash recovers, through a STATICCALL to precompile 1 with all gas, to the address in slot 0x160 (getMintSigner), else 'Invalid signature'; then a series cap taken from the signed parameters and the global cap of 8,888. setMintSigner(address) is onlyOwner. mintByOwner(address[]) lets the owner mint without a signature. withdrawTo(address) is onlyOwner, so the ETH paid for mints is the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's bytecode.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (GAS before STATICCALL), so nothing fails under the change with nobody migrating.
- Ruled out: an unset or contract signer: the stored signer 0x3cdb…463b has no code and nonce 0 at the block, presumed live as a key that signs off chain.
- Ruled out: a closed path: not paused, 4 of 8,888 minted, current series 0; the owner, an account with 146 transactions, can pause, unpause and replace the signer.
- Ruled out: an unused implementation: this address is a proxy with its own initialized state (owner, signer, 4 tokens, 0.17 ETH); its implementation is not judged here.
- Ruled out: a direct path for buyers: none; only the owner mints without a signature (mintByOwner).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
