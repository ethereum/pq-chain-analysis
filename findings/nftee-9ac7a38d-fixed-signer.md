---
id: nftee-9ac7a38d-fixed-signer
format: 2
title: Redeemers cannot mint if the fixed voucher signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Redeemers submit the voucher; if the minter account takes real code, redeem reverts and the key cannot
  be replaced.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  name: nftee
  code: verified
  code_url: https://etherscan.io/address/0x9ac7a38d0153a44d553309923a536a12ec38fbaa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x27941d484bb0718c5f80b0947d8c4c3a6812615d'
value:
  usd: 23
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeem outstanding vouchers before the minter account takes real code; replacing the fixed minter needs
  a new deployment.
evidence_level: source
checks:
- id: recover
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: contracts/nftee-voucher.sol
  lines:
  - 55
  - 62
  has: return ECDSA.recover(digest, voucher.signature);
  says: the voucher signer is recovered with ECDSA through the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: redeem
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: contracts/nftee-voucher.sol
  lines:
  - 102
  - 114
  has: hasRole(MINTER_ROLE, signer),
  says: redeem recovers the signer and requires it to hold MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: contracts/nftee-voucher.sol
  lines:
  - 122
  - 126
  has: msg.value >= voucher.minPrice,
  says: redeem takes the caller's payment of at least the voucher's minimum price
  for:
  - what
  - whose
- id: mint
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: contracts/nftee-voucher.sol
  lines:
  - 128
  - 137
  has: _transfer(signer, redeemer, tokenId);
  says: redeem mints the token to the signer and transfers it to the voucher's redeemer
  for:
  - what
- id: ctor
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: contracts/nftee-voucher.sol
  lines:
  - 33
  - 39
  has: _setupRole(MINTER_ROLE, minter);
  says: the constructor grants MINTER_ROLE once to its minter argument
  for:
  - action
  - evidence-1
  - what
- id: minter-role
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49'
  is: true
  says: the account named in the constructor holds MINTER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: MINTER_ROLE's admin role is DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: owner()(address)
  is: '0x27941d484bb0718c5f80b0947d8c4c3a6812615d'
  says: the contract owner at the block is 0x27941d484bb0718c5f80b0947d8c4c3a6812615d
  for:
  - whose
- id: no-admin-owner
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x27941d484bb0718c5f80b0947d8c4c3a6812615d'
  is: false
  says: the owner holds no DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-admin-minter
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49'
  is: false
  says: the minter holds no DEFAULT_ADMIN_ROLE either
  for:
  - what
