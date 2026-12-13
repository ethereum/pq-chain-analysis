---
id: droperc20-06f7a9c2-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06f7a9c2783db50380467848bc8e1b363ba0c09c'
  name: DropERC20
  code: verified
  code_url: https://etherscan.io/address/0xee842830c4808a1b539ea73f7d61bc2e39bceca3#code
  proxy_of: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  copies: 39
  family: 39a3fa3a03474bf1bb84b02c7289e145
  upgradeable: 'no'
  admin: '0xfa34d2f0df004e9473dac3c996a3693ae37e7525'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: clone-code
  bytecode: '0x06f7a9c2783db50380467848bc8e1b363ba0c09c'
  has: 3d3d3d3d363d3d37363d73ee842830c4808a1b539ea73f7d61bc2e39bceca35af43d3d93803e602a57fd5bf3
  says: the address's 44-byte code delegates every call to the fixed implementation 0xee842830, with no way to change
    it
  for:
  - proxy_of
  - upgradeable
- id: clone-target
  call: '0x00000000000000000000000000000000000c1013'
  fn: cloneTarget()(address)
  override:
    '0x00000000000000000000000000000000000c1013':
      code: '0x6014600b600c7306f7a9c2783db50380467848bc8e1b363ba0c09c3c60206000f3'
  is: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  says: a stub that copies bytes 11 to 30 of this address's real code at the block returns the delegate target 0xee842830
  for:
  - proxy_of
- id: contract-name
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: contracts/prebuilts/drop/DropERC20.sol
  line: 35
  has: contract DropERC20 is
  says: the implementation is the DropERC20 contract
  for:
  - name
- id: ctype
  call: '0x06f7a9c2783db50380467848bc8e1b363ba0c09c'
  fn: contractType()(bytes32)
  is: '0x44726f7045524332300000000000000000000000000000000000000000000000'
  says: the address reports its contract type as DropERC20
  for:
  - name
- id: no-1271
  bytecode: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 56
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 142
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-body
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 173
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 182
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  line: 189
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x06f7a9c2783db50380467848bc8e1b363ba0c09c'
  fn: totalSupply()(uint256)
  is: 0
  says: no token exists at this address at the block
  for:
  - evidence-3
  - what
- id: claim-count
  call: '0x06f7a9c2783db50380467848bc8e1b363ba0c09c'
  fn: claimCondition()(uint256,uint256)
  is:
  - 0
  - 0
  says: no claim phase is set at the block
  for:
  - evidence-3
  - what
- id: setcc
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: contracts/extension/Drop.sol
  lines:
  - 78
  - 83
  has: if (!_canSetClaimConditions()) {
  says: setClaimConditions sets claim phases for whoever _canSetClaimConditions allows
  for:
  - evidence-3
- id: setcc-role
  source: '0xee842830c4808a1b539ea73f7d61bc2e39bceca3'
  file: contracts/prebuilts/drop/DropERC20.sol
  lines:
  - 196
  - 197
  has: return hasRole(DEFAULT_ADMIN_ROLE, _msgSender());
  says: the default admin may set claim phases
  for:
  - evidence-3
- id: admin
  call: '0x06f7a9c2783db50380467848bc8e1b363ba0c09c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xfa34d2f0df004e9473dac3c996a3693ae37e7525'
  says: the default admin is 0xfa34d2f0
  for:
  - admin
  - evidence-3
- id: admin-count
  call: '0x06f7a9c2783db50380467848bc8e1b363ba0c09c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: there is one default admin
  for:
  - admin
  - evidence-3
- id: admin-eoa
  code: '0xfa34d2f0df004e9473dac3c996a3693ae37e7525'
  is: empty
  says: the admin is an account with no code
  for:
  - evidence-3
- id: admin-nonce
  nonce: '0xfa34d2f0df004e9473dac3c996a3693ae37e7525'
  min: 267
  says: 'the admin has sent 267 transactions: a live key'
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06f7a9c2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''No token exists yet'' and ''no claim phase has ever been set'' are not backed: (0,0)
    and a zero supply are also what an emptied phase list (Drop.sol 96-102) or burned tokens (burn, line 26) leave;
    it should say ''The supply is zero and no claim phase is set.'' (the card was edited after this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19. Refuter objected that the reads show only the state at the block, not
    that no token or claim phase ever existed; reworded in the card and its notes.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the 44-byte clone delegates to the DropERC20 implementation; permit and delegateBySig recover with ECDSA and act for the recovered holder, with no ERC-1271 selector; approve and delegate take no signature; totalSupply and claimCondition read zero at the block; the single default admin, a live account without code, can set claim phases."
  claims: "e41bb6987ceb643e4bd6aab65922abff6748309419edc7f5a669df28610f051c"
related: []
---

## What happens

This token lets a holder approve a spender and delegate votes by ECDSA signature, or by direct approve and delegate calls. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The supply is zero and no claim phase is set.

## Evidence

- [permit](https://etherscan.io/address/0xee842830c4808a1b539ea73f7d61bc2e39bceca3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xee842830c4808a1b539ea73f7d61bc2e39bceca3#code) recovers the signer with ECDSA and delegates that signer's votes; approve and delegate take no signature.
- At this [address](https://etherscan.io/address/0x06f7a9c2783db50380467848bc8e1b363ba0c09c#readProxyContract) the supply is zero and no claim phase is set; its one admin can set one.

## Reviewer notes

### Mechanism

The address is a 44-byte clone that delegates every call to the thirdweb DropERC20 implementation at 0xee842830; the target is fixed in its code. permit (ERC20PermitUpgradeable.sol, line 56) recovers the signer on line 71 and requires it to equal the holder on line 72. delegateBySig (ERC20VotesUpgradeable.sol, line 173) recovers the signer on line 182 and delegates that signer's votes on line 189. approve (ERC20Upgradeable.sol, line 141) and delegate (ERC20VotesUpgradeable.sol, line 166) act for the caller with no signature. Neither isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. At the block totalSupply is zero and claimCondition() reports no phase set; tokens are minted only through claim, whose phases setClaimConditions sets for the DEFAULT_ADMIN_ROLE, held by one account with no code and nonce 267.

### Checks

- Header facts: this address alone, at block 26,438,999; 39 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code.
- Ruled out: an unused implementation: this address is an initialized clone with its own name, symbol, admin and sale recipient, not the implementation.
- Ruled out: a closed path: no claim phase is set and the supply is zero, but the admin, an account with no code that has sent 267 transactions, can set claim phases, so tokens and holders can still appear.
- Ruled out: a rated issue: the dossier lists no replay and no transaction calling this address in the 90 days to the block; the recovery forwards all gas through the ECDSA library.
- Ruled out: meta-transactions through an ERC-2771 trusted forwarder: the forwarder checks its own signatures; it is not this contract's recovery.
- Ruled out: 38 other addresses run the same code; each is its own row, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
