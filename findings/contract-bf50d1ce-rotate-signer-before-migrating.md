---
id: contract-bf50d1ce-rotate-signer-before-migrating
format: 2
title: The Pit Genesis presale mints fail if its whitelist signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Presale mints stop if the signer's account takes real code; the owner can replace the signer with
  a direct call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  code: bytecode
  code_url: https://etherscan.io/address/0xbf50d1ce435322d801fd2e47e88d94de1488aa61#code
  proxy_of: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6a66347950d8598c95ab2eef67a4acd60f7f226f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the presale signer with setSignerAddress before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: name()(string)
  is: The Pit Genesis
  says: name() returns The Pit Genesis
  for:
  - notes
- id: signer
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: signerAddress()(address)
  is: '0xebd816fadb1342f33b237a12c9717578a6f9ced2'
  says: signerAddress() returns the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  slot: '0x100'
  is: '0x000000000000000000000000ebd816fadb1342f33b237a12c9717578a6f9ced2'
  says: slot 0x100 holds the signer address
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xebd816fadb1342f33b237a12c9717578a6f9ced2'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xebd816fadb1342f33b237a12c9717578a6f9ced2'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: owner
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: owner()(address)
  is: '0x7d10745639984d568284c322ba638dd2abb31375'
  says: owner() returns the account that can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x7d10745639984d568284c322ba638dd2abb31375'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x7d10745639984d568284c322ba638dd2abb31375'
  min: 1
  says: the owner account has sent transactions, so its key is live
  for:
  - action
- id: stage
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: stage()(uint256)
  is: 2
  says: stage() returns 2 at the block
  for:
  - evidence-3
  - what
- id: total
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: totalSupply()(uint256)
  is: 800
  says: totalSupply() returns 800 at the block
  for:
  - evidence-3
- id: max
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: MAX_ELEMENTS()(uint256)
  is: 1000
  says: the mint cap read by the mint functions is 1000
  for:
  - evidence-3
- id: presale-closed
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x13e8737b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: Stage is not PreSale
  says: preSaleMint reverts at the block because the stage is not PreSale
  for:
  - evidence-3
  - what
- id: presale-selector
  selector: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  fn: preSaleMint(address,uint256,uint8,bytes32,bytes32)
  says: the implementation has preSaleMint
  for:
  - what
- id: isvalid-selector
  selector: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  fn: isValidAccessMessage(address,uint8,bytes32,bytes32)
  says: the implementation has isValidAccessMessage
  for:
  - what
