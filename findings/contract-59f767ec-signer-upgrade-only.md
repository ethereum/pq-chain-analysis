---
id: contract-59f767ec-signer-upgrade-only
format: 2
title: "DOT stakers can't get their Ankr bonds if the pool's one signer takes real code"
status: confirmed
severity: HIGH
justification: "If the signer takes real code, stakers can't mint what they are owed; only the live Safe's upgrade prevents it."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  project: ankr
  label: 'Ankr: DOT pool'
  code: bytecode
  code_url: https://etherscan.io/address/0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e#code
  proxy_of: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x06bc821b2c200968512a4bb4a1636e768088b13c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Have the admin Safe upgrade the proxy to replace the stored consensus signer before that account takes real code."
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000010718f989bcc7b521d5e877b102329d94bc4e1c'
  says: the EIP-1967 implementation slot holds 0x010718f9
  for:
  - notes
- id: admin-slot
  storage: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000006bc821b2c200968512a4bb4a1636e768088b13c'
  says: the EIP-1967 admin slot holds ProxyAdmin 0x06bc821b
  for:
  - action
  - evidence-2
  - justification
- id: admin-owner
  call: '0x06bc821b2c200968512a4bb4a1636e768088b13c'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the ProxyAdmin owner is 0xA3464e1b
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe requires 3 signatures
  for:
  - action
  - evidence-2
  - justification
- id: safe-nonce
  call: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  fn: nonce()(uint256)
  is: 79
  says: the owner Safe has executed 79 transactions
  for:
  - action
- id: upgrade-sel
  selector: '0x06bc821b2c200968512a4bb4a1636e768088b13c'
  fn: upgrade(address,address)
  says: ProxyAdmin carries upgrade(address,address) 0x99a88ec4
  for:
  - action
  - evidence-2
  - justification
- id: signer-slot
  storage: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  slot: '0xfc'
  is: '0x000000000000000000000000098c562c57330edef0b4b906da54951569c181dc'
  says: slot 252 holds the consensus signer 0x098c562c...81dc
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x098c562c57330edef0b4b906da54951569c181dc'
  is: empty
  says: the consensus signer account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x098c562c57330edef0b4b906da54951569c181dc'
  is: 4
  says: the consensus signer has sent 4 transactions
  for:
  - notes
- id: claimbonds-sel
  selector: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  fn: claimBonds(address,uint256,uint256,uint256,address,bytes)
  says: the implementation carries claimBonds 0x1cdbbf9b
  for:
  - what
  - whose
- id: claimfutures-sel
  selector: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  fn: claimFutures(address,uint256,uint256,uint256,address,bytes)
  says: the implementation carries claimFutures 0x4f60f52f
  for:
  - what
