---
id: contract-9d7adfce-rotate-signer-before-migrating
format: 2
title: Bot creation needs an OPERATOR_ROLE key; rotate it before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for an operator key whose account takes real code; 10 other keys hold the role, and the
  admin can add more.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  code: decompiled
  code_url: code/0xdff41e431ce211116a8dd4360ac2abbd28be1748e691375a7c82ce05bb8c53fb.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 186791
  whose: users
  basis: held
activity:
  txs_90d: 3660
impact: liveness
action: Sign new bot creations with an operator key whose account has no code; the admin 0x4046…084b can grant OPERATOR_ROLE
  to a new key.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: 82805260015afa15610313575f
  says: the recovery is a STATICCALL to address 1 given all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the eth_sign prefix
  for:
  - what
- id: call-rec
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: 923691612540565b90613add56
  says: the bot-creation routine passes the signature to the recovery routine
  for:
  - what
- id: cmp
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: 5b6001600160a01b03165f9081525f5160206141655f395f51905f52602052604090205460ff161561338557565b638baa579f60e01b5f5260045ffd
  says: the recovered address must have the flag at keccak(address . role slot) set, else it reverts InvalidSignature
    (0x8baa579f)
  for:
  - evidence-1
  - justification
  - what
- id: slotconst
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: ee57cd81e84075558e8fcc182a1f4393f91fc97f963a136e66b7f949a62f319f
  says: the role slot constant is keccak(OPERATOR_ROLE . 0), OpenZeppelin AccessControl's member mapping for OPERATOR_ROLE
  for:
  - evidence-1
  - what
- id: op-slot
  storage: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  slot: '0xfb5f5f6e4fbbb94eb64e9c7de86350623b90a1de39693d8ad5fc57bd18ab99f1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the deployer's flag in that mapping is set
  for:
  - evidence-2
- id: mint
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: 5b7ffbcb41b70b98a06a28a222d724ad892a88f60e58b19254f27ac2e030e37c1fb5915080a3
  says: after the NFT mint call (0x94bf804d) the routine logs the new bot
  for:
  - what
- id: nft-name
  call: '0xbb144b363585e658aa037829e176b6bf8b6adf8d'
  fn: name()(string)
  is: UTrading Bot
  says: the bot NFT is named UTrading Bot
  for:
  - what
- id: no-1271
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: role-admin
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: OPERATOR_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - what
- id: admin-cr
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x404614bd38cc76eef23b60c2d420f54ceecd084b'
  is: 'true'
  says: the deployer holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: op-cr
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x404614bd38cc76eef23b60c2d420f54ceecd084b'
  is: 'true'
  says: the deployer holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: code-cr
  code: '0x404614bd38cc76eef23b60c2d420f54ceecd084b'
  is: empty
  says: the deployer has no code
  for:
  - evidence-2
  - what
- id: nonce-cr
  nonce: '0x404614bd38cc76eef23b60c2d420f54ceecd084b'
  is: 12
  says: the deployer has nonce 12
  for:
  - evidence-2
- id: grant-ok
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  data: '0x2f2ff15d97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x404614bd38cc76eef23b60c2d420f54ceecd084b'
  is: 0x
  says: grantRole(OPERATOR_ROLE, new key) succeeds from the deployer
  for:
  - action
  - justification
  - what
- id: grant-other
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  data: '0x2f2ff15d97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: grantRole reverts from an account without DEFAULT_ADMIN_ROLE
  for:
  - action
- id: sel-revoke
  selector: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the dispatcher
  for:
  - action
- id: sel-withdraw
  selector: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: withdraw(uint256,address,uint256)
  says: withdraw takes a bot id, a token and an amount, no signature
  for:
  - what
  - whose
- id: tx-withdraw
  tx: '0x1c10eae8e4f20876c1b9463aeebb99ce72f944605b6dd12779a4b4771fb99bda'
  to: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  ok: true
  says: a user's USDT withdrawal from its bot succeeded
  for:
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  is: '186975984599'
  says: the contract holds 186,975.98 USDT
  for:
  - whose
- id: paused
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: rg-count
  logs: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25431478
  to: 26438999
  count: 12
  says: 12 RoleGranted events from deployment to the block
  for:
  - evidence-2
- id: rr-count
  logs: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  from: 25431478
  to: 26438999
  count: 0
  says: no RoleRevoked event from deployment to the block
  for:
  - evidence-2
  - what
- id: rg-admin
  logs: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25431478
  to: 25431599
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  count: 1
  says: DEFAULT_ADMIN_ROLE was granted once, to the deployer (all grants fall in blocks 25,431,478-25,431,599)
  for:
  - evidence-2
