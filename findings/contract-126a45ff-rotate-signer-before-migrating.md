---
id: contract-126a45ff-rotate-signer-before-migrating
format: 2
title: Item crafting stops if the validator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Craft calls trust one stored key; if that account takes real code, signatures fail until an operator
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  project: applied-primate
  code: bytecode
  code_url: https://etherscan.io/address/0x126a45ffc33c67d979ccbcdc598d0764660a01cb#code
  proxy_of: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  copies: 2
  family: 5a303a65ffac66c0b32e7d92e31702a4
  upgradeable: 'yes'
  admin: '0xcc00d191f77f5d9685b651cd88b54ca9623ae974'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 63
impact: liveness
action: Have the operator account replace the validator with setValidatorAddress before the validator's account
  takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: name()(string)
  is: AppliedPrimate Equipment
  says: the token's name on chain
  for:
  - project
- id: baseuri
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: baseURI()(string)
  is: https://api.appliedprimate.dev/equipment/metadata/
  says: the metadata host names the project
  for:
  - project
- id: validator
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: validatorAddress()(address)
  is: '0x46d65c1e25f41ef120d314a27cf41f343e07ca7d'
  says: the validator address the contract stores
  for:
  - justification
  - what
- id: slot
  storage: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  slot: '0x1c5'
  is: '0x00000000000000000000000046d65c1e25f41ef120d314a27cf41f343e07ca7d'
  says: the validator address sits in storage slot 0x01c5
  for:
  - evidence-2
- id: validatorcode
  code: '0x46d65c1e25f41ef120d314a27cf41f343e07ca7d'
  is: empty
  says: the validator's account has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: validatornonce
  nonce: '0x46d65c1e25f41ef120d314a27cf41f343e07ca7d'
  is: 0
  says: the validator has never sent a transaction
  for:
  - notes
- id: startingtoken
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: startingTokenId()(uint256)
  is: 5320
  says: the starting token id at the block is 5320
  for:
  - what
- id: nextfree
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: exists(uint256)(bool)
  args:
  - 5321
  is: false
  says: token 5321, the next id the craft would mint, does not exist
  for:
  - what
- id: nextmint
  bytecode: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  has: 6101c6546001610e6a9190614336565b9050610e768882612454565b60008181526101c360205260409020610e8f8a8261438f565b506101c68054906000610ea18361431d565b91905055
  says: the craft mints startingTokenId + 1 and increments that slot
  for:
  - what
- id: recover
  bytecode: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  has: 606081018690526080810185905260019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile with all remaining gas
  for:
  - notes
- id: compare
  bytecode: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  has: 5b6101c5549091506001600160a01b03808316911614
  says: the recovered address is compared with the address in slot 0x01c5
  for:
  - evidence-2
  - justification
  - what
- id: craft
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  data: '0x168ade4e00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000002f12283d3357e14a9abf56c96458ef2869c22bf2000000000000000000000000000000000000000000000000000000000000020059cea23c876ce8c75d1c05d1bf1d9722b04ea0b3feae75e18112c218051122b50000000000000000000000000000000000000000000000000000000064e69c6e00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000803000000000000000000000000000000000000000000000000000000000000022500000000000000000000000000000000000000000000000000000000000000bc00000000000000000000000000000000000000000000000000000000000004470000000000000000000000000000000000000000000000000000000000000278000000000000000000000000000000000000000000000000000000000000004668747470733a2f2f64356d646d707366696a7671622e636c6f756466726f6e742e6e65742f466c616d696e672048616d6d65725f313639323833313332363835382e6a736f6e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a337ad5c7aa3876a1d837e373e2f0449ece39d50414bb3ce2fbd0928541fe764780b596fc13350d99013fb9337a1c637d341c3ce56b141ab88596d2b4802180b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2f12283d3357e14a9abf56c96458ef2869c22bf2'
  at: 17980529
  is: 0x
  says: the real craft call is accepted with the validator's signature
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  data: '0x168ade4e00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000002f12283d3357e14a9abf56c96458ef2869c22bf2000000000000000000000000000000000000000000000000000000000000020059cea23c876ce8c75d1c05d1bf1d9722b04ea0b3feae75e18112c218051122b50000000000000000000000000000000000000000000000000000000064e69c6e00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000803000000000000000000000000000000000000000000000000000000000000022500000000000000000000000000000000000000000000000000000000000000bc00000000000000000000000000000000000000000000000000000000000004470000000000000000000000000000000000000000000000000000000000000278000000000000000000000000000000000000000000000000000000000000004668747470733a2f2f64356d646d707366696a7671622e636c6f756466726f6e742e6e65742f466c616d696e672048616d6d65725f313639323833313332363835382e6a736f6e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a337ad5c7aa3876a1d837e373e2f0449ece39d50414bb3ce2fbd0928541fe764780b596fc13350d99013fb9337a1c637d341c3ce56b141ab88596d2b4802180b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2f12283d3357e14a9abf56c96458ef2869c22bf2'
  at: 17980529
  override:
    '0x126a45ffc33c67d979ccbcdc598d0764660a01cb':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000001c5': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: the same call reverts when the stored validator is a different address
  for:
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0x6bf872b08784aae38fd5595da78785450c202ee89304d93993787b56092640be'
  to: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  ok: true
  says: the craft transaction succeeded on chain
  for:
  - evidence-1