- id: ecrecover
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature check calls ecrecover (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: slot252-compare
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: 60fc549091506001600160a01b03166111a78285611373565b6001600160a01b03161498
  says: the code loads slot 252 and compares the recovered signer with it
  for:
  - evidence-1
  - justification
  - what
- id: claimbonds-verify
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: '61047686868685878661114956'
  says: claimBonds calls the shared signature check
  for:
  - evidence-1
- id: claimfutures-verify
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: '61062386868685878661114956'
  says: claimFutures calls the shared signature check
  for:
  - evidence-1
- id: mint-shares
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: 63b87db242
  says: claimBonds calls mintSharesTo(address,uint256) 0xb87db242 on the bond
  for:
  - what
  - whose
- id: mint-future
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: 63156e29f6
  says: claimFutures calls mint(address,uint256,uint256) 0x156e29f6 on the future
  for:
  - what
- id: invalid-sig
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: 496e76616c696420636c61696d207369676e6174757265
  says: the code carries the revert text Invalid claim signature
  for:
  - notes
- id: no-1271
  selector: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - notes
- id: init-writes-fc
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: 60fc805487841690831617905560
  says: initialize writes the address in slot 252
  for:
  - action
  - evidence-1
  - justification
- id: init-locked
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: initialize(address,address,address,address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize is locked at the block
  for:
  - action
  - evidence-1
  - justification
- id: changeop-fb
  bytecode: '0x010718f989bcc7b521d5e877b102329d94bc4e1c'
  has: 60fb80546001600160a01b031916
  says: changeOperator writes slot 251 (operator), not slot 252
  for:
  - notes
- id: paused
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: paused()(bool)
  is: false
  says: the pool is not paused at the block
  for:
  - notes
- id: claim-probe
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  data: '0x1cdbbf9b0000000000000000000000005cc56c266143f29a5054b9ae07f3ac3513a7965e00000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000001936d580000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041c7739c6d1e4784fc59411f7a0bf375ed3f082caac78ddd16df934c8eeca32b814ba4255ca218da5be5766b1516d1fc4748821498706dee01d2222c11774368711c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000fc': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with slot 252 replaced by a test signer, claimBonds succeeds for its signature
  for:
  - justification
  - what
  - whose
- id: claim-revert
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  data: '0x1cdbbf9b0000000000000000000000005cc56c266143f29a5054b9ae07f3ac3513a7965e00000000000000000000000000000000000000000000000000000000075bcd1500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000001936d580000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041c7739c6d1e4784fc59411f7a0bf375ed3f082caac78ddd16df934c8eeca32b814ba4255ca218da5be5766b1516d1fc4748821498706dee01d2222c11774368711c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Invalid claim signature
  says: without the override the same claim reverts Invalid claim signature
  for:
  - justification
  - what
- id: valid-probe
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: isClaimValid(address,uint256,uint256,uint256,address,bytes)(bool)
  args:
  - '0x5cc56c266143f29a5054b9ae07f3ac3513a7965e'
  - 123456789
  - 26439000
  - 1
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xc7739c6d1e4784fc59411f7a0bf375ed3f082caac78ddd16df934c8eeca32b814ba4255ca218da5be5766b1516d1fc4748821498706dee01d2222c11774368711c'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000fc': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: isClaimValid returns true for a test signer's signature when slot 252 is replaced
  for:
  - notes
- id: valid-false
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: isClaimValid(address,uint256,uint256,uint256,address,bytes)(bool)
  args:
  - '0x5cc56c266143f29a5054b9ae07f3ac3513a7965e'
  - 123456789
  - 26439000
  - 1
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0xc7739c6d1e4784fc59411f7a0bf375ed3f082caac78ddd16df934c8eeca32b814ba4255ca218da5be5766b1516d1fc4748821498706dee01d2222c11774368711c'
  from: '0x00000000000000000000000000000000000000aa'
  is: false
  says: isClaimValid returns false against the stored consensus signer
  for:
  - notes
- id: docs
  ref: https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx
  says: Ankr's own documentation names this address its polkadotPool
  for:
  - evidence-3
  - project
- id: pool-owner
  call: '0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the pool's owner is the Safe 0xa3464e1b
  for:
  - project
- id: ankr-owner
  call: '0xe95a203b1a91a908f9b9ce46459d101078c2c3cb'
  fn: owner()(address)
  is: '0xa3464e1b86ee6941a600f9f69c61a47322af918f'
  says: the same Safe owns the token 0xe95a203b
  for:
  - project
- id: ankr-name
  call: '0xe95a203b1a91a908f9b9ce46459d101078c2c3cb'
  fn: name()(string)
  is: Ankr Staked ETH
  says: that token is Ankr Staked ETH
  for:
  - project
- id: safe-owners
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  fn: "getOwners()(address[])"
  is: ["0xc63a2dc360707b718c534eec2f6dd09d4dd457c8", "0x922a8affe0a3f6bb8940281c05fc65f4993d64dc", "0x57f9672ba603251c9c03b36cabdbbca7ca8cfcf4", "0x39575f3413c727970e4ed642c27e801fa807dfff", "0xe088d9e0498a83f05871f8c09d6ce820586b0dd9"]
  says: "the Safe's five owners"
  for: [action, justification, notes]
- id: safe-owner-1
  code: "0xc63a2dc360707b718c534eec2f6dd09d4dd457c8"
  is: "delegation"
  says: "this owner is an account with an EIP-7702 delegation, which keeps its key"
  for: [action, justification, notes]
- id: safe-owner-2
  code: "0x922a8affe0a3f6bb8940281c05fc65f4993d64dc"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-3
  code: "0x57f9672ba603251c9c03b36cabdbbca7ca8cfcf4"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-4
  code: "0x39575f3413c727970e4ed642c27e801fa807dfff"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-5
  code: "0xe088d9e0498a83f05871f8c09d6ce820586b0dd9"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2bf91-a1bd-751a-b94e-e060b4bf555c, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim checks ecrecover against slot-252 signer; init locked; ProxyAdmin owned by threshold-3 Safe can upgrade; all checks match."
  claims: "f8b0130f5700e459a5b1e160fb0ab6af927f85470ab54355c1175e5cd55e2673"
---

## What happens

Ankr's DOT pool mints bond shares or future tokens to stakers only on a claim signed by its one stored signer. If that signer's account takes real code, every claim reverts and stakers can't make it vouch. Nothing but an upgrade by the admin Safe replaces the signer.

## Evidence

- [The implementation](https://etherscan.io/address/0x010718f989bcc7b521d5e877b102329d94bc4e1c#code) calls ecrecover and compares the result with the signer in slot 252; initialize, its writer, is locked, so an upgrade replaces it.
- [The stored signer](https://etherscan.io/address/0x098c562c57330edef0b4b906da54951569c181dc) 0x098c…81dc has no code; the proxy admin is a ProxyAdmin owned by a Safe with threshold 3, so the team can upgrade.
- [Ankr's documentation](https://github.com/Ankr-network/ankr-docs/blob/764618a64d51657eaa916a56d4c096488a6fcaf6/pages/staking-extra/staking-smart-contracts.mdx) names this address its polkadotPool.

## Reviewer notes

### Mechanism

Proxy 0x59f767ec659e9fe01ebcf930465e2ad4cc0f208e is an EIP-1967 proxy: the implementation slot holds 0x010718f989bcc7b521d5e877b102329d94bc4e1c (unverified), and the admin slot holds ProxyAdmin 0x06bc821b2c200968512a4bb4a1636e768088b13c, owned by Safe 0xa3464e1b86ee6941a600f9f69c61a47322af918f (threshold 3), whose code carries upgrade(address,address). The implementation has claimBonds 0x1cdbbf9b, claimFutures 0x4f60f52f, initialize 0xf8c8765e and changeOperator 0x06394c9b. Both claim functions call the check at 0x1149: it returns false when block.number > claimBeforeBlock, hashes abi.encode(token, claimId, amount, claimBeforeBlock, account), loads the signer from slot 0xfc (0x098c562c57330edef0b4b906da54951569c181dc), calls ecrecover with all gas and requires the recovered address to equal that slot. On a match claimBonds marks the claim id used, calls mintSharesTo(account, amount) 0xb87db242 on the bond, and emits TokensClaimed; claimFutures calls mint(account, block.number + maturity, amount) 0x156e29f6. initialize, the only writer of slot 0xfc, is locked (slot 0 = 1; calls revert already initialized). changeOperator writes slot 0xfb (operator), not slot 0xfc. owner slot 0x97 is the Safe; paused slot 0x33 is 0; the signer account in slot 0xfc has no code and nonce 4. With slot 0xfc overridden to test key 0x7e5f4552091a69125d5dfcb7b8c2659029395bdf, claimBonds succeeds for its signature and mints aDOTb shares; without the override it reverts Invalid claim signature.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): a claim here pays for DOT staked outside Ethereum, and no other function pays it. The admin Safe (three signatures, 79 transactions) can upgrade.

### Checks

- Ruled out: A replaceable signer: changeOperator (owner-only) writes slot 0xfb (operator), not slot 0xfc; initialize, the only writer of slot 0xfc, is locked, so only a proxy upgrade replaces the consensus signer.
- Ruled out: A closed or paused path: paused() is false at the block, the signer in slot 0xfc is set and its account has no code, and the claim probe succeeds.
- Ruled out: A rated rechecked-later issue: the signature is checked in the same call that mints shares; no other party holds it and acts first.
- Ruled out: A direct unsigned claim: claimBonds and claimFutures both call the signature check; burnBond burns the caller's own shares and the register functions are operator-only.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-28: Safe owners read (#6034).
