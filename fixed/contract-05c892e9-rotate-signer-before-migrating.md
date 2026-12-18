---
id: contract-05c892e9-rotate-signer-before-migrating
format: 2
title: Mint service stops redeeming if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the signing key's account takes real code; the owner can then set a fresh signer
  with one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  project: ethereum-towers
  code: bytecode
  code_url: https://etherscan.io/address/0x05c892e95183eb9660d6eea5b4baa54015874d53#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3526813919960c61ef2a63677c8fa687c77b1d0e'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Rotate the signing key through changeServiceAddress before its account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: executed
checks:
- id: signer
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: serviceAddress()(address)
  is: '0x641f67bc77571cf5024df760259bbb74cc3edd89'
  says: the signing address the redeem path compares the recovered address with
  for:
  - what
- id: slot3
  storage: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x000000000000000000000000641f67bc77571cf5024df760259bbb74cc3edd8901'
  says: storage slot 3 packs the enabled flag in its lowest bit and the signer in bits 8-167
  for:
  - notes
- id: owner
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: owner()(address)
  is: '0x3526813919960c61ef2a63677c8fa687c77b1d0e'
  says: the owner whose call the setter and the withdrawal require
  for:
  - action
  - justification
- id: owner-live
  nonce: '0x3526813919960c61ef2a63677c8fa687c77b1d0e'
  min: 1
  says: the owner account has sent transactions and can act
  for:
  - action
  - justification
- id: signer-code
  code: '0x641f67bc77571cf5024df760259bbb74cc3edd89'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x641f67bc77571cf5024df760259bbb74cc3edd89'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: setfn
  selector: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: changeServiceAddress(address)
  says: the runtime code has the signer setter
  for:
  - notes
- id: setgate
  bytecode: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  has: '0x5b6000546001600160a01b0316331461049e57'
  says: the setter's entry loads the stored owner and requires the caller to be it
  for:
  - action
- id: setwrite
  bytecode: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  has: '0x600380546001600160a01b0390921661010002610100600160a81b031990921691909117905556'
  says: after the owner check the setter writes a new address into slot 3's address bits, shifted by one byte, keeping
    the flag
  for:
  - action