- id: rg-op
  logs: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25431478
  to: 25431599
  topics:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  count: 11
  says: OPERATOR_ROLE was granted 11 times (all grants fall in blocks 25,431,478-25,431,599)
  for:
  - evidence-2
  - what
- id: op1
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x65afbfa234aa335d68de613eb9671aba94bdf900'
  is: 'true'
  says: 0x65afbfa234aa335d68de613eb9671aba94bdf900 holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op1-code
  code: '0x65afbfa234aa335d68de613eb9671aba94bdf900'
  is: empty
  says: 0x65afbfa234aa335d68de613eb9671aba94bdf900 has no code
  for:
  - what
- id: op2
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x2cec82dc7039f633a72a7d315947d05ca46fcf08'
  is: 'true'
  says: 0x2cec82dc7039f633a72a7d315947d05ca46fcf08 holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op2-code
  code: '0x2cec82dc7039f633a72a7d315947d05ca46fcf08'
  is: empty
  says: 0x2cec82dc7039f633a72a7d315947d05ca46fcf08 has no code
  for:
  - what
- id: op3
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x91d1c461a6a7168239034a1f3d829088204787db'
  is: 'true'
  says: 0x91d1c461a6a7168239034a1f3d829088204787db holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op3-code
  code: '0x91d1c461a6a7168239034a1f3d829088204787db'
  is: empty
  says: 0x91d1c461a6a7168239034a1f3d829088204787db has no code
  for:
  - what
- id: op4
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xf6cd183313346fccb25685b39f66dcb0506e208e'
  is: 'true'
  says: 0xf6cd183313346fccb25685b39f66dcb0506e208e holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op4-code
  code: '0xf6cd183313346fccb25685b39f66dcb0506e208e'
  is: empty
  says: 0xf6cd183313346fccb25685b39f66dcb0506e208e has no code
  for:
  - what
- id: op5
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x4b66da3ba08eb5dc21aa04bf2b051a8bc4c55c3c'
  is: 'true'
  says: 0x4b66da3ba08eb5dc21aa04bf2b051a8bc4c55c3c holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op5-code
  code: '0x4b66da3ba08eb5dc21aa04bf2b051a8bc4c55c3c'
  is: empty
  says: 0x4b66da3ba08eb5dc21aa04bf2b051a8bc4c55c3c has no code
  for:
  - what
- id: op6
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x7fc4c22d40e41ab1034a48bdfd530225715dab2e'
  is: 'true'
  says: 0x7fc4c22d40e41ab1034a48bdfd530225715dab2e holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op6-code
  code: '0x7fc4c22d40e41ab1034a48bdfd530225715dab2e'
  is: empty
  says: 0x7fc4c22d40e41ab1034a48bdfd530225715dab2e has no code
  for:
  - what
- id: op7
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xbc8a7919cd29e786fdca51fa1b54d2205108db18'
  is: 'true'
  says: 0xbc8a7919cd29e786fdca51fa1b54d2205108db18 holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op7-code
  code: '0xbc8a7919cd29e786fdca51fa1b54d2205108db18'
  is: empty
  says: 0xbc8a7919cd29e786fdca51fa1b54d2205108db18 has no code
  for:
  - what
- id: op8
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x094a143302169dd8c39e972e6ea9d0b5eb944ce1'
  is: 'true'
  says: 0x094a143302169dd8c39e972e6ea9d0b5eb944ce1 holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op8-code
  code: '0x094a143302169dd8c39e972e6ea9d0b5eb944ce1'
  is: empty
  says: 0x094a143302169dd8c39e972e6ea9d0b5eb944ce1 has no code
  for:
  - what
- id: op9
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x3a6a8149c554e7e6ed42df3cdce9cab76e48278d'
  is: 'true'
  says: 0x3a6a8149c554e7e6ed42df3cdce9cab76e48278d holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op9-code
  code: '0x3a6a8149c554e7e6ed42df3cdce9cab76e48278d'
  is: empty
  says: 0x3a6a8149c554e7e6ed42df3cdce9cab76e48278d has no code
  for:
  - what
- id: op10
  call: '0x9d7adfce2a7f17500d83510421a0de79906526b6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x8f8f9d8f1b263a2a08dd96e6095420c10b4d5761'
  is: 'true'
  says: 0x8f8f9d8f1b263a2a08dd96e6095420c10b4d5761 holds OPERATOR_ROLE
  for:
  - evidence-2
  - what
