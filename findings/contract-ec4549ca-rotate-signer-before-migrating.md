---
id: contract-ec4549ca-rotate-signer-before-migrating
format: 2
title: Launchpad signer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed launches work until the signer's account takes real code; no live account can set a new signer
  yet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  code: bytecode
  code_url: https://etherscan.io/address/0xec4549cadce5da21df6e6422d448034b5233bfbc#code
  proxy_of: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  copies: 2
  family: 0f21c3182a0d7cdba5abcc06b266fb31
  upgradeable: 'yes'
  admin: '0xe096774fef711a0b28cb7bc9839b892bd5e2f603'
value:
  usd: 2898
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Give a live account ROLE_DEPLOYER (setRoleAdmin, then a grant, or an upgrade), then replace the signer before
  its account takes real code.
evidence_level: bytecode
checks:
- id: sel-create
  selector: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  fn: createToken(uint256,string,string,uint256,uint256,uint256,uint256,uint256,bytes)
  says: the implementation has createToken(uint256,string,string,uint256,uint256,uint256,uint256,uint256,bytes)
  for:
  - what
- id: create-reads-signer
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b62000ff962000fc461015f546001600160a01b03169056
  says: createToken loads the stored signer from slot 0x15f and passes it to the verifier
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b805160208201207f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f908152601c91909152603c81209062002c018285620038ba565b9050846001600160a01b0316816001600160a01b03161462002c72
  says: the verifier recovers the eth-signed hash with ECDSA and jumps on only when the recovered address equals
    the signer, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature call or function
  for:
  - evidence-1
- id: setsigner
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b620012255f8051602062005afc833981519152620023ca565b61015f80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner checks the role stored at code offset 0x5afc (ROLE_DEPLOYER) and writes the new signer to slot
    0x15f
  for:
  - action
  - justification
- id: deployer-role
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: ROLE_DEPLOYER()(bytes32)
  is: '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  says: the role setSigner requires is ROLE_DEPLOYER
  for:
  - notes
- id: deployer-admin
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  is: '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  says: ROLE_DEPLOYER is its own admin role
  for:
  - notes
- id: owner
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: owner()(address)
  is: '0xe096774fef711a0b28cb7bc9839b892bd5e2f603'
  says: the owner is 0xe096...f603
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xe096774fef711a0b28cb7bc9839b892bd5e2f603'
  is: 81
  says: the owner is a live account that has sent 81 transactions
  for:
  - action
  - what
- id: upgrade-owner
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b6033546001600160a01b031633146200125d57
  says: the onlyOwner check compares the caller with the owner in slot 0x33; the upgrade path calls it
  for:
  - action
  - what
- id: signer
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: signer()(address)
  is: '0x6f3f71e803d5f59af4c1d7dae7d442ef548d4a0f'
  says: the stored signer is 0x6f3f...4a0f
  for:
  - evidence-2
- id: signer-slot
  storage: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  slot: '0x15f'
  is: '0x0000000000000000000000006f3f71e803d5f59af4c1d7dae7d442ef548d4a0f'
  says: slot 0x15f holds the signer
  for:
  - evidence-2
- id: signer-code
  code: '0x6f3f71e803d5f59af4c1d7dae7d442ef548d4a0f'
  is: empty
  says: the signer account has no code today
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x6f3f71e803d5f59af4c1d7dae7d442ef548d4a0f'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: tokencount
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: _tokenCount()(uint256)
  is: 0
  says: the launchpad's token counter is zero
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  is: 1606000000000000000
  says: the proxy holds 1.606 ETH
  for:
  - notes
- id: owner-launch-dispatch
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 80639f8c853e146200081557
  says: selector 0x9f8c853e is dispatched to 0x815
  for:
  - what
- id: owner-launch-body
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b62001967620023d6565b620019728762002ae0565b5f6200198387878787878762002c7956
  says: 0x9f8c853e runs the owner check 0x23d6, the request guard and the creation routine 0x2c79, with no signature
  for:
  - what
- id: signed-same-routine
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b5f6200100a89898989898962002c79565b90507f
  says: createToken, after verification, calls the same creation routine 0x2c79
  for:
  - what
- id: setroleadmin-dispatch
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 631e4e0091146200043757
  says: setRoleAdmin(bytes32,bytes32) is dispatched to 0x437, which goes to 0xc91
  for:
  - action
- id: setroleadmin-owner
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b62000c9b620023d6565b62000c8d82826200254d56
  says: setRoleAdmin runs the owner check 0x23d6, then sets the role's admin
  for:
  - action
- id: grantdeployer
  bytecode: '0xf8b89f77a392fd55a08935928711b44c50d214b1'
  has: 5b5f82815260fb602052604090206001015462000dc381620023ca565b62000af883836200259756
  says: granting a role checks that the caller holds that role's admin role, then grants it
  for:
  - action
- id: owner-not-deployer
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  - '0xe096774fef711a0b28cb7bc9839b892bd5e2f603'
  is: false
  says: the owner does not hold ROLE_DEPLOYER
  for:
  - justification
- id: signer-not-deployer
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  - '0x6f3f71e803d5f59af4c1d7dae7d442ef548d4a0f'
  is: false
  says: the signer does not hold ROLE_DEPLOYER
  for:
  - notes
- id: operator-not-deployer
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  - '0x74d86638f359bdff6ec55d78a97f294747f8f5b3'
  is: false
  says: the operator does not hold ROLE_DEPLOYER
  for:
  - justification
- id: operator-role
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaa3edb77f7c8cc9e38e8afe78954f703aeeda7fffe014eeb6e56ea84e62f6da7'
  - '0x74d86638f359bdff6ec55d78a97f294747f8f5b3'
  is: true
  says: 0x74d8...f5b3 holds ROLE_OPERATOR
  for:
  - action