- id: grant-reverts
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: grantRole(bytes32,address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x1111111111111111111111111111111111111111'
  from: '0x27941d484bb0718c5f80b0947d8c4c3a6812615d'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: a grantRole call from the owner reverts for lack of the admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke-reverts
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: revokeRole(bytes32,address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49'
  from: '0x27941d484bb0718c5f80b0947d8c4c3a6812615d'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: a revokeRole call from the owner also reverts
  for:
  - what
- id: minter-code
  code: '0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49'
  is: empty
  says: the minter account has no code at the block
  for:
  - evidence-2
- id: minter-nonce
  nonce: '0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49'
  is: 0
  says: the minter account has sent no transaction
  for:
  - notes
- id: grant-log
  logs: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 15527393
  to: 15527393
  count: 1
  has: d06d54ebe542acd1ee42f4c51c73ba72d1982f49
  says: one RoleGranted at deployment gives MINTER_ROLE to the minter account
  for:
  - evidence-2
  - what
- id: deploy-tx
  tx: '0xd0a086f8556d844b4795a09f270f55e1b0a4bda3c0d991f1b24d5a007472ab35'
  ok: true
  says: the contract was deployed in this successful transaction
  for:
  - evidence-2
- id: token-ids
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: _tokenIds()(uint256)
  is: 6
  says: six vouchers have been redeemed and six tokens minted
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  is: 12500000000000000
  says: the contract holds 0.0125 ETH at the block
  for:
  - whose
- id: withdraw
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: contracts/nftee-voucher.sol
  lines:
  - 41
  - 44
  has: function withdraw() public onlyOwner {
  says: the owner can withdraw the contract's ETH to itself
  for:
  - whose
- id: no-1271
  bytecode: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector either
  for:
  - notes
- id: ecdsa-revert
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 173
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns the zero address is an invalid signature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover then reverts with invalid signature
  for:
  - what
- id: redeem-reverts
  call: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  fn: redeem(address,(uint256,string,address,bytes))
  args:
  - '0x1111111111111111111111111111111111111111'
  - - 0
    - ''
    - '0x1111111111111111111111111111111111111111'
    - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b'
  reverts_with: 'ECDSA: invalid signature'
  says: redeem reverts when the signature recovers the zero address
  for:
  - what
- id: not-proxy
  code: '0x9ac7a38d0153a44d553309923a536a12ec38fbaa'
  is: contract
  bytes: 10062
  says: the contract runs 10,062 bytes of its own code
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ac7a38d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: nftee 0x9ac7a38d: redeem recovers the voucher signer with ECDSA and requires hasRole(MINTER_ROLE,
    signer); the constructor granted MINTER_ROLE once to 0xd06d54eb... and the role''s admin is DEFAULT_ADMIN_ROLE,
    held by nobody, with grantRole and revokeRole reverting from the owner. The contract is not upgradeable, redeem
    is live (6 tokens minted), the minter has no code and nonce 0 at the block, and ECDSA.recover reverts on a zero
    recovery. INFORMATIONAL PQ-17 migration notice, unfixed third-party: redeemers submit the voucher and pay, so
    they cannot make the minter vouch if its account takes real code; an EIP-7702 delegation keeps working. The
    team redeems outstanding vouchers before the minter takes real code; replacing it needs a new deployment. Refuter
    agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem recovers a voucher with ECDSA and requires MINTER_ROLE, granted once in the constructor; no account holds its admin and no upgrade exists, so redeemers lose the mint if the minter takes real code (third-party)."
  claims: "96de194f43c2f026a4595ef5ac1be4557acb8555f1d0470ca9cc22f612c73a11"
related: []
---

## What happens

Redeemers mint an NFT by presenting a voucher signed with ECDSA by the one minter, an account set in the constructor and not replaceable. Whoever sends the transaction pays; if the minter's account takes real code, redeem reverts, while an EIP-7702 delegation works. Six tokens have been minted.

## Evidence

- [The verified source](https://etherscan.io/address/0x9ac7a38d0153a44d553309923a536a12ec38fbaa#code) recovers the voucher signer with ECDSA and requires the MINTER_ROLE that the constructor grants once.
- [The minter account](https://etherscan.io/address/0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49) has no code, and [this transaction](https://etherscan.io/tx/0xd0a086f8556d844b4795a09f270f55e1b0a4bda3c0d991f1b24d5a007472ab35) granted it MINTER_ROLE.
- [The contract](https://etherscan.io/address/0x9ac7a38d0153a44d553309923a536a12ec38fbaa#code) is not upgradeable; its owner cannot grant or revoke roles, and a grantRole call reverts.

## Reviewer notes

### Mechanism

redeem (contracts/nftee-voucher.sol lines 102-140) calls _verify (lines 55-62), which hashes the EIP-712 voucher and calls ECDSA.recover, so the ecrecover precompile recovers the signer. redeem requires hasRole(MINTER_ROLE, signer) (lines 111-114), redeemer == voucher.redeemer (117-120) and msg.value >= voucher.minPrice (123-126), then increments _tokenIds, calls _safeMint(signer, tokenId), sets the token URI and _transfer(signer, redeemer, tokenId); the caller pays and the voucher's named redeemer receives the token. The constructor (lines 33-39) calls _setupRole(MINTER_ROLE, minter) once with the constructor argument 0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49 and grants no other role; AccessControl 4.7 has no constructor granting DEFAULT_ADMIN_ROLE. getRoleAdmin(MINTER_ROLE) is 0x00, and neither the owner 0x27941d484bb0718c5f80b0947d8c4c3a6812615d nor the minter holds it, so grantRole and revokeRole revert. The contract is not a proxy. ECDSA.tryRecover maps a zero address from ecrecover to InvalidSignature and ECDSA.recover reverts "ECDSA: invalid signature" (ECDSA.sol lines 171-173 and 27). Under EIP-8151 ecrecover returns nothing for a recovered account with real code, so redeem reverts for every voucher once the minter account takes real code. The caller sends the transaction and cannot make the minter's account vouch, so the card says unfixed: third-party; the fixed key has no replacement and there is no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replaceable minter: the constructor grants MINTER_ROLE once, at deployment (one RoleGranted log), to 0xd06d54ebe542acd1ee42f4c51c73ba72d1982f49; MINTER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by neither the owner nor the minter, and grantRole and revokeRole from the owner revert.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and _verify only calls ECDSA.recover.
- Ruled out: an upgrade: the tool read no proxy slots, no DELEGATECALL opcode and no upgrade function; the runtime code is the contract's own.
- Ruled out: a direct path that mints without the voucher: redeem is the only function that mints, and withdraw only sends the contract's ETH to the owner.
- Ruled out: a signature-rechecked finding (PQ-15): the voucher is checked in the same call that mints and takes payment, so no party has acted on it before the check, and the dossier has no use or recovery leads.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the ecrecover precompile.
- Ruled out: copies: none; the dossier lists no other address running this code.
- Ruled out: the owner as role admin: hasRole(DEFAULT_ADMIN_ROLE, owner) is false and grantRole from the owner reverts; the owner can only withdraw ETH and move ownership.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