- id: isvalid
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: isValidAccessMessage(address,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 28
  - '0x8e423b7a54ec25926c4764186eaa52f61dc15cff8f9f0c770071349f1914e2c7'
  - '0x1b2f0a5ffec254e923877a62f783dd559007f0e9f191de97a085163c731ac846'
  override:
    '0xbf50d1ce435322d801fd2e47e88d94de1488aa61':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000100': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: with slot 0x100 set to the caller's address, a matching signature returns true
  for:
  - evidence-1
  - what
- id: isvalid-no
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  fn: isValidAccessMessage(address,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 28
  - '0x8e423b7a54ec25926c4764186eaa52f61dc15cff8f9f0c770071349f1914e2c7'
  - '0x1b2f0a5ffec254e923877a62f783dd559007f0e9f191de97a085163c731ac846'
  is: false
  says: the same signature returns false against the signer stored at the block
  for:
  - notes
- id: presale-sig
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x13e8737b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c8e423b7a54ec25926c4764186eaa52f61dc15cff8f9f0c770071349f1914e2c71b2f0a5ffec254e923877a62f783dd559007f0e9f191de97a085163c731ac846'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0xbf50d1ce435322d801fd2e47e88d94de1488aa61':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000100': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000102': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Value below price
  says: with the signer slot set to the caller and stage 0, the signature passes and the call stops at the price
    check
  for:
  - evidence-1
  - what
- id: presale-whitelist
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x13e8737b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c8e423b7a54ec25926c4764186eaa52f61dc15cff8f9f0c770071349f1914e2c71b2f0a5ffec254e923877a62f783dd559007f0e9f191de97a085163c731ac846'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0xbf50d1ce435322d801fd2e47e88d94de1488aa61':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000102': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Stage is PreSale and address not on whitelist
  says: the same call against the stored signer reverts on the whitelist check
  for:
  - evidence-1
  - justification
  - what
- id: presale-other
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x13e8737b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c8e423b7a54ec25926c4764186eaa52f61dc15cff8f9f0c770071349f1914e2c71b2f0a5ffec254e923877a62f783dd559007f0e9f191de97a085163c731ac846'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0xbf50d1ce435322d801fd2e47e88d94de1488aa61':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000100': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x0000000000000000000000000000000000000000000000000000000000000102': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Stage is PreSale and address not on whitelist
  says: the same signature from another caller fails the whitelist check
  for:
  - what
- id: set-signer-owner
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x046dc1660000000000000000000000002222222222222222222222222222222222222222'
  from: '0x7d10745639984d568284c322ba638dd2abb31375'
  is: 0x
  says: a call from the owner to setSignerAddress succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-other
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x046dc1660000000000000000000000002222222222222222222222222222222222222222'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner is refused by setSignerAddress
  for:
  - action
  - evidence-2
  - justification
- id: set-stage-owner
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x11f8e6780000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7d10745639984d568284c322ba638dd2abb31375'
  is: 0x
  says: a call from the owner to setSaleStage(0) succeeds at the block
  for:
  - evidence-2
  - evidence-3
- id: set-stage-other
  call: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  data: '0x11f8e6780000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller other than the owner is refused by setSaleStage
  for:
  - evidence-2
- id: setsigner-selector
  selector: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  fn: setSignerAddress(address)
  says: the implementation has setSignerAddress
  for:
  - action
  - evidence-2
- id: setsale-selector
  selector: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  fn: setSaleStage(uint256)
  says: the implementation has setSaleStage
  for:
  - evidence-2
- id: no1271
  selector: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  has: 90855afa
  says: the signature check runs a staticcall with all remaining gas
  for:
  - notes
- id: compare
  bytecode: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  has: 610100546001600160a01b03908116911614
  says: the recovered address is compared with the address in slot 0x100
  for:
  - evidence-1
- id: prefix
  bytecode: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code builds the Ethereum Signed Message prefix before the recovery
  for:
  - notes
- id: max-slot
  storage: '0xbf50d1ce435322d801fd2e47e88d94de1488aa61'
  slot: '0xfc'
  is: '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: slot 0xfc holds the mint cap of 1000
  for:
  - evidence-3
- id: cap-check
  bytecode: '0x904988494f72c6fd37d9f33e964c7c05f067c959'
  has: 60fc549091506116988383612b3b565b1115
  says: the mint helper compares the new supply against slot 0xfc
  for:
  - evidence-3
- id: admin-owner
  call: '0x6a66347950d8598c95ab2eef67a4acd60f7f226f'
  fn: owner()(address)
  is: '0x7d10745639984d568284c322ba638dd2abb31375'
  says: the proxy admin's owner is the same account as the contract owner
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf50d1ce, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice, covered by the amended text (no unfixed): the Pit Genesis
    presale mint recovers the whitelist signature to the signer in slot 0x100 with no ERC-1271 fallback; the owner
    without code can call setSignerAddress and setSaleStage directly; stage 2 closes the presale until the owner
    reopens it. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: preSaleMint recovers the whitelist signature to the signer in slot 0x100 with no ERC-1271 fallback, the owner without code can call setSignerAddress and setSaleStage directly, and stage 2 closes the presale; the owner can rotate the key and the amended text covers it, so no unfixed field; no other card covers this contract."
  claims: "13d71c280be5f15ea8a636e198c984a3446414a8a84ebdd9b2bd309aa6666d89"
related: []
---

## What happens

This contract's presale mint takes a whitelist signature bound to the buyer and requires recovery to the stored signer. If the signer's account takes real code, presale mints fail; the owner can replace the signer. An EIP-7702 delegation still recovers. Stage is 2 at the block, so presale is closed.

## Evidence

- The [contract](https://etherscan.io/address/0xbf50d1ce435322d801fd2e47e88d94de1488aa61#code) stores the whitelist signer in slot 0x100; preSaleMint requires the buyer's signature to recover to it and has no ERC-1271 fallback.
- The [owner](https://etherscan.io/address/0x7D10745639984d568284c322bA638dD2abB31375), an account without code, can replace the signer with setSignerAddress and reopen the presale with setSaleStage.
- At the [contract](https://etherscan.io/address/0xbf50d1ce435322d801fd2e47e88d94de1488aa61#code) stage is 2 and 800 tokens are minted against a limit of 1000, so the presale is closed until the owner reopens it.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0x90498849 (11,501 bytes). preSaleMint (0x13e8737b) requires stage == 0 from slot 0x102 and calls isValidAccessMessage(msg.sender, v, r, s) (0x32624114). That function builds the Ethereum Signed Message hash of keccak256(address(this) || msg.sender), staticcalls ecrecover (address 1) with all remaining gas, and returns true only when the recovered address equals the address in slot 0x100 (signerAddress()). setSignerAddress(address) (0x046dc166) requires msg.sender == the owner in slot 0xc9 and writes slot 0x100; setSaleStage(uint256) (0x11f8e678) is also onlyOwner and writes slot 0x102. At the block the owner is 0x7D10745639984d568284c322bA638dD2abB31375 (no code, nonce 19), the signer is 0xEbD816fadB1342F33B237a12c9717578a6f9cED2 (no code, nonce 0), stage is 2, totalSupply is 800 and MAX_ELEMENTS is 1000; preSaleMint reverts with Stage is not PreSale. Both ERC-1271 selectors are absent. The owner can replace the signer by a direct call, so the key can be rotated before or after the signer's account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: both isValidSignature selectors (0x1626ba7e and 0x20c13b0b) are absent from the implementation, and isValidAccessMessage only recovers ECDSA.
- Ruled out: a fixed gas amount below 6,100 on the recovery: the ecrecover staticcall is given GAS (all remaining gas), not a literal.
- Ruled out: a fixed signer key: setSignerAddress(address) is present and onlyOwner; an eth_call from the owner succeeds at the block and a call from another address reverts with Ownable: caller is not the owner.
- Ruled out: an upgrade-only key: the owner can call setSignerAddress directly; the proxy admin's owner is the same account, so an upgrade is a second way.
- Ruled out: a path closed for good: stage is 2 at the block and preSaleMint reverts with Stage is not PreSale, but setSaleStage(0) succeeds from the owner and totalSupply (800) is below the cap (1000).
- Ruled out: a signature rechecked after another party acted on it: the buyer's signature is checked in the same preSaleMint call that mints, like a quote.
- Ruled out: a 2,300-gas transfer or funds lock: preSaleMint is payable and reverts on failure; no funds are locked by the signer migration.
- Ruled out: an EIP-7702 delegation on the signer: it is not real code and still recovers; the signer has no code or delegation at the block.
- Ruled out: other copies: the dossier has copies 1; the implementation address 0x90498849 is not used on its own (an earlier row for it was removed as not-in-use) and this card is about the proxy.
- Ruled out: no verified source; the card rests on runtime bytecode and calls at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
