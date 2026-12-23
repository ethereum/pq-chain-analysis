---
id: liquiditypool-0174581f-rotate-signer-before-migrating
format: 2
title: Orbiter pool signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can replace that key first with a direct
  call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  name: LiquidityPool
  project: orbiter-finance
  code: verified
  code_url: https://etherscan.io/address/0x9de2c1b75274cdcc23ad82d87711c073b7614790#code
  proxy_of: '0x9de2c1b75274cdcc23ad82d87711c073b7614790'
  copies: 1
  upgradeable: 'yes'
  admin: '0x986dfc9495088c6ca1bf255902cd234c67a0327f'
value:
  usd: 177
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve a new key with setAuthorizedSigner and sign with it before a current signer's account takes real
  code.
evidence_level: executed
checks:
- id: impl
  storage: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009de2c1b75274cdcc23ad82d87711c073b7614790'
  says: the code this address runs at the block is 0x9de2c1b7..., an implementation with no verified source
  for:
  - evidence-2
- id: wd-runs
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x5079afb70000000000000000000000000000000000000000000000005303dc784e556e0e00000000000000000000000000000000000000000000000052fd3283babcd11a0000000000000000000000000000000000000000000000000006a227417f6e10000000000000000000000000000000000000000000000000000000006786151d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b7e12419bd9d27b27494abbabddca13cb5146754e0faa930c845457b8023af937ad796eb32b59ae66826b7092d9395eec22c196f3ce4c81a7caf775a0c546a0c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aeb924f48882ff9738fb3952cd82863153cdcd3353aa8e16418361eb12a17dd3152cf02658d19a5c81b36152b552016c6370b7289f84043e5b6e63563dbbea311b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x04f70c12a28cfa99c29b7c28c1f70f4cc151f000'
  at: 21621295
  is: 0x
  says: the cited withdrawal, run one block before it was mined, succeeds with its two signatures
  for:
  - evidence-1
- id: wd-s1
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x5079afb70000000000000000000000000000000000000000000000005303dc784e556e0e00000000000000000000000000000000000000000000000052fd3283babcd11a0000000000000000000000000000000000000000000000000006a227417f6e10000000000000000000000000000000000000000000000000000000006786151d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b7e12419bd9d27b27494abbabddca13cb5146754e0faa930c845457b8023af937ad796eb32b59ae66826b7092d9395eec22c196f3ce4c81a7caf775a0c546a0c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aeb924f48882ff9738fb3952cd82863153cdcd3353aa8e16418361eb12a17dd3152cf02658d19a5c81b36152b552016c6370b7289f84043e5b6e63563dbbea311b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x04f70c12a28cfa99c29b7c28c1f70f4cc151f000'
  at: 21621295
  reverts_with: '0x8baa579f'
  override:
    '0x0174581fa59fe7b4753508d1c42330c59525bfdb':
      stateDiff:
        '0xa74a0007070687471b3241dda22a727ff5350ba7b2f3afd262c08812a63d2af6': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same withdrawal fails with InvalidSignature when signer 0xd3b61e1c... is not on the approved list:
    its signature is needed'
  for:
  - evidence-1
  - what
- id: wd-s2
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x5079afb70000000000000000000000000000000000000000000000005303dc784e556e0e00000000000000000000000000000000000000000000000052fd3283babcd11a0000000000000000000000000000000000000000000000000006a227417f6e10000000000000000000000000000000000000000000000000000000006786151d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b7e12419bd9d27b27494abbabddca13cb5146754e0faa930c845457b8023af937ad796eb32b59ae66826b7092d9395eec22c196f3ce4c81a7caf775a0c546a0c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041aeb924f48882ff9738fb3952cd82863153cdcd3353aa8e16418361eb12a17dd3152cf02658d19a5c81b36152b552016c6370b7289f84043e5b6e63563dbbea311b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x04f70c12a28cfa99c29b7c28c1f70f4cc151f000'
  at: 21621295
  reverts_with: '0x8baa579f'
  override:
    '0x0174581fa59fe7b4753508d1c42330c59525bfdb':
      stateDiff:
        '0x805856ff81ea387d6f9bb11f44ee4acb2eaee957e2ca40d0ff9e6404905dadec': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same withdrawal fails with InvalidSignature when signer 0x5a2633a5... is not on the approved list:
    its signature is needed'
  for:
  - evidence-1
  - what
- id: wd-none
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x5079afb70000000000000000000000000000000000000000000000005303dc784e556e0e00000000000000000000000000000000000000000000000052fd3283babcd11a0000000000000000000000000000000000000000000000000006a227417f6e10000000000000000000000000000000000000000000000000000000006786151d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x04f70c12a28cfa99c29b7c28c1f70f4cc151f000'
  reverts_with: Not enough signatures
  says: at the block a withdrawal without signatures passes the pause check and is refused for too few signatures
  for:
  - what
