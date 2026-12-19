---
id: contract-06d8cabd-rotate-signer-before-migrating
format: 2
title: NFT mint's operator key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop if the operator account moves to real code; the owner can set a new operator key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06d8cabdea08b69425a02f6dbd1588a663b3eac1'
  code: bytecode
  code_url: https://etherscan.io/address/0x06d8cabdea08b69425a02f6dbd1588a663b3eac1#code
  proxy_of: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  copies: 14
  family: 30177e2887e429d2acb14c46ec73581a
  upgradeable: 'yes'
  admin: '0xf1ec688551180d2aa156cc8dd31c8432240f0bc0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new operator key with setOperator before the current operator account moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x06d8cabdea08b69425a02f6dbd1588a663b3eac1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000275f19bca2d7c29b8889b7962116c712fd6258f8'
  says: the proxy runs the implementation at 0x275f19bc
  for:
  - notes
- id: ecdsa
  bytecode: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  has: 6097549091506001600160a01b03166137b9828661396c565b6001600160a01b031614
  says: the verifier loads slot 0x97, recovers the signer and compares the two addresses for equality
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed-message prefix, an ECDSA signature by a key
  for:
  - what
- id: failsig
  bytecode: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  has: 4661696c20746f2076616c6964617465207369676e6174757265
  says: the code holds the revert reason used when the signature does not match
  for:
  - evidence-1
- id: slot97
  storage: '0x06d8cabdea08b69425a02f6dbd1588a663b3eac1'
  slot: '0x97'
  is: '0x000000000000000000000000f1ec688551180d2aa156cc8dd31c8432240f0bc0'
  says: the key the signature is compared with is 0xf1ec6885
  for:
  - evidence-1
  - justification
  - what
- id: operator
  call: '0x06d8cabdea08b69425a02f6dbd1588a663b3eac1'
  fn: operator()(address)
  is: '0xf1ec688551180d2aa156cc8dd31c8432240f0bc0'
  says: operator() returns the same key
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x06d8cabdea08b69425a02f6dbd1588a663b3eac1'
  fn: owner()(address)
  is: '0xf1ec688551180d2aa156cc8dd31c8432240f0bc0'
  says: the owner is the same account as the operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf1ec688551180d2aa156cc8dd31c8432240f0bc0'
  is: empty
  says: the owner and operator account has no code today
  for:
  - notes
- id: ownernonce
  nonce: '0xf1ec688551180d2aa156cc8dd31c8432240f0bc0'
  min: 274
  says: the owner and operator account has sent 274 transactions, a live key
  for:
  - justification
  - what
- id: setop
  bytecode: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  has: 5b6132936137e7565b609780546001600160a01b0319166001600160a01b038316908117909155
  says: setOperator runs the owner check, then writes the new address into slot 0x97
  for:
  - action
  - evidence-2
  - justification
- id: setopsel
  selector: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  fn: setOperator(address)
  says: the implementation has setOperator
  for:
  - evidence-2
- id: onlyowner
  bytecode: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  has: 5b6033546001600160a01b03163314612bda57
  says: the owner check requires the caller to be the address in slot 0x33, the owner
  for:
  - action
  - evidence-2
  - justification
- id: rounds
  bytecode: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  has: 5b6033546001600160a01b0316331480612bff57506097546001600160a01b03163314
  says: round management accepts the owner or the operator as caller
  for:
  - what
- id: addround
  selector: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  fn: addRound(uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  says: the implementation has addRound
  for:
  - what
- id: updateround
  selector: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  fn: updateRound(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  says: the implementation has updateRound
  for:
  - what
- id: closed
  call: '0x06d8cabdea08b69425a02f6dbd1588a663b3eac1'
  fn: mint(uint256,uint256,bytes)()
  args:
  - '0'
  - '1'
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Minting closed
  says: a mint in round 0, the only round, reverts because minting is closed
  for:
  - what
- id: erc1271
  selector: '0x275f19bca2d7c29b8889b7962116c712fd6258f8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-06d8cabd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy whose unverified implementation mints only with an ECDSA signature from the operator
    key in slot 0x97, no ERC-1271 path; the owner can replace it with setOperator: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. Minting is closed at the block (the only round ended and sold out) but
    the owner/operator, a live EOA, can add rounds, so it is dormant. Bytecode evidence, a candidate; the refuter
    agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode shows the verifier compares the ecrecover result with slot 0x97 (the operator); onlyOwner setOperator rewrites it; owner=operator, live EOA; round 0 mint reverts Minting closed"
  claims: "ee4cdb37f0e6d669f6cf07c057d2a4c33b8b9391e2cac64d6a84c3ba914213cc"
related: []
---

## What happens

Minting checks a signature of the stored operator key, recovered with ECDSA. If the operator account moves to real code, that check fails; an EIP-7702 delegation keeps working. Minting is closed at this block; the same account owns the contract and can add or change sale rounds.

## Evidence

- The [implementation code](https://etherscan.io/address/0x275f19bca2d7c29b8889b7962116c712fd6258f8#code) compares the ECDSA-recovered address with the stored operator and reverts otherwise.
- Its setOperator, callable by the owner, replaces the operator key; [the proxy](https://etherscan.io/address/0x06d8cabdea08b69425a02f6dbd1588a663b3eac1#readProxyContract) names one account as owner and operator.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation. Each signed mint entry (for example at 0x0b2f) calls an internal verifier (0x36e4) with the caller and the mint arguments. The verifier hashes the caller, the caller's nonce (mapping at slot 0x9e), the NFT contract (slot 0x99) and the arguments, applies the Ethereum signed-message prefix, recovers the signer through the ecrecover precompile with all remaining gas (0x39c5), and compares the result with slot 0x97, which operator() returns. A mismatch reverts with 'Fail to validate signature'. setOperator (0x328b) is guarded by onlyOwner (slot 0x33 == caller, 0x37e7) and overwrites slot 0x97. addRound (0x20b6) and updateRound (0x2bdc) accept the owner or the operator. At block 26,438,999 owner and operator are the same EOA 0xf1ec688551180d2aa156cc8dd31c8432240f0bc0 (no code, nonce 274), which is also the proxy admin. A mint call on round 0, the only round (numRounds 1), reverts 'Minting closed'; round 1 reverts 'Round not found'. totalMintedCount and totalSupply both read 300.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: the implementation has no isValidSignature(bytes32,bytes) selector and compares the recovered address directly with slot 0x97.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: a rated rechecked signature: a buyer holding an unused operator signature has paid nothing yet, and the owner or operator can already end a round with updateRound without migrating, so migrating adds nothing; minting is also closed at the block.
- Ruled out: a path closed for good: the owner key is a live EOA (nonce 274) that can add or change rounds and set the total supply.
- Ruled out: the row names 13 other addresses with this code; none is named in the dossier, and this card covers this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