- id: burnlogs
  logs: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000002f12283d3357e14a9abf56c96458ef2869c22bf2'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 17980530
  to: 17980530
  count: 5
  says: five items the caller owned were burned
  for:
  - evidence-1
  - what
- id: mintlog
  logs: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000002f12283d3357e14a9abf56c96458ef2869c22bf2'
  from: 17980530
  to: 17980530
  count: 1
  has: '0x0000000000000000000000000000000000000000000000000000000000001389'
  says: one new item was minted to the caller
  for:
  - evidence-1
  - what
- id: expired
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  data: '0x168ade4e00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000002f12283d3357e14a9abf56c96458ef2869c22bf2000000000000000000000000000000000000000000000000000000000000020059cea23c876ce8c75d1c05d1bf1d9722b04ea0b3feae75e18112c218051122b50000000000000000000000000000000000000000000000000000000064e69c6e00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000803000000000000000000000000000000000000000000000000000000000000022500000000000000000000000000000000000000000000000000000000000000bc00000000000000000000000000000000000000000000000000000000000004470000000000000000000000000000000000000000000000000000000000000278000000000000000000000000000000000000000000000000000000000000004668747470733a2f2f64356d646d707366696a7671622e636c6f756466726f6e742e6e65742f466c616d696e672048616d6d65725f313639323833313332363835382e6a736f6e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a337ad5c7aa3876a1d837e373e2f0449ece39d50414bb3ce2fbd0928541fe764780b596fc13350d99013fb9337a1c637d341c3ce56b141ab88596d2b4802180b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2f12283d3357e14a9abf56c96458ef2869c22bf2'
  reverts_with: Signature has expired
  says: the signed message carries a deadline
  for:
  - notes
- id: nonceused
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  data: '0x168ade4e00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000002f12283d3357e14a9abf56c96458ef2869c22bf2000000000000000000000000000000000000000000000000000000000000020059cea23c876ce8c75d1c05d1bf1d9722b04ea0b3feae75e18112c218051122b50000000000000000000000000000000000000000000000000000000064e69c6e00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000803000000000000000000000000000000000000000000000000000000000000022500000000000000000000000000000000000000000000000000000000000000bc00000000000000000000000000000000000000000000000000000000000004470000000000000000000000000000000000000000000000000000000000000278000000000000000000000000000000000000000000000000000000000000004668747470733a2f2f64356d646d707366696a7671622e636c6f756466726f6e742e6e65742f466c616d696e672048616d6d65725f313639323833313332363835382e6a736f6e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a337ad5c7aa3876a1d837e373e2f0449ece39d50414bb3ce2fbd0928541fe764780b596fc13350d99013fb9337a1c637d341c3ce56b141ab88596d2b4802180b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2f12283d3357e14a9abf56c96458ef2869c22bf2'
  at: 17980530
  reverts_with: Already used nonce
  says: each salt can be used once
  for:
  - notes
- id: operator
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x523a704056dcd17bcf83bed8b68c59416dac1119be77755efe3bde0a64e46e0c'
  - '0x3f7906d1bba4911dffc3fa1f97f7fef4a5a3034c'
  is: true
  says: the operator account holds the operator role
  for:
  - action
  - evidence-3
  - what
- id: opmember
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x523a704056dcd17bcf83bed8b68c59416dac1119be77755efe3bde0a64e46e0c'
  - 0
  is: '0x3f7906d1bba4911dffc3fa1f97f7fef4a5a3034c'
  says: it is the only account in the operator role
  for:
  - evidence-3
