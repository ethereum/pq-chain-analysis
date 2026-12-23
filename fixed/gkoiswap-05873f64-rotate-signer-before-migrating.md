---
id: gkoiswap-05873f64-rotate-signer-before-migrating
format: 2
title: GKoiSwap claims stop if the validator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator's account takes real code; an admin can grant the validator role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  name: GKoiSwap
  code: verified
  code_url: https://etherscan.io/address/0x05873f64b4847c8770ad3b85dcd8bbecc391c106#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant VALIDATOR_ROLE to a new key with grantRole before the current validator's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: src/GKoiSwap.sol
  line: 110
  has: return ECDSA.recover(hash, _signature);
  says: the claim signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - what
- id: checkrole
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: src/GKoiSwap.sol
  lines:
  - 125
  - 126
  has: require(hasRole(VALIDATOR_ROLE, signer), "INVALID_SIGNATURE");
  says: claim requires the recovered address to hold VALIDATOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: src/GKoiSwap.sol
  line: 132
  has: token.transfer(msg.sender, _amount);
  says: a valid claim transfers the tokens to the caller
  for:
  - evidence-1
  - what
- id: balgate
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: src/GKoiSwap.sol
  lines:
  - 120
  - 122
  has: require(_amount <= _contractBalance, "INSUFFICIENT_BALANCE");
  says: a claim needs a positive amount no larger than the contract's token balance
  for:
  - what
- id: ecrecover
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is an invalid signature
  for:
  - what
- id: throw
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: grant
  source: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  lines:
  - 122
  - 123
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant a role to another account
  for:
  - action
  - evidence-1
  - justification
- id: roleadmin
  call: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: VALIDATOR_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-1
  - justification
- id: validator
  call: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xb759d3f9520ce94b91138c9cc27431e70dcdd40f'
  is: 'true'
  says: 0xb759...d40f holds VALIDATOR_ROLE
  for:
  - what
- id: valcode
  code: '0xb759d3f9520ce94b91138c9cc27431e70dcdd40f'
  is: empty
  says: the validator has no code at the block
  for:
  - notes
- id: admin1
  call: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1342917516746a73273681cb2248bf1a292b2b13'
  is: 'true'
  says: 0x1342...2b13 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin1nonce
  nonce: '0x1342917516746a73273681cb2248bf1a292b2b13'
  is: 37
  says: that admin is an account that has sent transactions
  for:
  - action
  - justification
- id: admin2
  call: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x85fc33d0e01ffff747b2701f38185177afe84054'
  is: 'true'
  says: 0x85fc...4054 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin2nonce
  nonce: '0x85fc33d0e01ffff747b2701f38185177afe84054'
  is: 3
  says: that admin is an account that has sent transactions
  for:
  - action
  - justification
- id: admin1code
  code: '0x1342917516746a73273681cb2248bf1a292b2b13'
  is: empty
  says: 0x1342...2b13 has no code at the block
  for:
  - action
  - justification
- id: admin2code
  code: '0x85fc33d0e01ffff747b2701f38185177afe84054'
  is: empty
  says: 0x85fc...4054 has no code at the block
  for:
  - action
  - justification
- id: token
  call: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  fn: token()(address)
  is: '0x4dc26fc5854e7648a064a4abd590bbe71724c277'
  says: the contract pays out this token
  for:
  - what
- id: symbol
  call: '0x4dc26fc5854e7648a064a4abd590bbe71724c277'
  fn: symbol()(string)
  is: ANIME
  says: the token is ANIME
  for:
  - what
- id: bal
  call: '0x4dc26fc5854e7648a064a4abd590bbe71724c277'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  is: '0'
  says: the contract holds no ANIME
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: paused
  call: '0x05873f64b4847c8770ad3b85dcd8bbecc391c106'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-05873f64, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GKoiSwap 0x05873f64: claim() recovers a validator-signed claim (account, amount, deadline, chainId)
    with OZ ECDSA 5.1 and requires hasRole(VALIDATOR_ROLE, signer), then transfers ANIME to the caller. A zero recovery
    makes ECDSA.recover revert, and the code has no ERC-1271 path. Validator 0xb759...d40f has no code. DEFAULT_ADMIN_ROLE
    administers VALIDATOR_ROLE and is held by 0x1342...2b13 (nonce 37) and 0x85fc...4054 (nonce 3), both without
    code. Either admin can grantRole a new validator. At block 26438999 the contract is not paused and holds 0 ANIME
    and 0 ETH, so claims fail on the balance check until it is funded again. The path is dormant, not closed. Rating:
    INFORMATIONAL migration notice (rotate-signer-before-migrating), liveness, whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified claim recovery and role checks support PQ-17; pinned reads establish dormant claims from zero ANIME and live admins able to rotate validators; no duplicate exists."
  claims: "b0f1ff680e7239bc0346c85160be80aae5b9c98ff7b19bdd263c33cda18a2757"
related: []
---

## What happens

GKoiSwap pays a caller ANIME tokens only for a claim signed by an account holding the validator role. It holds no ANIME at this block and is not paused, so claims fail until it is funded again. If the validator's account takes real code, claims revert; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x05873f64b4847c8770ad3b85dcd8bbecc391c106#code) pays only if ECDSA recovers an account with VALIDATOR_ROLE; an admin can grant that role to another key.

## Reviewer notes

### Mechanism

claim (GKoiSwap.sol 113-134) builds a message from msg.sender, amount and deadline, requires the amount to be at most MAX_CLAIM and the contract's token balance, and recovers the eth-signed hash with OpenZeppelin ECDSA 5.1 (_recoverAddress, 107-111; ecrecover at ECDSA.sol 148). It requires hasRole(VALIDATOR_ROLE, signer) (line 126), then transfers the tokens to the caller. A zero recovery makes ECDSA.recover revert with ECDSAInvalidSignature (ECDSA.sol 149-150, 172-173). At the block token() is ANIME (0x4dc2...c277), the contract holds 0 ANIME and 0 ETH, and it is not paused, so every claim fails the balance check until someone sends it tokens. 0xb759...d40f holds VALIDATOR_ROLE and has no code. The role's admin is DEFAULT_ADMIN_ROLE, held by 0x1342...2b13 (nonce 37) and 0x85fc...4054 (nonce 3), both without code; grantRole (AccessControl.sol 122) lets them add a new validator key, and setToken lets them point the contract at another token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: _recoverAddress uses only ECDSA.recover (lines 107-111), and claim checks the role of the recovered address (line 126).
- Ruled out: path closed for good: the contract holds no ANIME, but it is not paused and any token transfer refills it; the admins are accounts that have sent transactions, so the path is dormant, not closed.
- Ruled out: a direct path for the validator: claim pays msg.sender only, so the validator cannot approve a claim by calling; withdrawToken is the admin paying out on its own terms, a different act.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
