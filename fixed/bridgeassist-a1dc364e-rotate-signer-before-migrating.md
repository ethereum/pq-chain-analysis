---
id: bridgeassist-a1dc364e-rotate-signer-before-migrating
format: 2
title: BridgeAssist relayer keys must rotate before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a relayer moves its account to real code; the admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  name: BridgeAssist
  code: verified
  code_url: https://etherscan.io/address/0xa1dc364e4ec65337734afa3c851b60b83719176d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant RELAYER_ROLE to a new key with grantRole before a relayer moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: contracts/BridgeAssist.sol
  line: 293
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(data_), signature_);
  says: _verify recovers the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: contracts/BridgeAssist.sol
  line: 142
  has: hasRole(RELAYER_ROLE, _verify(hashedData, signature_))
  says: fulfill requires the recovered account to hold RELAYER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: pays
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: contracts/BridgeAssist.sol
  line: 151
  has: _dispenseTokens(toUser, transaction_.amount - currentFee);
  says: fulfill dispenses tokens in the same call that checks the signature
  for:
  - what
- id: sendnonce
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: contracts/BridgeAssist.sol
  line: 108
  has: 'nonce: nonce++'
  says: send increments the nonce for each recorded send
  for:
  - notes
- id: stored
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 55
  has: mapping(bytes32 => RoleData) private _roles;
  says: the role membership is kept in contract storage
  for:
  - what
- id: grant
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole grants a role, callable by the role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole removes a role, callable by the role's admin role
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover builtin with no gas limit
  for:
  - justification
  - what
- id: revert0
  source: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 153
  has: if (signer == address(0)) {
  says: a failed recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: adminrole
  call: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is the admin role of RELAYER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: feewallet
  call: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: feeWallet()(address)
  is: '0x0Ed2F2a8c95b856a3e4ce305f0776d9e82c46b45'
  says: the feeWallet getter returns 0x0Ed2F2a8c95b856a3e4ce305f0776d9e82c46b45
  for:
  - action
  - evidence-2
  - justification
  - what
- id: feeadmin
  call: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0Ed2F2a8c95b856a3e4ce305f0776d9e82c46b45'
  is: true
  says: feeWallet holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x0ed2f2a8c95b856a3e4ce305f0776d9e82c46b45'
  is: empty
  says: feeWallet is an account with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0x0ed2f2a8c95b856a3e4ce305f0776d9e82c46b45'
  is: 3
  says: feeWallet has sent 3 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: token
  call: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: token()(address)
  is: '0x0060F7C79dA842F4072209A61bBdC9b25Bb323a3'
  says: the token is 0x0060F7C79dA842F4072209A61bBdC9b25Bb323a3
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x0060f7c79da842f4072209a61bbdc9b25bb323a3'
  fn: symbol()(string)
  is: PARAS
  says: the token is PARAS
  for:
  - evidence-3
  - what
- id: balance
  call: '0x0060f7c79da842f4072209a61bbdc9b25bb323a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  is: 100000000000000000000000000
  says: the contract holds 100,000,000 PARAS at the block
  for:
  - evidence-3
  - what
- id: nonce0
  call: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: nonce()(uint256)
  is: 0
  says: no send has been recorded on this chain
  for:
  - notes
- id: no1271
  bytecode: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is absent from the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271-old
  bytecode: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is absent from the code
  for:
  - evidence-1
  - justification
  - what
- id: sel-grant
  selector: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: grantRole(bytes32,address)
  says: the compiled code contains grantRole
  for:
  - action
  - evidence-2
  - what
- id: sel-revoke
  selector: '0xa1dc364e4ec65337734afa3c851b60b83719176d'
  fn: revokeRole(bytes32,address)
  says: the compiled code contains revokeRole
  for:
  - evidence-2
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
- who: r-a1dc364e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): BridgeAssist fulfills PARAS transfers on ECDSA
    signatures from accounts holding RELAYER_ROLE, which feeWallet (DEFAULT_ADMIN_ROLE, live EOA) can grant and
    revoke; a relayer whose account takes real code stops being accepted until replaced, a 7702 delegation keeps
    working. At block 26,438,999 the contract is unpaused and holds 100,000,000 PARAS; which accounts hold RELAYER_ROLE
    is open in Questions (candidate). Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate card: every stated claim holds \u2014 fulfill checks ECDSA against RELAYER_ROLE, feeWallet holds DEFAULT_ADMIN_ROLE and can grant/revoke, contract is unpaused with 100,000,000 PARAS; the role-member question is open as declared."
  claims: "1be35a98cd1fd5828daf7fd41e5f31b25fed7ec592526e1b40ae72df05d18164"