- id: op10-code
  code: '0x8f8f9d8f1b263a2a08dd96e6095420c10b4d5761'
  is: empty
  says: 0x8f8f9d8f1b263a2a08dd96e6095420c10b4d5761 has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d7adfce, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: new bots do not stop until an admin grants the role. The role check accepts any of the
    11 holders, and the 10 others have no code, so only signatures from the migrated key fail, including ones it
    already issued but that were not used. Signing with another existing operator key restores creation with no
    admin act. Say: ''If one holder''s account takes real code, its signatures stop working; new bots need a signature
    from another operator key.''; action: revoking OPERATOR_ROLE before migratio (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading-bot contract (bytecode; candidate). Bot creation (0x7d197ffc / 0xe0172ac9)
    needs an ecrecover signature (over the bot id and the caller) from any OPERATOR_ROLE holder; no ERC-1271; no
    direct mint path. Reader''s scans: admin 0x4046...084b (live; grant/revoke simulated) granted OPERATOR_ROLE
    to 11 keys, none with code, none revoked. Withdrawals take no signature; 186,975.98 USDT of users. Re-rated
    LOW -> INFORMATIONAL PQ-17, liveness. Refuter objected to what-2 (new bots don''t stop: 10 other keys can sign)
    and the action (revoking prevents nothing); the reader rewrote what-2, justification and action and resubmitted
    ACCEPTED.'
related: []
---

## What happens

Users create trading bots here and get each bot's NFT with an ECDSA signature from any of 11 OPERATOR_ROLE keys, none with code. If one holder's account takes real code, its signatures stop working; new bots need another operator key's signature. Withdrawals take none.

## Evidence

- [Runtime code](https://etherscan.io/address/0x9d7adfce2a7f17500d83510421a0de79906526b6#code) recovers the signer by ecrecover and reverts InvalidSignature unless it holds OPERATOR_ROLE; no ERC-1271.
- [The deployer](https://etherscan.io/address/0x404614bd38cc76eef23b60c2d420f54ceecd084b), the only DEFAULT_ADMIN_ROLE holder, granted OPERATOR_ROLE to itself and 10 keys; none was revoked.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Functions 0x7d197ffc(uint256,bytes,address,uint256) and 0xe0172ac9(bytes,uint256) both check paused (slot 1), then call the routine at 0x3271 with the caller: it asks the UTrading Bot NFT 0xbb144b36...df8d exists(tokenId) and reverts BotAlreadyExists if so, hashes abi.encode(tokenId, caller, address(this), a further word, chainid) under the eth_sign prefix, recovers it with OpenZeppelin-style tryRecover (STATICCALL to address 1 with all gas) and requires the recovered address to hold OPERATOR_ROLE: the storage key is keccak(address . 0xee57cd81...319f), which is keccak(OPERATOR_ROLE . 0), the AccessControl _roles slot; otherwise it reverts InvalidSignature (0x8baa579f). Both functions then call mint(tokenId, caller) (0x94bf804d) on the NFT, the only places that do (pc 0x36a and 0x16ae reach 0x3466). getRoleAdmin(OPERATOR_ROLE) is 0x00, so DEFAULT_ADMIN_ROLE holders grant and revoke it; grantRole from the deployer succeeds in a call and reverts from another address. RoleGranted logs show the deployer as the only DEFAULT_ADMIN_ROLE grantee and 11 OPERATOR_ROLE grantees (blocks 25,431,478-25,431,599); no RoleRevoked log; none of the 11 has code. withdraw(uint256,address,uint256) and deposit(uint256,address,uint256) check the NFT's owner and take no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 route: the code holds neither 0x1626ba7e nor 0x20c13b0b; the recovered address goes straight to the role lookup.
- Ruled out: A direct path: the NFT mint (0x94bf804d) is reached only from the two signed functions, so neither the operator nor the user creates a bot without the signature; so not a signed-shortcut notice.
- Ruled out: Locked funds: withdrawals and deposits check the bot NFT's owner and need no operator signature.
- Ruled out: The old LOW rating: the operator must move its own account to real code first, so this is a migration notice.
- Ruled out: A dead admin: the deployer 0x404614bd38cc76eef23b60c2d420f54ceecd084b, the only DEFAULT_ADMIN_ROLE grantee (no revocations), holds the role, has no code and has nonce 12.
- Ruled out: reader: role holders answered by RoleGranted (12) and RoleRevoked (0) from 25,431,478 to 26,438,999; the 11 operators are the deployer and 0x65afbfa2, 0x2cec82dc, 0x91d1c461, 0xf6cd1833, 0x4b66da3b, 0x7fc4c22d, 0xbc8a7919, 0x094a1433, 0x3a6a8149, 0x8f8f9d8f (full addresses in the checks).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
