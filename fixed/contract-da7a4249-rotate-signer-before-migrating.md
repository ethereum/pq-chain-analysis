---
id: contract-da7a4249-rotate-signer-before-migrating
format: 2
title: Token launchpad stops trading if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the authorized signer moves to real code; the owner can authorize another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  code: bytecode
  code_url: https://etherscan.io/address/0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d3e497a85019195dba39ed1ca31dde254fcb8b0'
value:
  usd: 39
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Authorize a new key with setAuthorizedSigner before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: invalid-signer
  bytecode: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  has: 41706553746f72653a20494e56414c49445f5349474e4552
  says: 'the code carries the revert text "ApeStore: INVALID_SIGNER" of the check on the recovered key'
  for:
  - evidence-1
  - justification
  - what
- id: buy
  selector: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  fn: buy(address,uint256,uint256,bytes)
  says: the code has buy, which takes a signature
  for:
  - evidence-2
  - what
- id: sell
  selector: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  fn: sell(address,uint256,uint256,bytes)
  says: the code has sell, which takes a signature
  for:
  - what
- id: signer-auth
  storage: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  slot: '0x4299cc50ce7640903fe55c3050ab67f889ba3bebc8c46143cdcf3ff5df8e9870'
  is: 1
  says: the key recovered in the known trades, 0x09b93de27c54c29152f27eddbe763479383a1a93, is authorized (mapping
    at slot 13)
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x09b93de27c54c29152f27eddbe763479383a1a93'
  is: empty
  says: the authorized key's account has no code
  for:
  - notes
- id: setter
  selector: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  fn: setAuthorizedSigner(address,bool)
  says: the code has setAuthorizedSigner, which marks or unmarks a key
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  data: '0x3ae718f000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7d3e497a85019195dba39ed1ca31dde254fcb8b0'
  is: 0x
  says: the owner can authorize another key
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  data: '0x3ae718f000000000000000000000000009b93de27c54c29152f27eddbe763479383a1a930000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: another address cannot change the authorized keys
  for:
  - action
- id: owner
  call: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  fn: owner()(address)
  is: '0x7d3e497a85019195dba39ed1ca31dde254fcb8b0'
  says: the owner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x7d3e497a85019195dba39ed1ca31dde254fcb8b0'
  is: 12
  says: the owner is an account that has sent 12 transactions, so it is live
  for:
  - justification
- id: latest-tx
  tx: '0x70ae853d08fed09d44279926157298f1b3060323cb163283168b1058064719ca'
  to: '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  ok: true
  says: a buy at block 20,688,112 (2024-09-06), the latest known call to the contract
  for:
  - evidence-2
  - what
- id: bal-then
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  is: '21879000000000004'
  at: 20688113
  says: the contract held 0.021879 ETH right after its latest known trade
  for:
  - what
- id: bal-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  is: '21879000000000004'
  says: it holds the same 0.021879 ETH at the block
  for:
  - what
  - whose
- id: th-self
  call: '0x5c9f1df773010e87697a3c6d305be6d25bb0e06c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf'
  is: '976103192392927922211049392'
  says: the contract holds the unsold part of its open token pool (1TH)
  for:
  - whose
- id: th-owner
  call: '0x5c9f1df773010e87697a3c6d305be6d25bb0e06c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d3e497a85019195dba39ed1ca31dde254fcb8b0'
  is: '23896807607072077788950608'
  says: the owner holds the rest of that token
  for:
  - whose
- id: th-supply
  call: '0x5c9f1df773010e87697a3c6d305be6d25bb0e06c'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the two balances add up to the whole supply, so no one but the owner can sell this token back for the ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da7a4249, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token launchpad (read from the bytecode): its buy and sell paths check an owner-authorised
    ECDSA signer key (no ERC-1271); the owner replaces it with setAuthorizedSigner first. A migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL; a candidate. Its latest known trade is September 2024; the roughly
    0.022 ETH it holds and the unsold pool are effectively the owner''s. The refuter agreed; the one omission it
    noted (create and createAndBuy also need the signer) does not change the notice. The dossier names no other
    copy.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy/sell revert INVALID_SIGNER unless the recovered key is in the slot-13 mapping (invalid-signer, signer-auth); owner-only setAuthorizedSigner rotates it (setter-owner, setter-other); no ERC-1271."
  claims: "4530ce52cda909610c1cc33f934213c8c5e493f9892a0c0a78a7d29932b8512f"
related: []
---

## What happens

Buying and selling tokens here need a signature from a key the owner has authorized. If that key's account moves to real code, trades stop until the owner authorizes another key; an EIP-7702 delegation keeps working. Its latest known trade was in September 2024.

## Evidence

- The [contract code](https://etherscan.io/address/0xda7a42492d27b2d145b1f1c5f0f59ccb79ffedaf#code) rejects a trade with "ApeStore: INVALID_SIGNER" unless the recovered key is authorized.
- Its [latest known trade](https://etherscan.io/tx/0x70ae853d08fed09d44279926157298f1b3060323cb163283168b1058064719ca), a buy on 2024-09-06, passed this check.

## Reviewer notes

### Mechanism

Unverified code (decompiled). buy (0x6c025572) and sell (0x3581f5bb) take a 65-byte signature, recover it with ecrecover (STATICCALL forwarding all gas), require the recovered address to be marked in the mapping at slot 13 ("ApeStore: INVALID_SIGNER"), then bump a per-token, per-caller nonce (nonce(address,address)) and trade against the token's bonding-curve reserves. createAndBuy (0x2cd42262) also carried a signature from the same key (owner's tx at block 20,680,004). setAuthorizedSigner(address,bool) (0x3ae718f0) writes that mapping and is owner-only (OwnableUnauthorizedAccount 0x118cdaa7 for other callers). The owner is an EOA with nonce 12. The key recovered in this contract's known trades, 0x09b93de27c54c29152f27eddbe763479383a1a93, is authorized at the block, has no code and has sent no transaction. The 0.021879 ETH held is the reserve of the open 1TH pool; every 1TH token outside the contract is held by the owner, and owner-only removeNative and deleteToken move ETH to the owner. The ETH balance is the same at block 20,688,113 (the block after the latest known trade) and at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode, and the decompiled recovery path has no branch on code.
- Ruled out: A fixed gas amount for the recovery: every STATICCALL in the bytecode passes GAS, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: A direct path for users: buy and sell both check the signature; an owner-only payable function 0x8be12eb3 (address,uint256,address,uint112) of unknown purpose reverts for any other caller, so users have no other way to trade.
- Ruled out: Owner key: setAuthorizedSigner checks msg.sender, so the owner moving to real code does not stop it.
- Ruled out: Other copies: the dossier lists none; the family has one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
