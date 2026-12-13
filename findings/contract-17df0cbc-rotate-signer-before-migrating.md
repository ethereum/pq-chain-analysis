---
id: contract-17df0cbc-rotate-signer-before-migrating
format: 2
title: Carnaval NFT minter key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Mints stop if the minter key moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  code: bytecode
  code_url: https://etherscan.io/address/0x17df0cbc618136b4d9e637cb39fac93113785b26#code
  copies: 5
  family: 8c000cd2978fc7386691549cb15b38b8
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new ECDSA key with grantRole before the current minter account moves to real
  code.
evidence_level: bytecode
checks:
- id: mint
  selector: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  fn: safeMint(address,uint256,string,uint256,bytes)
  says: the runtime code has the safeMint function
  for:
  - what
- id: signer
  bytecode: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  has: 6000610dc284836119bf90919063ffffffff16565b9050610dee7f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a682610e4b565b610e2d57
  says: safeMint recovers the signer of the hash and requires it to hold MINTER_ROLE (0x9f2d...56a6), else reverts
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  has: 0060018787878760405160008152602001604052604051612b7f949392919061406e565b6020604051602081039080840390855afa15
  says: the recovery is a staticcall to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path
  for:
  - what
- id: minter
  call: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x2402098516baf90b4d5bbcfc8f76ca92b5fb4283'
  is: true
  says: the deployer's account holds the minter role at the block
  for:
  - justification
  - what
- id: admin
  call: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2402098516baf90b4d5bbcfc8f76ca92b5fb4283'
  is: true
  says: the deployer's account holds the admin role at the block
  for:
  - action
  - what
- id: adminrole
  call: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role governs the minter role
  for:
  - action
- id: rotate
  call: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2402098516baf90b4d5bbcfc8f76ca92b5fb4283'
  is: 0x
  says: the admin account can call grantRole for the minter role directly, without a signature
  for:
  - action
  - justification
- id: denied
  call: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'AccessControl: account'
  says: an account without the admin role cannot grant the minter role
  for:
  - notes
- id: eoa
  code: '0x2402098516baf90b4d5bbcfc8f76ca92b5fb4283'
  is: empty
  says: the role holder is an account without code at the block
  for:
  - what
- id: supply
  call: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at the block
  for:
  - what
- id: granted
  logs: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 15536448
  to: 15536448
  count: 2
  has: 2402098516baf90b4d5bbcfc8f76ca92b5fb4283
  says: at deployment the contract emitted RoleGranted twice, to the deployer's account
  for:
  - evidence-2
  - what
- id: deploytx
  tx: '0xd921ad69649c048649fb68bca54440d7394d1062726b7ffcff116ee1b1dc6cf5'
  ok: true
  says: the deployment transaction succeeded
  for:
  - evidence-2
- id: name
  call: '0x17df0cbc618136b4d9e637cb39fac93113785b26'
  fn: name()(string)
  is: Carnaval
  says: the contract names itself Carnaval on chain
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-17df0cbc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT contract that names itself Carnaval (name() at the block), read from bytecode
    and a decompile: safeMint requires an ECDSA signature (ecrecover with all gas) from a holder of the minter role;
    no ERC-1271, unsigned mint or pause. The deployer (codeless, 39 txs) holds the minter and admin roles and can
    grant the minter role to a new key directly. The card states minting is dormant (no token exists). It breaks
    only if the minter''s holder moves that account to real code: migration notice, LOW to INFORMATIONAL, same pattern.
    Refuter agreed. Reader correction after the pre-filing check: a name() check now backs the name. Candidate:
    bytecode evidence; whose empty (0 ETH held). Its 4 direct copies are listed on the task.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The new name check reads name() = Carnaval; recovery feeds hasRole(MINTER_ROLE) (signer, rec), and the live admin's grantRole succeeds while others are refused (rotate, denied)"
  claims: "96b58f4888bfc021f9a6fc7b4d5e05d2e10386acd28d43b9634ffb4ba8c53a0d"
related: []
---

## What happens

This Carnaval NFT contract mints only on a request signed by a minter role holder. The deployer's account, with no code, holds that role and the admin role; no token exists, so minting is dormant. If that account moves to real code, its signatures stop counting; an EIP-7702 delegation still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x17df0cbc618136b4d9e637cb39fac93113785b26#code) recovers the signer with ECDSA and requires it to hold the minter role.
- The [deployment transaction](https://etherscan.io/tx/0xd921ad69649c048649fb68bca54440d7394d1062726b7ffcff116ee1b1dc6cf5) grants the minter and admin roles to the deployer's account.

## Reviewer notes

### Mechanism

Unverified Solidity (OpenZeppelin ERC721, AccessControl, ECDSA, read from the runtime bytecode). safeMint(address,uint256,string,uint256,bytes) at 0x0d11 requires msg.value to equal the price argument, hashes three arguments, wraps the hash as an Ethereum signed message, and calls ECDSA.recover (0x19bf), which calls precompile 0x01 with all remaining gas (0x2b5c-0x2b91) and reverts on a zero result. The recovered address is passed with MINTER_ROLE (0x9f2d...56a6) to hasRole (0x0e4b, the AccessControl role mapping at slot 11); if false it reverts, else it calls _safeMint and _setTokenURI. The admin of MINTER_ROLE is DEFAULT_ADMIN_ROLE, held by the deployer EOA 0x2402...4283, which also holds MINTER_ROLE at the block; it can call grantRole and revokeRole directly, with no signature, so it can rotate the minter even after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a minter with code: the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a mint without a signature: _safeMint (0x19e6) is reached from one place only, inside safeMint after the role check (bytecode jump at 0x0e33); no other mint selector exists.
- Ruled out: a fixed gas amount on the recovery: the call to precompile 0x01 forwards GAS, so nothing here breaks under EIP-8151 without someone migrating.
- Ruled out: other holders of the minter role granted after deployment: only logs could show them, and only the deployment block was read; the card speaks only of the deployer's account, which hasRole confirms at the block.
- Ruled out: copies: the study counts 5 addresses with this code; the dossier lists none by address, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
