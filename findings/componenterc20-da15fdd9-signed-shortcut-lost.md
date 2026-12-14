---
id: componenterc20-da15fdd9-signed-shortcut-lost
format: 2
title: Spider Leg token has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds it at the block; if minting starts, holders moving to real code lose only permit, not
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  name: ComponentERC20
  code: verified
  code_url: https://etherscan.io/address/0xda15fdd93913bf554d5b473ef18a8325d92e9c9a#code
  copies: 4
  family: 37924fe6883c697e450c764303435c72
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If minting starts, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: a zero result from ecrecover is an invalid signature, which recover turns into a revert
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 131
  - 134
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-fn
  source: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  file: contracts/ComponentERC20.sol
  lines:
  - 22
  - 27
  has: require(settings.isPermittedTo(msg.sender, "COMPONENT", "Mint"), "403");
  says: trustedMint mints only for callers the settings store permits to Mint
  for:
  - evidence-2
  - what
- id: token-name
  call: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  fn: name()(string)
  is: Spider Leg
  says: the token's name is Spider Leg
  for:
  - what
- id: supply
  call: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: settings
  storage: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  slot: '0x6'
  is: '0x000000000000000000000000ca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  says: the token's settings store is 0xca40...253d
  for:
  - evidence-2
  - what
- id: dist-perm
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isPermittedTo(address,string,string)(bool)
  args:
  - '0x0cb32769b0132a589b6848b4f8542359feac59c0'
  - COMPONENT
  - Mint
  is: 'true'
  says: the settings store permits 0x0cb3...59c0 to Mint components
  for:
  - evidence-2
  - what
- id: dist-code
  code: '0x0cb32769b0132a589b6848b4f8542359feac59c0'
  is: contract
  says: 0x0cb3...59c0 is a contract
  for:
  - what
- id: mint-sim
  call: '0xda15fdd93913bf554d5b473ef18a8325d92e9c9a'
  from: '0x0cb32769b0132a589b6848b4f8542359feac59c0'
  data: '0xc024cd260000000000000000000000000cb32769b0132a589b6848b4f8542359feac59c00000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a trustedMint of 1 unit from 0x0cb3...59c0 succeeds at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  fn: isAdmin(address)(bool)
  args:
  - '0x1eadf5cac8e5751d8420775875d30985d9390312'
  is: 'true'
  says: 0x1ead...0312 is an admin of the settings store
  for:
  - what
- id: admin-eoa
  code: '0x1eadf5cac8e5751d8420775875d30985d9390312'
  is: empty
  says: the admin is an account with no code
  for:
  - what
- id: grant-sim
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  from: '0x1eadf5cac8e5751d8420775875d30985d9390312'
  data: '0xf80201ed0000000000000000000000001eadf5cac8e5751d8420775875d30985d9390312000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009434f4d504f4e454e54000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044d696e7400000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the admin's call of the permission setter granting COMPONENT Mint succeeds at the block
  for:
  - what
- id: grant-other
  call: '0xca40dcbd0db1a3735004458ee1045b8d7ad2253d'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xf80201ed0000000000000000000000001eadf5cac8e5751d8420775875d30985d9390312000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000009434f4d504f4e454e54000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044d696e7400000000000000000000000000000000000000000000000000000000'
  reverts_with: 'FORBIDDEN: Expected user to be an admin.'
  says: the same setter call from a non-admin reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-da15fdd9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ComponentERC20 ''Spider Leg'' at 0xda15fdd9 runs OpenZeppelin 4.x ERC20Permit. permit recovers
    the owner with ECDSA.recover, and a zero recovery reverts. There is no ERC-1271 branch. approve does the same
    act by a direct call. totalSupply is 0 at block 26438999, so the card is dormant. trustedMint is gated by settings
    store 0xca40...253d (slot 6). That store permits contract 0x0cb3...59c0 to Mint, and a trustedMint from it succeeds
    at the block. The store admin 0x1ead...0312 (isAdmin true, no code) can grant Mint; a non-admin call reverts.
    Not a proxy. Rated INFORMATIONAL PQ-19 signed-shortcut-lost, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit beside direct approve; pinned checks establish zero supply, permitted minting and a live permission admin; no duplicate is listed."
  claims: "2158dcef8420a6426bc913165f394be2caf2deb6df20f48b09b55d5ed704b8ca"
related: []
---

## What happens

This Spider Leg token has no supply at the block; contract 0x0cb3...59c0 may mint it, and the settings store's admin, an account with no code, can grant that right. Holders whose accounts then take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xda15fdd93913bf554d5b473ef18a8325d92e9c9a#code) reverts unless ECDSA recovers the owner; approve sets the caller's allowance with no signature.
- [trustedMint](https://etherscan.io/address/0xda15fdd93913bf554d5b473ef18a8325d92e9c9a#code) needs Mint permission from the settings store; totalSupply is 0.

## Reviewer notes

### Mechanism

ComponentERC20 is OpenZeppelin 4.x ERC20 with ERC20Permit. permit (draft-ERC20Permit.sol lines 40-59) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ECDSA.recover (line 55) and requires the result to equal owner (line 56). ECDSA.tryRecover calls ecrecover (line 170) and returns InvalidSignature for a zero result (lines 171-172); recover then reverts. Under EIP-8151 ecrecover returns zero for an owner with real code, so permit reverts with 'ECDSA: invalid signature'. There is no ERC-1271 branch. approve (ERC20.sol lines 131-134) sets the caller's allowance with no signature, so a holder with real code keeps the same act by a direct call. State at the block: totalSupply is 0. trustedMint (ComponentERC20.sol lines 22-27) mints when the settings store (slot 6: 0xca40...253d) answers isPermittedTo(caller, 'COMPONENT', 'Mint'). That store answers true for 0x0cb3...59c0, a contract, and a trustedMint of 1 unit from it succeeds at the block. The store's admin 0x1ead...0312 (isAdmin true, no code) can call the permission setter 0xf80201ed; the same call from another address reverts 'FORBIDDEN: Expected user to be an admin.'

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (draft-ERC20Permit.sol lines 40-59).
- Ruled out: a rated issue: ecrecover is called with all remaining gas, and a permit is spent when submitted, so no other party holds a signature the token checks later.
- Ruled out: a closed path: a contract holds Mint permission and a trustedMint from it succeeds at the block; the store's admin can grant the permission.
- Ruled out: a proxy or implementation: the address is not a proxy and runs its own code with its settings store set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