related: []
---

## What happens

BridgeAssist releases PARAS tokens when fulfill is called with a transaction signed by a RELAYER_ROLE holder. The admin can grant or revoke the stored role. A relayer whose account takes real code is no longer accepted and its signatures are refused; an EIP-7702 delegation keeps working.

## Evidence

- [fulfill](https://etherscan.io/address/0xa1dc364e4ec65337734afa3c851b60b83719176d#code) recovers signatures with ECDSA and requires the recovered account to hold RELAYER_ROLE, with no ERC-1271 path.
- The admin [feeWallet](https://etherscan.io/address/0x0Ed2F2a8c95b856a3e4ce305f0776d9e82c46b45) holds DEFAULT_ADMIN_ROLE and can grant or revoke RELAYER_ROLE.
- The [contract](https://etherscan.io/address/0xa1dc364e4ec65337734afa3c851b60b83719176d#readContract) is unpaused and holds 100,000,000 PARAS.

## Reviewer notes

### Mechanism

fulfill (BridgeAssist.sol lines 124-162) requires transaction_.toChain to equal CURRENT_CHAIN and transaction_.fromChain to be supported, hashes abi.encode(transaction_), rejects a fulfilled hash, then requires hasRole(RELAYER_ROLE, _verify(hashedData, signature_)) on line 142. _verify (lines 289-294) returns ECDSA.recover(ECDSA.toEthSignedMessageHash(data_), signature_) on line 293; ECDSA.tryRecover calls the ecrecover builtin and treats address(0) as InvalidSignature (ECDSA.sol lines 152-155). RELAYER_ROLE membership is kept in AccessControl._roles (AccessControl.sol line 55); grantRole and revokeRole (lines 144-161) are callable by the role's admin role, and getRoleAdmin(RELAYER_ROLE) returns DEFAULT_ADMIN_ROLE (0x00), held by feeWallet at the block. feeWallet is an EOA with nonce 3. paused() is false and the contract holds 100,000,000 PARAS. Neither ERC-1271 selector is in the bytecode. Under EIP-8151 the recovery returns no address for an account with real code, so ECDSA.recover reverts and fulfill fails for that relayer; a 7702 delegation still recovers. nonce() is 0, so send has not run on this chain; fulfill has no counter, and role membership needs logs, asked in Questions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: neither isValidSignature selector is in the bytecode (no1271, no1271-old), and no function that recovers tests the signer's code (recover).
- Ruled out: Fixed gas amount: the source passes no gas limit to ecrecover; _verify calls ECDSA.recover, which uses the ecrecover builtin (ecdsa).
- Ruled out: Signature rechecked later: fulfill verifies the signature and dispenses tokens in the same call (role, pays).
- Ruled out: Unused implementation: this address is not a proxy, is unpaused and holds 100,000,000 PARAS (paused, balance).
- Ruled out: Send path: nonce() is 0, so send has not run on this chain (nonce0, sendnonce); fulfill has no counter, so whether it was called and which accounts hold RELAYER_ROLE need logs.
- Ruled out: Path state at the block: not closed; the contract is unpaused (paused) and feeWallet holds DEFAULT_ADMIN_ROLE and is a live EOA (feeadmin, admincode, adminnonce), so the role can be granted; which accounts hold RELAYER_ROLE is asked in Questions.
- Ruled out: Another signer kind: fulfill compares the recovered address with the stored RELAYER_ROLE role; no owner or fixed key is compared (role, stored).

### Questions

- Which accounts hold RELAYER_ROLE at block 26,438,999, and has fulfill been called at this address? Role members and fulfill history are in RoleGranted, RoleRevoked and FulfilledTokens logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
