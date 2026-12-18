---
id: contract-f78df4d2-rotate-signer-before-migrating
format: 2
title: Purchase authorization signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Buying works until the signer's account takes real code; the owner can set a new signer by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  code: bytecode
  code_url: https://etherscan.io/address/0xf78df4d278346adbc7c5c034228cc5a3be305d3b#code
  proxy_of: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  copies: 1
  upgradeable: 'yes'
  admin: '0x59bb29d1d96a8e8cc473a079fc5d97c6823d2a5b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setAuthorizationSigner with a new key before the authorization signer's account moves to real code.
evidence_level: bytecode
checks:
- id: buy
  selector: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  fn: buy(bytes,address,uint256,bytes)
  says: the implementation has a buy(bytes,address,uint256,bytes) function
  for:
  - what
- id: verifycall
  bytecode: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  has: 610c96868686868686612677565b155b15610ccf576040517f2ce87eeb
  says: buy calls the signature verifier and reverts with InvalidAuthorization (0x2ce87eeb) when it fails
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  has: 60045f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614
  says: the verifier compares the recovered address with the address in storage slot 4
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code carries OpenZeppelin ECDSA's upper bound on s, so it recovers with ecrecover
  for:
  - evidence-1
  - what
- id: seaportfill
  bytecode: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  has: 63e7acab24
  says: the code calls Seaport's fulfillAdvancedOrder
  for:
  - what
- id: seaport
  call: '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  fn: seaport()(address)
  is: '0x0000000000000068F116a894984e2DB1123eB395'
  says: the contract is set to Seaport 1.6
  for:
  - what
- id: paused
  call: '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: signer
  call: '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  fn: authorizationSigner()(address)
  is: '0x59bB29D1D96a8e8cc473a079fC5D97c6823D2a5b'
  says: the authorization signer is 0x59bb29d1
  for:
  - evidence-2
  - what
- id: slot4
  storage: '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  slot: 4
  is: '0x00000000000000000000000059bb29d1d96a8e8cc473a079fc5d97c6823d2a5b'
  says: slot 4, which the verifier compares with, holds the authorization signer
  for:
  - what
- id: sigcode
  code: '0x59bb29d1d96a8e8cc473a079fc5d97c6823d2a5b'
  is: delegation
  target: '0xd6cedde84be40893d153be9d467cd6ad37875b28'
  says: the signer account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - what
- id: owner
  call: '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  fn: owner()(address)
  is: '0x59bB29D1D96a8e8cc473a079fC5D97c6823D2a5b'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - evidence-3
- id: setter
  selector: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  fn: setAuthorizationSigner(address)
  says: the implementation has setAuthorizationSigner
  for:
  - evidence-3
- id: setter-gate
  bytecode: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  has: 5b60065f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461083e57
  says: setAuthorizationSigner requires the caller to be the owner stored in slot 6
  for:
  - action
  - evidence-3
  - justification
- id: setter-write
  bytecode: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  has: 5b8060045f6101000a8154
  says: setAuthorizationSigner then writes the new signer into slot 4
  for:
  - action
  - evidence-3
  - justification
- id: slot6
  storage: '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  slot: 6
  is: '0x00000000000000000000000059bb29d1d96a8e8cc473a079fc5d97c6823d2a5b'
  says: slot 6, which the setter checks, holds the owner
  for:
  - notes
- id: nonce
  nonce: '0x59bb29d1d96a8e8cc473a079fc5d97c6823d2a5b'
  min: 1
  says: the owner and signer account has sent a transaction
  for:
  - notes
- id: no1271
  selector: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf78df4d278346adbc7c5c034228cc5a3be305d3b'
  is: 0
  says: the proxy holds no USDC
  for:
  - notes
- id: gasall
  bytecode: '0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce'
  has: 6020604051602081039080840390855afa
  says: the recovery STATICCALL passes all remaining gas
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
- who: r76-f78df4d2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Seaport buy proxy fills orders only when ECDSA recovers the stored
    authorizationSigner (the owner, 7702-delegated), owner setAuthorizationSigner. Live. Bytecode, candidate. Added
    by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode buy requires recovery == slot-4 signer, owner setAuthorizationSigner; state stated: not paused"
  claims: "2caa68b121b5c932c1a8e09685c271581b4e4bfa43b60c59f527a4e565e6cca0"
related: []
---

## What happens

Its buy function fills a Seaport order only with a signature from the stored authorization signer, checked with ECDSA. It is not paused. If that signer's account moves to real code, buy stops; the EIP-7702 delegation it has today keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce#code) reverts with InvalidAuthorization unless the address ECDSA recovers is the stored authorization signer.
- [authorizationSigner and owner](https://etherscan.io/address/0xf78df4d278346adbc7c5c034228cc5a3be305d3b#readProxyContract) are the same account, which holds an EIP-7702 delegation.
- [setAuthorizationSigner](https://etherscan.io/address/0x5eaf17789dd8d6a62a94fddad00c57cff211b9ce#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x5eaf1778; read from its disassembly. buy(bytes,address,uint256,bytes) (body at 0x0b58) requires the reentrancy slot 8 to be 1 (it is), the paused flag in slot 7 to be clear (paused() is false), a recipient that is neither zero nor the contract, and a deadline not passed; then it calls the verifier at 0x2677 and reverts with InvalidAuthorization (0x2ce87eeb) if it fails. The verifier hashes the order data with the eth_sign prefix, runs OpenZeppelin ECDSA.tryRecover (the s-bound constant, a STATICCALL to the precompile with all remaining gas) and compares the result with slot 4, which holds authorizationSigner (0x59bb29d1). buy then fills the order through Seaport's fulfillAdvancedOrder (0xe7acab24). setAuthorizationSigner (0x07b8) requires CALLER to equal the owner in slot 6 (0x59bb29d1), rejects zero, and writes slot 4. The owner and the signer are the same account; it holds an EIP-7702 delegation to 0xd6cedde8 today, which still recovers. If it takes real code, buy reverts for every order, but the owner check is msg.sender-based, so the same account can still set a new signer afterwards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector, and the verifier compares the ECDSA result with slot 4 only.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused implementation: this address is the initialized proxy (owner, signer, Seaport and USDC set in its storage); the implementation 0x5eaf1778 is the code it runs, and no other copy is listed.
- Ruled out: a lost key: the owner and signer account has sent a transaction (nonce 1) and holds a delegation, so it is live.
- Ruled out: USDC held: the proxy holds 0 USDC and 0 ETH at the block; other tokens and NFTs it may hold were not read.

### Questions

- Has buy been used, and who buys through it? The dossier has no activity data for this address, and no logs were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