- id: min
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x238acaa2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: a withdrawal needs at least two signatures at the block
  for:
  - what
- id: open
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  fn: paused()(bool)
  is: false
  says: the pool is not paused at the block
  for:
  - what
- id: auth1
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  fn: authorizedSigners(address)(bool)
  args:
  - '0xd3b61e1c711ee141a88ee4374e9a3bef5861814e'
  is: true
  says: 0xd3b61e1c... is an approved signer at the block
  for:
  - what
- id: auth2
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x5a2633a52706e7eea4bc799d8328d1a8e0336bd6'
  is: true
  says: 0x5a2633a5... is an approved signer at the block
  for:
  - what
- id: s1code
  code: '0xd3b61e1c711ee141a88ee4374e9a3bef5861814e'
  is: empty
  says: that signer's account has no code at the block, so its signatures still recover
  for:
  - justification
  - what
- id: s2code
  code: '0x5a2633a52706e7eea4bc799d8328d1a8e0336bd6'
  is: empty
  says: the second signer's account has no code at the block, so its signatures still recover
  for:
  - justification
  - what
- id: recover
  bytecode: '0x9de2c1b75274cdcc23ad82d87711c073b7614790'
  has: '0x5b6001600160a01b03811660009081526006602052604090205490915060ff16611cfa57604051638baa579f60e01b815260040160405180910390fd'
  says: for each withdrawal signature the recovered address is looked up in the approved list, and InvalidSignature
    is raised when it is not there
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x9de2c1b75274cdcc23ad82d87711c073b7614790'
  has: '0x5b610b386105bd565b6001600160a01b038216600081815260066020908152604091829020805460ff19168515159081179091559151918252'
  says: setAuthorizedSigner runs the owner check and then writes the same approved list, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-sel
  selector: '0x9de2c1b75274cdcc23ad82d87711c073b7614790'
  fn: setAuthorizedSigner(address,bool)
  says: the running code takes setAuthorizedSigner(address,bool)
  for:
  - action
- id: owner
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  fn: owner()(address)
  is: '0xd9767e3c616e1773a9fa03c0ba269fe6f9083f87'
  says: the owner is 0xd9767e3c...
  for:
  - action
  - justification
- id: owner-eoa
  code: '0xd9767e3c616e1773a9fa03c0ba269fe6f9083f87'
  is: empty
  says: the owner is an ordinary account, which can send the call itself
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xd9767e3c616e1773a9fa03c0ba269fe6f9083f87'
  is: 3
  says: the owner account has sent transactions
  for:
  - notes
- id: set-ok
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x3ae718f0000000000000000000000000d3b61e1c711ee141a88ee4374e9a3bef5861814e0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd9767e3c616e1773a9fa03c0ba269fe6f9083f87'
  is: 0x
  says: at the block the owner's direct call that removes a signer succeeds
  for:
  - evidence-2
  - justification
- id: add-ok
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x3ae718f000000000000000000000000004f70c12a28cfa99c29b7c28c1f70f4cc151f0000000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd9767e3c616e1773a9fa03c0ba269fe6f9083f87'
  is: 0x
  says: at the block the owner's direct call that approves another address as signer succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-no
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x3ae718f0000000000000000000000000d3b61e1c711ee141a88ee4374e9a3bef5861814e0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x04f70c12a28cfa99c29b7c28c1f70f4cc151f000'
  reverts_with: '0x118cdaa7'
  says: 'the same call from another account is refused: it is for the owner'
  for:
  - action
  - evidence-2
- id: wd-tx
  tx: '0xfcc803cfc8c1c6cb3d1f5fc0c4fce86a4d2174b42cc646eba918c0864173da6d'
  to: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  ok: true
  says: a pool token holder withdrew by sending the two signatures itself
  for:
  - evidence-1
  - what
  - whose
- id: dp-tx
  tx: '0x8c626dbb6228bde33668f68fe83164d12e852e0275696cb2683da7b407e4fa52'
  to: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  ok: true
  says: an account deposited 0.1 ETH with one signature and received pool tokens
  for:
  - whose
- id: not-sg
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  fn: authorizedSigners(address)(bool)
  args:
  - '0x04f70c12a28cfa99c29b7c28c1f70f4cc151f000'
  is: false
  says: the account that sent the withdrawal is not a signer
  for:
  - evidence-1
- id: token
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x5fcbd285'
  is: '0x0000000000000000000000007fed6c670f4d902259eae1a44206d360bc7fefea'
  says: the pool names its pool token
  for:
  - project
  - what
