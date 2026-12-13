---
id: contract-763719bf-rotate-signer-before-migrating
format: 2
title: Warriors NFT mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Paid mints stop only if the quote signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  code: bytecode
  code_url: https://etherscan.io/address/0x763719bf8110b02168fac185d886bdc54d5cfa76#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd93c2afbd3068343dbe258b1baac2210c7017de1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the quote signer with setSigner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  is: contract
  bytes: 9419
  says: the address runs 9,419 bytes of contract code
  for:
  - notes
- id: tokname
  call: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: name()(string)
  is: evm.zone Ethereum Warriors
  says: the token's name on chain
  for:
  - what
- id: mint-fn
  selector: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: mint(uint256,uint256,uint256,bytes)
  says: the code has the paid mint that takes a signature
  for:
  - evidence-1
  - what
- id: mint-cmp
  bytecode: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  has: 5b6004546001600160a01b0316611006610fff3388886113a8565b858561195e565b6001600160a01b0316146110485760405162461bcd60e51b81526020600482015260096024820152686261642071756f746560b81b
  says: mint loads slot 4, recovers the quote's signer and reverts with "bad quote" unless they are equal
  for:
  - evidence-1
  - justification
  - what
- id: ec-gas
  bytecode: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 0x01 with all remaining gas
  for:
  - justification
  - what
- id: signer
  call: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: signer()(address)
  is: '0x25c180e76c60bf6c99ff4b156667661d2c2b9a30'
  says: the stored quote signer
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  slot: 4
  is: '0x25c180e76c60bf6c99ff4b156667661d2c2b9a30'
  says: slot 4, which mint compares with, holds the signer
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x25c180e76c60bf6c99ff4b156667661d2c2b9a30'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x25c180e76c60bf6c99ff4b156667661d2c2b9a30'
  is: 0
  says: the signer has sent no transaction, so it is presumed live
  for:
  - notes
- id: open
  call: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: mintOpen()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
- id: open-guard
  bytecode: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  has: 5b600554600160a01b900460ff16610e6c57
  says: mint first requires the mintOpen flag in slot 5
  for:
  - what
- id: cap
  bytecode: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  has: 5b600654600754600091901580611b045750600754611b0184836121d9565b11155b611b3b57
  says: the supply cap in slot 7 applies only when it is nonzero
  for:
  - what
- id: maxsupply
  call: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: maxSupply()(uint256)
  is: 0
  says: no supply cap is set
  for:
  - what
- id: supply
  call: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: totalSupply()(uint256)
  is: 18
  says: 18 tokens are minted
  for:
  - notes
- id: setsigner-fn
  selector: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - action
  - evidence-2
- id: setsigner
  bytecode: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  has: 5b6003546001600160a01b0316331461128b5760405162461bcd60e51b81526004016109e590612141565b6001600160a01b0381166112b15760405162461bcd60e51b81526004016109e590612164565b600480546001600160a01b0319166001600160a01b0383169081179091556040519081527f9eaa897564d022fb8c5efaf0acdb5d9d27b440b2aad44400b6e1c702e65b9ed3
  says: setSigner requires the caller to be slot 3, refuses zero, and writes the new signer to slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  slot: 3
  is: '0xd93c2afbd3068343dbe258b1baac2210c7017de1'
  says: slot 3, the owner setSigner checks, is a nonzero account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xd93c2afbd3068343dbe258b1baac2210c7017de1'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xd93c2afbd3068343dbe258b1baac2210c7017de1'
  is: 6
  says: the owner has sent transactions, so it can act
  for:
  - action
  - justification
- id: reserve
  bytecode: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  has: 5b6003546001600160a01b031633146116b35760405162461bcd60e51b81526004016109e59061214156
  says: reserve, the unsigned mint, is open only to the owner in slot 3
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: no1271
  selector: '0x763719bf8110b02168fac185d886bdc54d5cfa76'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-763719bf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; evm.zone Ethereum Warriors paid mint needs a price quote from one
    stored signer, live owner setSigner. Live: sale open, no cap. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode mint compares quote recovery with stored signer, owner setSigner; state stated: sale open, no cap"
  claims: "394c284efe9745ca1bb1a88282879a065f8ce35c90e1c976f9d6822b667e9a17"
related: []
---

## What happens

The evm.zone Ethereum Warriors NFT sells mints only against a price quote signed by one stored signer key, and its sale is open. If that key's account takes real code, its quotes stop counting; an EIP-7702 delegation keeps working, and the owner can replace the key.

## Evidence

- The [contract code](https://etherscan.io/address/0x763719bf8110b02168fac185d886bdc54d5cfa76#code) reverts a mint with "bad quote" unless the recovered address equals the stored signer.
- The [contract code](https://etherscan.io/address/0x763719bf8110b02168fac185d886bdc54d5cfa76#code) lets only the owner set a new signer, with setSigner.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. mint(uint256,uint256,uint256,bytes) (dispatch 0x04ac, body from 0x0e25) requires the mintOpen flag (bit 160 of slot 5), a nonzero quantity, a deadline not passed, a unit price at or above minUnitPrice (slot 8), msg.value equal to quantity times price and at most 100 per wallet (slot 9 mapping). It then hashes QUOTE_TAG, address(this), chainid, msg.sender and the call's terms (0x13a8), applies the eth_sign prefix and calls the ecrecover precompile with all remaining gas (STATICCALL at 0x1abb). A signature that is not 65 bytes or has a high s returns zero. At 0x0fe5 the result must equal slot 4 (signer()), else it reverts with "bad quote". Then 0x1ae3 checks the supply cap only when maxSupply (slot 7) is nonzero, mints, and forwards the payment to the treasury. setSigner (0x1261) requires msg.sender == slot 3 (owner()), a nonzero address, writes slot 4 and emits an event. At the block: mintOpen true, maxSupply 0 (no cap), totalSupply 18, signer 0x25c180e76c60bf6c99ff4b156667661d2c2b9a30 (no code, nonce 0, presumed live), owner and treasury 0xd93c2afbd3068343dbe258b1baac2210c7017de1 (no code, nonce 6). Under EIP-8151 a signer account with real code recovers nothing, so every mint reverts until the owner sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the precompile call passes GAS (bytes ...855afa at 0x1ab9), so nothing breaks with nobody migrating.
- Ruled out: An ERC-1271 path for a signer with code: mint compares only the recovered address with slot 4; 0x1626ba7e is not among the code's selectors.
- Ruled out: A closed sale: mintOpen is true and maxSupply is 0, which the cap check at 0x1ae3 treats as no cap; the owner can also close or reopen it with setMintOpen.
- Ruled out: A direct path: reserve(address,uint256) (0x1689) lets the owner mint up to 100 at a time without a signature or payment, but buyers have no unsigned mint.
- Ruled out: Funds locked: the contract holds no ETH; mint forwards each payment to the treasury in the same call.
- Ruled out: No replays and no recoveries are in the dossier; the 90-day calls traced were transferFrom, so evidence stays on the bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