- id: operator-code
  code: '0x74d86638f359bdff6ec55d78a97f294747f8f5b3'
  is: empty
  says: the operator is an account without code
  for:
  - notes
- id: deployer-holder
  call: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  - '0x172b750a1c08390a8a8a0e6a40add95177397266'
  is: true
  says: 0x172b...7266 holds ROLE_DEPLOYER
  for:
  - justification
- id: deployer-granted-once
  logs: '0xec4549cadce5da21df6e6422d448034b5233bfbc'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x220ceb187d952b7b6972e2ad0b94a3d93da397b1ff702178259e730b3923f886'
  from: 20590787
  to: 20592786
  count: 1
  says: in the deployment window ROLE_DEPLOYER is granted once
  for:
  - notes
- id: holder-code
  code: '0x172b750a1c08390a8a8a0e6a40add95177397266'
  is: contract
  says: the deployer holder is a contract
  for:
  - notes
- id: holder-no-setsigner
  bytecode: '0x172b750a1c08390a8a8a0e6a40add95177397266'
  has: 6c19e783
  absent: true
  says: the deployer holder's code has no setSigner selector
  for:
  - justification
- id: holder-self-only
  bytecode: '0x172b750a1c08390a8a8a0e6a40add95177397266'
  has: 7f000000000000000000000000172b750a1c08390a8a8a0e6a40add95177397266163003
  says: the holder is a UUPS implementation whose upgrade path reverts when called on itself
  for:
  - notes
- id: holder-owner-zero
  call: '0x172b750a1c08390a8a8a0e6a40add95177397266'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the holder has no owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec4549ca, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: launches are not all refused; the owner can still launch through an owner-only create
    function (0x9f8c853e) that needs no signature; action/justification: no live account shown can call setSigner;
    the only ROLE_DEPLOYER holder is an implementation contract that cannot call it, so the owner must first grant
    the role (via setRoleAdmin) or upgrade before a new signer can be set (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified launchpad behind a proxy: createToken requires a signature recovering to the signer
    in slot 0x15f, ECDSA only: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The refuter
    objected that launches do not all stop (the owner creates tokens directly via 0x9f8c853e) and that no live account
    can call setSigner (the only ROLE_DEPLOYER holder is a contract): the card was corrected to say only others''
    signed launches stop and that the signer can be replaced only after a role change (the owner makes ROLE_OPERATOR
    the admin of ROLE_DEPLOYER via setRoleAdmin, then the operator grants it) or an owner upgrade, backed by checks,
    and resubmitted (accepted). Rotate-signer kept, since a settings route exists. Bytecode evidence, a candidate.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createToken compares ecrecover with slot 0x15f; only setSigner (ROLE_DEPLOYER, held by none live) writes it; setRoleAdmin is onlyOwner (0xc91->0x23d6) and grants check role admin (0xda7)"
  claims: "791723efaa6625eb633f29bebac131393f4058357e1d507fc30f906ed36cb558"
related: []
---

## What happens

This unverified token launchpad creates a token for a caller who brings a fresh signature from one stored signer key. If that key's account takes real code, signed launches by others stop; the owner can still create tokens directly. Its token counter reads zero.

## Evidence

- The [implementation code](https://etherscan.io/address/0xf8b89f77a392fd55a08935928711b44c50d214b1#code) compares the recovered address with the stored signer and reverts on a mismatch.
- [signer()](https://etherscan.io/address/0xec4549cadce5da21df6e6422d448034b5233bfbc#readProxyContract) returns an account with no code that has never sent a transaction.

## Reviewer notes

### Mechanism

Bytecode of implementation 0xf8b8...14b1 (unverified, behind an EIP-1967 UUPS proxy). createToken (0x470d871e) checks a request id (slot 0x160), a 90-second expiry, loads the signer from slot 0x15f and calls a verifier (0x2b5c) that recovers the eth-signed hash with OpenZeppelin ECDSA (all gas) and requires it to equal the signer, then runs the creation routine 0x2c79. Selector 0x9f8c853e is onlyOwner (0x23d6, slot 0x33) and runs the same request guard and routine 0x2c79 with no signature. setSigner (0x6c19e783) needs ROLE_DEPLOYER, whose admin is itself; grantDeployer and grantRole check the role admin (0xda7). The only deployer holder, 0x172b...7266, is an implementation contract with owner zero and no setSigner selector; its only delegatecall is a UUPS upgrade that reverts on itself. The owner, the signer and the operator 0x74d8...f5b3 lack ROLE_DEPLOYER. setRoleAdmin is onlyOwner, so the owner can make ROLE_OPERATOR the admin of ROLE_DEPLOYER and the operator (an EOA holding ROLE_OPERATOR, no transactions yet) can then grant ROLE_DEPLOYER; or the owner (EOA, 81 transactions) can upgrade (_authorizeUpgrade is onlyOwner). Either way the key is replaceable by settings of live accounts, so the issue stays a stored key a function can replace.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is absent from the implementation, and the verifier compares the recovered address directly.
- Ruled out: a fixed gas amount for the recovery: the ECDSA call forwards GAS to precompile 1 (offset 0x3d6c).
- Ruled out: an unset key: signer() returns a non-zero address at the block.
- Ruled out: signer-upgrade-only: the key does not need an upgrade; the owner can route ROLE_DEPLOYER through setRoleAdmin and the operator, both live accounts.
- Ruled out: the deployer holder 0x172b...7266 calling setSigner: it has no setSigner selector, its owner is zero and its only delegatecall is an upgrade that reverts on itself.

### Questions

- Whose is the 1.606 ETH the proxy holds? No token has been created, and withdrawEth lets the owner take it out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
