---
id: sunperpvault-4d1be6c3-rotate-signer-before-migrating
format: 2
title: SunperpVault withdrawals stop if a validator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the admin can register a new validator
  set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  name: SunperpVault
  code: verified
  code_url: https://etherscan.io/address/0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152#code
  proxy_of: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 220765
  whose: users
  basis: held
activity: {}
impact: liveness
action: Register a new set with addValidator, remove the old one and re-sign pending withdrawals before a validator's
  account takes real code.
evidence_level: executed
checks:
- id: impl
  storage: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  says: this proxy runs the SunperpVault implementation 0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152
  for:
  - what
- id: recover
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  line: 262
  has: address recover = validatorDigest.recover(validatorSignatures[i]);
  says: each validator signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: setlookup
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  lines:
  - 255
  - 257
  has: uint totalPower = availableValidators[validatorHash];
  says: the validators named in the call must be a set the contract has stored
  for:
  - evidence-1
  - what
- id: match
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  lines:
  - 266
  - 273
  has: if (validator == recover) {
  says: a recovered address counts only if it equals a validator of that set
  for:
  - evidence-1
  - what
- id: full
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  line: 275
  has: require(power >= totalPower * 3 / 3, "validator signature illegal");
  says: the signatures must carry the full power of the set
  for:
  - evidence-1
  - what
- id: zero
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an invalid signature, and recover reverts on it
  for:
  - what
- id: withdraw
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  lines:
  - 209
  - 240
  has: verifyValidatorSignature(validators, digest, validatorSignatures);
  says: withdraw and withdrawWhitelist pay out only after the validator signatures pass
  for:
  - what
- id: set3
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  fn: availableValidators(bytes32)(uint256)
  args:
  - '0x0fb6ffd07dffbc2100eed87f04677165969801e5d11ebc6141d22afb0ab99eec'
  is: '3'
  says: the three-validator set of the replayed withdrawal, power 1 each, is registered with total power 3
  for:
  - what
- id: v1code
  code: '0x666ee8bd69bc7f09f1f596b257407704d38ffe37'
  is: empty
  says: validator 0x666ee8bd69bc7f09f1f596b257407704d38ffe37 is an account without code
  for:
  - notes
- id: v2code
  code: '0x9c5292fae30a3a20019294dda3bc3bc6cbe0ee2d'
  is: empty
  says: validator 0x9c5292fae30a3a20019294dda3bc3bc6cbe0ee2d is an account without code
  for:
  - notes
- id: v3code
  code: '0xcfc9f86b0ed1e6fb5605c29056c9c67b3ca7a962'
  is: empty
  says: validator 0xcfc9f86b0ed1e6fb5605c29056c9c67b3ca7a962 is an account without code
  for:
  - notes
- id: no1271
  bytecode: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: addfn
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  lines:
  - 131
  - 144
  has: function addValidator(ValidatorInfo[] calldata validators) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder registers a new validator set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: removefn
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  lines:
  - 146
  - 151
  has: function removeValidator(ValidatorInfo[] calldata validators) external onlyRole(ADMIN_ROLE) {
  says: an ADMIN_ROLE holder removes a validator set
  for:
  - action
  - evidence-3
- id: admincount
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: '1'
  says: ADMIN_ROLE has one member
  for:
  - evidence-3
- id: admin
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0'
  is: '0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a'
  says: the ADMIN_ROLE holder is 0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a
  for:
  - action
  - evidence-3
  - justification
- id: admincode
  code: '0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
- id: adminnonce
  nonce: '0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a'
  is: 0
  says: the admin has nonce 0
  for:
  - evidence-3
- id: addok
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  data: '0x11b9352f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a'
  is: 0x
  says: the admin can register a new validator set at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: removeok
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  data: '0xff8192f400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000666ee8bd69bc7f09f1f596b257407704d38ffe3700000000000000000000000000000000000000000000000000000000000000010000000000000000000000009c5292fae30a3a20019294dda3bc3bc6cbe0ee2d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfc9f86b0ed1e6fb5605c29056c9c67b3ca7a9620000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a'
  is: 0x
  says: the admin can remove the current validator set at the block
  for:
  - action
  - evidence-3
  - justification
- id: addother
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  data: '0x11b9352f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  from: '0xca6b6b1653a394d1752487d445acac8902bb8b69'
  reverts_with: '0xe2517d3f000000000000000000000000ca6b6b1653a394d1752487d445acac8902bb8b69a49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: an account without ADMIN_ROLE cannot register a set
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  is: '209377990897'
  says: the vault holds 209,377.990897 USDT
  for:
  - what
- id: deposit
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  lines:
  - 192
  - 207
  has: emit Deposit(msg.sender, currency, amount, broker);
  says: anyone deposits supported tokens, credited to the sender
  for:
  - whose
- id: paused
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - notes
- id: stopped
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  fn: stopped()(bool)
  is: 'false'
  says: the vault is not stopped
  for:
  - notes
- id: tx
  tx: '0x4e04b772d24432b5e94f106ce12ff2dc5d7e35dab60e4dc751e26aaa0dc5b31d'
  to: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  ok: true
  says: a withdraw signed by the three validators succeeded at block 26,348,135
  for:
  - evidence-2
  - what
- id: rp-today
  replay: '0x4e04b772d24432b5e94f106ce12ff2dc5d7e35dab60e4dc751e26aaa0dc5b31d'
  run: today
  ok: true
  says: the withdrawal succeeds on the fork today
  for:
  - evidence-2
- id: rp-8151
  replay: '0x4e04b772d24432b5e94f106ce12ff2dc5d7e35dab60e4dc751e26aaa0dc5b31d'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the withdrawal still succeeds
  for:
  - evidence-2
  - justification
- id: rp-code
  replay: '0x4e04b772d24432b5e94f106ce12ff2dc5d7e35dab60e4dc751e26aaa0dc5b31d'
  run: eip8151_signer_code
  ok: false
  says: with real code at validator 0x666ee8bd69bc7f09f1f596b257407704d38ffe37 the withdrawal reverts
  for:
  - evidence-2
  - what
- id: rp-deleg
  replay: '0x4e04b772d24432b5e94f106ce12ff2dc5d7e35dab60e4dc751e26aaa0dc5b31d'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that validator the withdrawal succeeds
  for:
  - evidence-2
  - what
- id: upgrader
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  fn: upgrader()(address)
  is: '0x09d2fa4c9536c58a672b469e017654e9d61b4923'
  says: the upgrader is 0x09d2fa4c9536c58a672b469e017654e9d61b4923
  for:
  - notes
- id: upgradefn
  source: '0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152'
  file: contracts/contracts/SunperpVault.sol
  line: 119
  has: function _authorizeUpgrade(address newImplementation) internal onlyUpgrader override {}
  says: only the upgrader can install new code
  for:
  - notes
- id: opcount
  call: '0x4d1be6c39fe3fb1362ff602a6c0cbb5b3bf64ec7'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x26dad9aff0b7a25cb40eba58d2c80f6e8234130942d17bd1ec8f5ad95a48c78e'
  is: '2'
  says: OPERATE_ROLE, which sends withdrawals, has two members
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d1be6c3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: SunperpVault proxy (impl 0x9ac0...0152). Withdrawals need ECDSA signatures
    from every validator of the stored set (three, power 1 each, no code; the only set ever added), no ERC-1271.
    The sole ADMIN_ROLE holder 0x8a92...1a1a (nonce 0) can add/remove validator sets (simulated); pending withdrawals
    expire or can be voided and re-signed, so PQ-17 not PQ-15. Replay passes under EIP-8151, reverts with code at
    validator 0x666e...fe37, passes with a 7702 delegation. 209,377.99 USDT and 11,597.01 USDC of users. INFORMATIONAL
    PQ-17, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

This vault pays withdrawals only when every validator of a stored set signs with ECDSA, three in the set in use; it holds 209,377.99 USDT. If a validator's account takes real code, withdrawals revert until the admin registers a new set; an EIP-7702 delegation keeps working.

## Evidence

- [verifyValidatorSignature](https://etherscan.io/address/0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152#code) recovers each signature with ECDSA and needs the full power of a stored validator set.
- [A real withdrawal](https://etherscan.io/tx/0x4e04b772d24432b5e94f106ce12ff2dc5d7e35dab60e4dc751e26aaa0dc5b31d) succeeds under EIP-8151 and reverts in a replay with real code at one of its validators.
- [0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a](https://etherscan.io/address/0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a), nonce 0, holds ADMIN_ROLE and can add and remove validator sets.

## Reviewer notes

### Mechanism

ERC1967Proxy of SunperpVault 0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152 (UUPS; _authorizeUpgrade requires upgrader 0x09d2fa4c9536c58a672b469e017654e9d61b4923, a Safe 1.4.1 proxy, 2 of 3 owners). withdraw and withdrawWhitelist (OPERATE_ROLE only; whenNotPaused, whenNotStopped) build a digest of id, chain id, this address, token, receiver, amount and deadline, then verifyValidatorSignature: keccak(abi.encode(validators)) must have a stored total power; each signature goes through OpenZeppelin ECDSA.recover (all gas to the precompile; a zero result reverts ECDSAInvalidSignature) and is matched in order against the validator list; the matched power must equal the total (totalPower * 3 / 3). The registered set used by the replayed withdrawal is 0x666ee8bd..fe37, 0x9c5292fa..ee2d, 0xcfc9f86b..a962, power 1 each, total 3, all without code. addValidator and removeValidator are ADMIN_ROLE only; the single ADMIN_ROLE and DEFAULT_ADMIN_ROLE holder is 0x8a92e0eb2c86b86cd5ccd6d0fc80c76b89db8a1a, an account without code and nonce 0, presumed live; eth_call of both from it returns at the block. Under EIP-8151 a validator whose account has real code recovers to zero, recover reverts and every withdrawal against a set that includes it fails; its signed but unsent withdrawals need new signatures from a new set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: verifyValidatorSignature uses ECDSA.recover only; SignatureChecker is imported but neither isValidSignature selector is in the implementation's code.
- Ruled out: direct-path: no function moves tokens out without the validator signatures; besides withdraw and withdrawWhitelist only an upgrade by the upgrader 0x09d2fa4c9536c58a672b469e017654e9d61b4923 (a Safe, 2 of 3) changes what pays out.
- Ruled out: breaks-by-itself: the replay of 0x4e04b772d24432b5e94f106ce12ff2dc5d7e35dab60e4dc751e26aaa0dc5b31d under EIP-8151 alone succeeds; the recovery forwards all gas.
- Ruled out: rechecked-later: the validators sign a withdrawal that is paid in the same call; the admin can register a new set and the validators can re-sign, so a validator migrating voids nothing the team cannot redo (not signature-rechecked).
- Ruled out: unused-implementation: this is the proxy in use (paused false, stopped false, a withdrawal at block 26,348,135); its implementation 0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152 was removed as code only. The family's other address is that implementation; no other card covers this address.
- Ruled out: value: 209,377.99 USDT of the tool's $220,765; the rest is in two other priced tokens, not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