- id: rotateset
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: setValidatorAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3f7906d1bba4911dffc3fa1f97f7fef4a5a3034c'
  is: 0x
  says: the operator can replace the validator address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: notothers
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: setValidatorAddress(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'AccessControl: account 0x1111111111111111111111111111111111111111 is missing role 0x523a704056dcd17bcf83bed8b68c59416dac1119be77755efe3bde0a64e46e0c'
  says: an account without the operator role cannot replace it
  for:
  - action
  - evidence-3
- id: writeslot
  bytecode: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  has: 5b6101c580546001600160a01b0319166001600160a01b0392909216919091179055
  says: setValidatorAddress writes the new address into slot 0x01c5
  for:
  - action
- id: erc1271a
  selector: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 check is in the code
  for:
  - notes
- id: erc1271b
  selector: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 check is in the code
  for:
  - notes
- id: nopause
  selector: '0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344'
  fn: paused()(bool)
  absent: true
  says: the code has no pause function
  for:
  - what
- id: owner
  call: '0x126a45ffc33c67d979ccbcdc598d0764660a01cb'
  fn: owner()(address)
  is: '0xcc00d191f77f5d9685b651cd88b54ca9623ae974'
  says: the holder of the admin role at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-126a45ff-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy 0x126a45ff runs implementation 0x16e853b2b6f172c9cf4fcf6cfe390c0fc2601344 (EIP-1967 slot
    read at the block; unverified code). The craft path recovers a signature and requires it to equal the stored
    validator in slot 0x1c5, so once that account takes real code every craft reverts until the sole OPERATOR_ROLE
    holder calls setValidatorAddress; the owner holds DEFAULT_ADMIN_ROLE and could grant itself the role. The path
    is live at the block: no pause, the validator is set, and the next craft would mint token 5321, which does not
    exist. PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW. One correction round: the first refuter
    showed what-1 did not state the path''s state and that two selector checks read the proxy rather than the implementation;
    both were corrected and a fresh refuter read the card cold and agreed. The code is unverified, so the card is
    a candidate at bytecode evidence; project applied-primate rests on the on-chain name and baseURI host. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the craft path recovers with ecrecover and requires the stored validator, the path is live with the validator set and token 5321 unminted, and setValidatorAddress is role-gated with a live role holder."
  claims: "b18e39c55d8917d0d4c12425aa8bea8bccb79621ba88b72ec9aafcf1d9a4b5e1"
related: []
---

## What happens

Crafting is live: no pause, the validator is set, next craft mints token 5321, which does not exist; the operator's setValidatorAddress is the setter. A craft burns the caller's items and mints one when the validator signs. If that account takes real code, crafts fail until an operator replaces it.

## Evidence

- A real [craft transaction](https://etherscan.io/tx/0x6bf872b08784aae38fd5595da78785450c202ee89304d93993787b56092640be) burned five of the caller's items and minted one new item, accepted on the validator's signature.
- The [contract](https://etherscan.io/address/0x126a45ffc33c67d979ccbcdc598d0764660a01cb#code) compares the recovered address with the stored validator; replacing that stored address in a simulation makes the same call revert.
- The validator's account has no code; the [operator](https://etherscan.io/address/0x3f7906d1bba4911dffc3fa1f97f7fef4a5a3034c) can replace it with setValidatorAddress, and other callers revert.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler as a lead. The craft entry (selector 0x168ade4e, body at 0x0c20) takes (uint256[] tokenIds, bytes metadata, address to, bytes signature, uint256 salt, uint256 deadline). It requires deadline > block.timestamp and usedNonces[salt] unset (mapping at slot 0x01c4), hashes the token ids as words, an address argument, the salt and the deadline, prefixes that hash as an eth_sign message (the 0x1945 prefix at 0x233b) and recovers the signer with ECDSA.recover, a staticcall to precompile 1 that forwards all remaining gas (0x3528). The recovered address must equal the address in slot 0x01c5, which validatorAddress() returns; otherwise the call reverts Invalid signature. It then marks the salt used, requires the caller to own each token id (revert Not owner), burns them and mints token startingTokenId + 1, incrementing slot 0x01c6 (5320 at the block, so the next craft mints 5321, which does not exist). setValidatorAddress (selector 0x9f8c2440, body 0x1794) loads the role hash at code offset 0x497a (OPERATOR_ROLE), checks it on msg.sender and writes the new address into slot 0x01c5. A second signed entry, selector 0xea423e8f, recovers a signature and compares it with the same slot. An EIP-7702 delegation still recovers; only real code stops it. The study's table records 320 recoveries by this key, the last at block 23,096,936.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a validator with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's 18,966 bytes.
- Ruled out: A fixed gas amount for the recovery: the staticcall to precompile 1 passes all remaining gas, so this is not a fixed-gas path.
- Ruled out: A key that is unset or already has code: slot 0x01c5 holds 0x46d65c1e25f41ef120d314a27cf41f343e07ca7d, an account with no code and no sent transaction at the block.
- Ruled out: A path that is closed: the implementation has no pause, and the validator can be replaced by the operator role holder (setValidatorAddress succeeds from 0x3f7906d1..., other callers revert). The signature's deadline and salt are set by the validator when it signs, so they do not close the path.
- Ruled out: A signature another party acted on before it is checked: the validator's signature is checked in the same call that uses it (the craft), so this is not a voucher checked later.
- Ruled out: A copy that changes this reading: one other address runs the same code (the study's family); its state is not read here, and this card is about 0x126a45ffc33c67d979ccbcdc598d0764660a01cb alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