- id: token-name
  call: '0x7fed6c670f4d902259eae1a44206d360bc7fefea'
  fn: name()(string)
  is: Orbiter Finance Pool Token
  says: the pool's token is named Orbiter Finance Pool Token
  for:
  - project
  - what
- id: asset
  call: '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  data: '0x43cd8f7e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pool's asset is the zero address, which the code treats as ETH
  for:
  - what
- id: supply
  call: '0x7fed6c670f4d902259eae1a44206d360bc7fefea'
  fn: totalSupply()(uint256)
  is: 99968607007393719
  says: the pool tokens in existence at the block
  for:
  - whose
- id: holder
  call: '0x7fed6c670f4d902259eae1a44206d360bc7fefea'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb50ea8cf2fc3b7015535af7a51eb52e6477f126b'
  is: 99968607007393719
  says: the depositor of the cited deposit still holds all of the pool tokens
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0174581fa59fe7b4753508d1c42330c59525bfdb'
  is: 98132860653441522
  says: the ETH the pool holds at the block
  for:
  - notes
- id: src-set
  source: '0x9de2c1b75274cdcc23ad82d87711c073b7614790'
  file: contracts/LiquidityPool.sol
  lines:
  - 144
  - 150
  has: authorizedSigners[signer] = isAuthorized;
  says: setAuthorizedSigner, open to the owner alone, changes the approved list and takes no signature
  for:
  - evidence-2
  - justification
- id: src-check
  source: '0x9de2c1b75274cdcc23ad82d87711c073b7614790'
  file: contracts/LiquidityPool.sol
  lines:
  - 457
  - 477
  has: if (!authorizedSigners[signer]) {
  says: each recovered signer must be on the approved list, and two signatures by one signer are refused
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0174581f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Orbiter Finance''s ETH pool: a withdrawal needs two approved signers'' signatures, which users submit.
    Moved from the upgrade-only issue to rotate-signer: PQ-17, INFORMATIONAL, liveness, covered, because the owner
    replaces a signer with setAuthorizedSigner, a direct call. The census had read a source that is not the code
    that runs. The author and the refuter, who agreed, judged the bytecode; the source appeared on Routescan afterwards,
    I read it, and it agrees. Mine: names, lines and two source checks from it.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Orbiter Finance's ETH pool: a withdrawal needs two approved signers' signatures, which users submit. Moved from the upgrade-only issue to rotate-signer"
  claims: "9ad7267102d5a08c18c9f3315e0edf076091417e6e6925b31c8438a39083bafc"
related: []
---

## What happens

Users withdraw ETH from this Orbiter Finance pool with signatures of two approved signers. If a signer's account takes real code, withdrawals with its signature fail until the owner approves another key by a direct call. Withdrawals are not paused; an EIP-7702 delegation keeps working.

## Evidence

- [A user's withdrawal](https://etherscan.io/tx/0xfcc803cfc8c1c6cb3d1f5fc0c4fce86a4d2174b42cc646eba918c0864173da6d) carries two signatures; run again with either signer off the approved list, it fails.
- [The running code](https://etherscan.io/address/0x9de2c1b75274cdcc23ad82d87711c073b7614790#code) looks up each recovered signer in a list that the owner changes without a signature.

## Reviewer notes

### Mechanism

removeLiquidity and crossChainWithdrawal (LiquidityPool.sol 232-331) hash the caller, chain id, the caller's nonce, this address and the amounts, and _validateSignatures (457-477) recovers each signature over the eth-signed hash and requires at least the stored minimum (2) of distinct approved signers. They then burn the caller's pool tokens; removeLiquidity pays the asset out. addLiquidity needs one approved signature and a recent timestamp. withdrawLiquidityByMaker sends funds out for approved makers, also with one approved signature. setAuthorizedSigner (144-150) changes the approved list behind onlyOwner and takes no signature. OpenZeppelin's ECDSA reverts when the precompile returns nothing, so a signer with real code makes the whole call revert. The signatures of the cited withdrawal recover to 0xd3b61e1c711ee141a88ee4374e9a3bef5861814e and 0x5a2633a52706e7eea4bc799d8328d1a8e0336bd6. The author and the refuter read the bytecode before the source was on Routescan; the source agrees with both.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Another source: the verified source shown for the proxy itself holds a signed NFT mint with no signer setter; the implementation in the slot is LiquidityPool, with an owner-only signer setter. The earlier claim described the wrong code.
- Ruled out: A key only an upgrade can replace: the owner's direct call changes the list at the block, from an ordinary account, and it is refused from another sender. So the amended text covers the contract.
- Ruled out: An ERC-1271 path: the recovered address is only looked up in the list; no call to the signer was found on the signed paths.
- Ruled out: A user exit without signatures: the owner's emergencyWithdraw pays the owner, not the pool token holders.
- Ruled out: A fixed gas amount: the recovery forwards all remaining gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
