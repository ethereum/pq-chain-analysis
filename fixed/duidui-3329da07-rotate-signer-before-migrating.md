---
id: duidui-3329da07-rotate-signer-before-migrating
format: 2
title: Dui Dui whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  name: DuiDui
  code: verified
  code_url: https://etherscan.io/address/0x3329da078eb15eeaf46858535d03f627626de9c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b9b2e3b6f171c4506383d1d2d47db859a9d4002'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before reopening the whitelist stage if the current signer's account takes
  real code.
evidence_level: source
checks:
- id: wlmint
  source: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  file: src/DuiDui.sol
  lines:
  - 69
  - 81
  has: if (!_verifySignature(msg.sender, signature)) revert SignerMismatch();
  says: whitelistMint mints only when the signature over the caller checks out
  for:
  - evidence-1
  - what
- id: verify
  source: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  file: src/DuiDui.sol
  lines:
  - 214
  - 221
  has: return _signer == keccak256(abi.encodePacked(account))
  says: the recovered address is compared with the stored signer, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  file: src/DuiDui.sol
  lines:
  - 141
  - 143
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: setstage
  source: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  file: src/DuiDui.sol
  lines:
  - 121
  - 125
  has: function setStage(Stage newStage) external onlyOwner {
  says: the owner can set the current phase's stage, including WHITELIST
  for:
  - action
  - evidence-2
- id: pubmint
  source: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  file: src/DuiDui.sol
  lines:
  - 86
  - 96
  has: if (configs[phase].mintStage != Stage.PUBLIC) revert InvalidMintStage();
  says: publicMint mints without a signature during the PUBLIC stage
  for:
  - what
- id: withdraw
  source: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  file: src/DuiDui.sol
  lines:
  - 184
  - 187
  has: function withdraw() external onlyOwner {
  says: only the owner can withdraw the ETH the contract holds
  for:
  - whose
- id: signer
  call: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  fn: signer()(address)
  is: '0xebd421708b708df9de3b1d3d5796fb39131aceb7'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xebd421708b708df9de3b1d3d5796fb39131aceb7'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  fn: owner()(address)
  is: '0x7b9b2e3b6f171c4506383d1d2d47db859a9d4002'
  says: the owner that can call setSigner and setStage
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x7b9b2e3b6f171c4506383d1d2d47db859a9d4002'
  min: 4
  says: the owner has sent transactions, so it is a live key
  for:
  - justification
- id: phase
  call: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  fn: phase()(uint8)
  is: 0
  says: the current phase is ONE
  for:
  - evidence-2
  - what
- id: config
  call: '0x3329da078eb15eeaf46858535d03f627626de9c7'
  fn: configs(uint8)(uint8,uint64,uint64)
  args:
  - 0
  is:
  - 2
  - 560
  - 5
  says: phase ONE is in the PUBLIC stage (2), with 5 of 560 minted
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3329da078eb15eeaf46858535d03f627626de9c7'
  is: 100000000000000000
  says: the contract holds 0.1 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3329da07, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dui Dui (verified): the one-mint-per-address whitelist mint accepts only an ECDSA signature (solady
    recover) from the stored signer, which the live owner replaces with setSigner; no ERC-1271. Dormant (phase ONE
    in its public stage) but the owner can reopen it with setStage; publicMint and the owner''s mintRemaining need
    no signature, so only the whitelist mint stops. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Dui Dui (verified): the one-mint-per-address whitelist mint accepts only an ECDSA signature (solady recover) from the stored signer, which the live owner replaces with setSigner; no ERC-1271. Dorma..."
  claims: "fd98f7cedc800c5478ec82710e13bf7e3ec99f4a6a05cd9948a89798a9daa112"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DuiDui: whitelistMint needs the stored signer's ECDSA; the owner can setSigner and reopen the stage, which is dormant in PUBLIC with 0.1 ETH of owner-withdrawable proceeds."
  claims: "fd98f7cedc800c5478ec82710e13bf7e3ec99f4a6a05cd9948a89798a9daa112"
related: []
---

## What happens

Dui Dui's whitelist mint lets an address mint one token when a stored signer key has signed that address with ECDSA. If that key's account takes real code, the mint refuses; an EIP-7702 delegation keeps working. The whitelist stage is closed at the block: public minting, with no signature, is open.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x3329da078eb15eeaf46858535d03f627626de9c7#code) requires the stored signer to have signed the caller's address; the owner can replace it with setSigner.
- [The contract](https://etherscan.io/address/0x3329da078eb15eeaf46858535d03f627626de9c7#readContract) is in its public stage at the block; the owner can switch back to the whitelist stage with setStage.

## Reviewer notes

### Mechanism

whitelistMint (DuiDui.sol, lines 69-81) requires the current phase's stage to be WHITELIST, the exact price, and _verifySignature(msg.sender, signature), which recovers the signer of the Ethereum signed message hash of keccak256(caller) with solady ECDSA.recover and compares it with the stored _signer (lines 214-221). solady's recover reverts with InvalidSignature when the precompile returns nothing, so under EIP-8151 a signer with real code makes every whitelist mint revert. setSigner (lines 141-143) is onlyOwner and replaces _signer; the owner is an account without code that has sent transactions. At block 26,438,999 the phase is ONE and its stage is PUBLIC (2), with 5 of 560 minted, so whitelistMint reverts with InvalidMintStage today; setStage (lines 121-125, onlyOwner) can set WHITELIST again, so the path is dormant, not closed. publicMint (lines 86-96) mints without a signature to any caller that is tx.origin, and mintRemaining (lines 101-106) lets the owner mint the rest of a phase to itself; neither needs the signer. What stops is only the signed one-per-address whitelist mint. The 0.1 ETH held is mint proceeds that only the owner can withdraw (lines 184-187).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only compares the recovered address (lines 214-221).
- Ruled out: a closed path: the stage is PUBLIC at the block, but the live owner can set WHITELIST again with setStage, so the signed path is dormant.
- Ruled out: a rated finding: the recovery forwards all gas (solady recover uses gas()), and no other party holds a signature that is checked later; the signer is an account without code at the block.
- Ruled out: a team name: the source has no @author or copyright line naming a team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
