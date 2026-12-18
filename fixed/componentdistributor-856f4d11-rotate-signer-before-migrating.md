---
id: componentdistributor-856f4d11-rotate-signer-before-migrating
format: 2
title: Idle game reward distributor refuses a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a permitted signer's account takes real code; the store's admin can permit another
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  name: ComponentDistributor
  code: verified
  code_url: https://etherscan.io/address/0x856f4d11a80dfcb678f30615b605bd5c32126072#code
  copies: 3
  family: 0b00a74158a8f5e43e2217820594d0a1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the settings store's admin permit a new Collect key before any permitted signer's account takes real
  code.
evidence_level: source
checks:
- id: collect
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: contracts/ComponentDistributor.sol
  has: __verifyCollect(msg.sender, components, signature);
  says: collect checks a signed list of rewards for the caller
  lines:
  - 69
  - 71
  for:
  - evidence-1
  - what
- id: recover
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: contracts/ComponentDistributor.sol
  has: address signer = ECDSA.recover(digest, signature);
  says: the signature is recovered with ECDSA
  line: 65
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: contracts/ComponentDistributor.sol
  has: require(settings.isPermittedTo(signer, "ComponentDistributor", "Collect"), "403");
  says: the recovered address must be permitted to sign Collect by the settings store
  line: 66
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: contracts/ComponentDistributor.sol
  has: IERC20(__glory()).safeTransfer(msg.sender, components[i].quantity);
  says: a GLORY reward is paid from the contract's own balance; other rewards are minted through trustedMint
  lines:
  - 78
  - 81
  for:
  - what
- id: ecrecover
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  line: 170
  for:
  - what
- id: zero
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is an invalid signature
  lines:
  - 171
  - 173
  for:
  - what
- id: revert
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts
  line: 24
  for:
  - what
- id: mintgate
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: contracts/ComponentERC20.sol
  has: require(settings.isPermittedTo(msg.sender, "COMPONENT", "Mint"), "403");
  says: the game's component tokens mint only for a caller the settings store permits
  line: 24
  for:
  - what
- id: reclaim
  source: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  file: contracts/ComponentDistributor.sol
  has: require(settings.isAdmin(msg.sender), "403");
  says: reclaimGlory sends GLORY to a settings-store admin, without a signature
  lines:
  - 88
  - 95
  for:
  - notes
- id: settings
  call: '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  fn: settings()(address)
  is: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  says: the settings store this contract asks
  for:
  - what
- id: glory
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: resolve(string)(address)
  args:
  - glory-erc20.playeternity.io
  is: '0x5ecd46348b937c5899708c680b730b6c9e3ae7d7'
  says: the GLORY token the contract pays
  for:
  - what
- id: noglory
  call: '0x5ecd46348b937c5899708c680b730b6c9e3ae7d7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  is: '0'
  says: the contract holds no GLORY
  for:
  - what
- id: noeth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: nomint
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isPermittedTo(address,string,string)(bool)
  args:
  - '0x856f4d11a80dfcb678f30615b605bd5c32126072'
  - COMPONENT
  - Mint
  is: false
  says: the store does not let this contract mint component tokens
  for:
  - what
- id: admin
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isAdmin(address)(bool)
  args:
  - '0x1eadf5cac8e5751d8420775875d30985d9390312'
  is: true
  says: 0x1ead...0312 is an admin of the settings store
  for:
  - action
  - justification
  - what
- id: admincode
  code: '0x1eadf5cac8e5751d8420775875d30985d9390312'
  is: empty
  says: the admin has no code at the block
  for:
  - action
  - justification
- id: adminnonce
  nonce: '0x1eadf5cac8e5751d8420775875d30985d9390312'
  is: 27
  says: the admin is an account that has sent 27 transactions
  for:
  - action
  - justification
- id: signer
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isPermittedTo(address,string,string)(bool)
  args:
  - '0x1eadf5cac8e5751d8420775875d30985d9390312'
  - ComponentDistributor
  - Collect
  is: true
  says: the admin is permitted to sign Collect at the block
  for:
  - action
- id: before
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isPermittedTo(address,string,string)(bool)
  args:
  - '0x1eadf5cac8e5751d8420775875d30985d9390312'
  - ComponentDistributor
  - Collect
  is: false
  at: 19834990
  says: the admin was not permitted to sign Collect at block 19,834,990
  for:
  - notes
- id: after
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isPermittedTo(address,string,string)(bool)
  args:
  - '0x1eadf5cac8e5751d8420775875d30985d9390312'
  - ComponentDistributor
  - Collect
  is: true
  at: 19834991
  says: the admin is permitted from block 19,834,991
  for:
  - notes
- id: granttx
  tx: '0x4b2165cc7c62a6d08d4ac304dd24e04bea25d9eac5d0f0c8bbe2846786bebbfc'
  to: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  ok: true
  says: the admin's successful call to the store's permission setter in block 19,834,991
  for:
  - notes