- id: setcall
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: changeServiceAddress(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x3526813919960c61ef2a63677c8fa687c77b1d0e'
  is: null
  says: the setter runs to completion in a read-only call from the owner (nothing is stored)
  for:
  - action
  - justification
  - what
- id: setrevert
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: changeServiceAddress(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: the setter reverts for a caller that is not the owner
  for:
  - notes
- id: ec
  bytecode: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: the signature is verified by a staticcall to the ecrecover precompile (address 0x01) with the GAS opcode,
    all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  has: '0x6003549091506001600160a01b038083166101009092041614610a1857'
  says: the code loads slot 3, shifts out the stored signer and compares it with the recovered address; a mismatch
    reverts
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  has: '0xc21f5387c8e80527a1e77947f7a2569fe2553bac17773866339010b053f86d02'
  says: the EIP-712 structure-hash constant of the signed message the redeem path verifies
  for:
  - notes
- id: namehash
  bytecode: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  has: '0xf278be5952db1e895d0f3da24091dabd550f7ebc1562a2f2732ab2a67b6d4edf'
  says: a constant equal to keccak256('EthereumTower'), the domain name of the signed messages
  for:
  - project
- id: nft-slot
  storage: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000004'
  is: '0x00000000000000000000000072b3b26848a30d3d76e5b67959a365b6ad388c49'
  says: the mint contract's address is stored in slot 4; the code loads it for redeem's mint call
  for:
  - what
- id: active
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: isActive()(bool)
  is: true
  says: the service is enabled
  for:
  - notes
- id: count
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: tokenCount()(uint256)
  is: 884
  says: the mint count reads 884
  for:
  - notes
- id: cap
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: MAX_ITEMS_IN_TOWER()(uint256)
  is: 2194
  says: the cap getter reads 2,194
  for:
  - notes
- id: stage
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: currentStage()(uint256)
  is: 5
  says: the service's current stage
  for:
  - notes
- id: nft-stage
  call: '0x72b3b26848a30d3d76e5b67959a365b6ad388c49'
  fn: activeStage()(uint256)
  is: 5
  says: the mint contract's active stage, equal to the service's
  for:
  - notes
- id: price
  call: '0x72b3b26848a30d3d76e5b67959a365b6ad388c49'
  fn: stagePrice()(uint256)
  is: 90000000000000000
  says: the mint contract's stage price reads 0.09 ETH
  for:
  - notes
- id: hasrole
  call: '0x72b3b26848a30d3d76e5b67959a365b6ad388c49'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa9a5e68eb5756d86fa4e011ae99ccd8514c2fbc4'
  is: true
  says: the zero role the current stage requires is held by the checked caller, the mint contract's admin
  for:
  - notes
- id: pricerevert
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: redeem((uint256,bytes))(uint256)
  args:
  - - 209913
    - '0x8d3d901ce28120d093c6dbd250e38c55b1d7720c3aefe968fa074cfcbec3a093379cb29f098f5fe86e821c921faca0cf20a6b72605a1521937bfd9bcb4b8bf511c'
  from: '0xa9a5e68eb5756d86fa4e011ae99ccd8514c2fbc4'
  reverts_with: The price is incorrect
  says: the real path (no stub) reaches the price gate and reverts without the payment
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  is: 50000000000000000
  says: the service holds 0.05 ETH
  for:
  - whose
- id: withdraw-revert
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: withdraw(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: moving ETH out reverts for a caller that is not the owner
  for:
  - whose
- id: tx1
  tx: '0x45219e6838e1a4016a07efb9452296c681cb715f65bca47f0f7f40495226dcd4'
  to: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  ok: true
  says: a redeem call to this contract succeeded at block 14,313,118
  for:
  - evidence-2
  - what
- id: mint-log
  logs: '0x72b3b26848a30d3d76e5b67959a365b6ad388c49'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 14313118
  to: 14313118
  has: '0x00000000000000000000000000000000000000000000000000000000000333f9'
  says: the mint contract's mint transfer of token 209913 in that block
  for:
  - evidence-2
- id: team
  call: '0x72b3b26848a30d3d76e5b67959a365b6ad388c49'
  fn: name()(string)
  is: EthereumTowers
  says: the mint contract is named EthereumTowers
  for:
  - project
  - what
- id: redeem-ok
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: redeem((uint256,bytes))(uint256)
  args:
  - - 209913
    - '0x8d3d901ce28120d093c6dbd250e38c55b1d7720c3aefe968fa074cfcbec3a093379cb29f098f5fe86e821c921faca0cf20a6b72605a1521937bfd9bcb4b8bf511c'
  from: '0xa9a5e68eb5756d86fa4e011ae99ccd8514c2fbc4'
  override:
    '0x72b3b26848a30d3d76e5b67959a365b6ad388c49':
      code: '0x60003560e01c80634864d8d91461005c5780635bf5d54c1461005c57806391d1485414610032578063707a73b114610086575b7f000000000000000000000000000000000000000000000000000000000000000160005260206000f35b7f000000000000000000000000000000000000000000000000000000000000000560005260206000f35b7f000000000000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 209913
  says: with the mint contract's answers stubbed, a historical signature from the stored signer passes redeem's
    signature check
  for:
  - what
- id: redeem-bad
  call: '0x05c892e95183eb9660d6eea5b4baa54015874d53'
  fn: redeem((uint256,bytes))(uint256)
  args:
  - - 209913
    - '0x8d3d901ce28120d093c6dbd250e38c55b1d7720c3aefe968fa074cfcbec3a093379cb29f098f5fe86e821c921faca0cf20a6b72605a1521937bfd9bcb4b8bf511b'
  from: '0xa9a5e68eb5756d86fa4e011ae99ccd8514c2fbc4'
  override:
    '0x72b3b26848a30d3d76e5b67959a365b6ad388c49':
      code: '0x60003560e01c80634864d8d91461005c5780635bf5d54c1461005c57806391d1485414610032578063707a73b114610086575b7f000000000000000000000000000000000000000000000000000000000000000160005260206000f35b7f000000000000000000000000000000000000000000000000000000000000000560005260206000f35b7f000000000000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signature not valid
  says: 'the same redeem with the signature''s v value flipped reverts: the stored-signer comparison rejects a signature
    that recovers elsewhere'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05c892e9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the redeem transaction is in block 14,313,118, whose header timestamp 1,646,298,282
    read through the gateway is 2022-03-03, not February 2024; the card should say the redeem succeeded in March
    2022 (the card was edited after this answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The EthereumTowers mint proxy''s redeem checks an ECDSA signature against a stored, owner-replaceable
    signer (slot 3, changeServiceAddress owner-gated, owner a live EOA at nonce 460). PQ-17 migration notice, INFORMATIONAL:
    redeem stops only if the signer''s account takes real code; an EIP-7702 delegation still recovers; a historical
    signature still passes (stubbed re-run) and a flipped-v reverts. Re-rated from LOW: value and activity never
    change a migration notice''s rating. Correction I made per the refuter: evidence-2''s date is March 2022 (block
    14,313,118''s timestamp), not February 2024; refute-before-edit.json kept, draft corrected, review.submit re-accepted,
    card check accepted (verify.json).'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md settles every claim: redeem recovers with all-gas ecrecover and must equal slot 3's signer the owner can replace; a historical signature passes and a flipped-v reverts at the block."
  claims: "b058415c744dc4b4cad9f20ab2587525cbe7c07ccd10b78b77aa231209f4bc4d"
related: []
---

## What happens

Redeem mints an EthereumTowers NFT after checking an ECDSA signature against a signer the owner can replace. A historical signature still passes that check at the block. If the signer's account takes real code, redeem stops until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0x05c892e95183eb9660d6eea5b4baa54015874d53#code) verifies each redeem signature with ecrecover against the signer address it stores.
- A [redeem transaction](https://etherscan.io/tx/0x45219e6838e1a4016a07efb9452296c681cb715f65bca47f0f7f40495226dcd4) succeeded in March 2022 and minted token 209913 on the NFT contract.

## Reviewer notes

### Mechanism

redeem requires the service to be enabled, the token count to be under MAX_ITEMS_IN_TOWER, the service's stage to equal the mint contract's active stage, and the caller to hold the role the contract maps to the current stage (the owner remaps that role). It then requires the paid value to equal the mint contract's stage price, hashes an EIP-712 structure over the token id in the domain name EthereumTower, recovers with ecrecover and forwards all remaining gas to it, and requires the recovered address to equal the address in storage slot 3's bits 8-167; a mismatch reverts. On a match it calls mintByAdmin on the mint contract, whose address it reads from storage slot 4, and raises the count. changeServiceAddress, callable only by the stored owner, writes a new address into those bits. At the block the signer is 0x641f67bc77571cf5024df760259bbb74cc3edd89, an account with no code that has never sent a transaction; the study's tables hold 886 signed redeems recovered to it, the last in February 2024, and no transaction called the contract in the 90 days to the block. The signature check still accepts that signer's signature, shown by re-running a historical redeem with the mint contract's answers stubbed; the stub replaced the stage, price and role answers and the mint call, which a read-only call cannot pay for.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the code gives the precompile staticcall the GAS opcode, all remaining gas (check ec).
- Ruled out: an ERC-1271 path that would keep working for a signer with code: none; the code compares the recovered address with the stored one (checks compare, redeem-bad).
- Ruled out: the mint path being closed for good: it is enabled, 884 of its 2,194 tokens are minted, the stages match, and the signature check still passes with a historical signature (checks active, count, cap, stage, nft-stage, redeem-ok).
- Ruled out: this address being unused code: it holds 0.05 ETH and a real redeem minted through it in March 2022 (checks bal, tx1, mint-log).
- Ruled out: a second path that mints or moves ETH without the signature: the runtime code's external calls are redeem's calls to the mint contract (its stage, price, role and mint functions) and the owner-gated withdrawal's transfer, which reverts for a non-owner (check withdraw-revert).
- Ruled out: a sender-gas-limit failure: no replay of this code is in the study's tables, and the recovery forwards all remaining gas, so the sender's own limit is not the failure mode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