- id: setadmin
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  data: '0xf80201ed0000000000000000000000001eadf5cac8e5751d8420775875d30985d9390312000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014436f6d706f6e656e744469737472696275746f720000000000000000000000000000000000000000000000000000000000000000000000000000000000000007436f6c6c65637400000000000000000000000000000000000000000000000000'
  from: '0x1eadf5cac8e5751d8420775875d30985d9390312'
  is: 0x
  says: the admin can call the store's permission setter (here revoking its own Collect permission)
  for:
  - action
  - justification
- id: setother
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  data: '0xf80201ed0000000000000000000000001eadf5cac8e5751d8420775875d30985d9390312000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014436f6d706f6e656e744469737472696275746f720000000000000000000000000000000000000000000000000000000000000000000000000000000000000007436f6c6c65637400000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'FORBIDDEN: Expected user to be an admin.'
  says: an account that is not an admin cannot change permissions
  for:
  - justification
- id: randsigner
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isPermittedTo(address,string,string)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - ComponentDistributor
  - Collect
  is: false
  says: an arbitrary address is not permitted to sign Collect
  for:
  - notes
- id: othermint
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isPermittedTo(address,string,string)(bool)
  args:
  - '0x0cb32769b0132a589b6848b4f8542359feac59c0'
  - COMPONENT
  - Mint
  is: true
  says: the other distributor 0x0cb3...59c0 may mint component tokens
  for:
  - notes
- id: otherglory
  call: '0x5ecd46348b937c5899708c680b730b6c9e3ae7d7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0cb32769b0132a589b6848b4f8542359feac59c0'
  is: '999789909961412033737815'
  says: the other distributor holds about 999,790 GLORY
  for:
  - notes
- id: othersettings
  call: '0x0cb32769b0132a589b6848b4f8542359feac59c0'
  fn: settings()(address)
  is: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  says: the other distributor asks the same settings store
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-856f4d11, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ComponentDistributor 0x856f4d11: collect recovers an EIP-712 reward list with OZ ECDSA.recover
    (zero recovery reverts) and requires settings store 0xca40...253d (unverified) to permit the signer for ComponentDistributor/Collect.
    Store admin 0x1ead...0312 (EOA, nonce 27) holds that permission, granted in block 19,834,991 (false at 19,834,990).
    A simulated setter call (0xf80201ed) succeeds from the admin and reverts for a non-admin. Dormant at block 26,438,999:
    holds no ETH and no GLORY, and has no COMPONENT Mint permission; sending it GLORY or an admin grant would start
    it. Sister distributor 0x0cb3...59c0 (different runtime) is the one with mint rights and ~999,790 GLORY. Not
    upgradeable. Rated INFORMATIONAL PQ-17 rotate-signer-before-migrating, no ERC-1271 path. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms Collect requires a permitted ECDSA signer; pinned checks establish dormancy and admin permission changes, and no duplicate is filed."
  claims: "9954e525bf8d4bb71856b93beccd2665e8f245208d1a8e31141c851761b98711"
related: []
---

## What happens

This game distributor pays GLORY or mints items to a caller holding a reward list a key its settings store permits signed. It holds no ETH and no GLORY and may not mint items now; funding or a permission starts it. A signer whose account takes real code is refused; an EIP-7702 delegation works.

## Evidence

- [collect](https://etherscan.io/address/0x856f4d11a80dfcb678f30615b605bd5c32126072#code) recovers the signature with ECDSA and requires the store to permit the signer for Collect.

## Reviewer notes

### Mechanism

collect (ComponentDistributor.sol 69-86) runs __verifyCollect (52-67): it builds the EIP-712 Collect digest for msg.sender and the reward list, recovers it with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol 170, a zero result reverts 'ECDSA: invalid signature', 171-173 and 24) and requires settings.isPermittedTo(signer, 'ComponentDistributor', 'Collect'). Each reward id is paid once: GLORY from the contract's balance, other items through ComponentERC20.trustedMint, which needs the store's COMPONENT Mint permission. The settings store 0xca40...253d (unverified) answers permissions; its admin 0x1ead...0312, an account with no code, set its own Collect permission in block 19,834,991 (false at 19,834,990, true at 19,834,991). A simulated call of the store's setter (selector 0xf80201ed) succeeds from the admin and reverts for a non-admin. Under EIP-8151 a permitted signer with real code recovers to zero and collect reverts. At the block this address holds no ETH and no GLORY and lacks COMPONENT Mint permission.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: __verifyCollect has none (ComponentDistributor.sol 52-67), only ECDSA recovery.
- Ruled out: a direct path for the signer: collect always needs the signature; reclaimGlory (88-96) sends GLORY to a store admin and is another act.
- Ruled out: path closed for good: the contract holds no GLORY and may not mint items, but anyone can send it GLORY and the store's admin, an account that has sent transactions, can grant permissions, so it is dormant, not closed.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: another ComponentDistributor, 0x0cb32769b0132a589b6848b4f8542359feac59c0, asks the same settings store, may mint items and holds about 999,790 GLORY at the block; its runtime differs from this one's, and this card speaks only of 0x856f...6072.
- Ruled out: the Collect permission is not open to anyone: an arbitrary address is not permitted at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
