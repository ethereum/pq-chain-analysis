---
id: clearinghouse-3077175e-signature-rechecked
format: 2
title: Creditors lose a defaulting debtor's collateral if its account takes real code
status: confirmed
severity: HIGH
justification: A debtor's signature fails once its account takes real code, costing creditors collateral; a live
  admin can upgrade.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  name: ClearingHouse
  project: 4mica
  code: verified
  code_url: https://etherscan.io/address/0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf#code
  proxy_of: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Upgrade the ClearingHouse to ask signers with real code through ERC-1271 before any debtor moves its account
  to real code.
evidence_level: source
checks:
- id: settle
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 471
  - 475
  has: function settleDefaultsFromCollateralBatch(bytes32 cycleId, DebtorEntry[] calldata entries) external nonReentrant
    restricted
  says: settleDefaultsFromCollateralBatch is external, nonReentrant and restricted
  for:
  - evidence-1
  - what
- id: restricted
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/manager/AccessManagedUpgradeable.sol
  lines:
  - 72
  - 75
  has: modifier restricted() { _checkCanCall(_msgSender(), _msgData()); _; }
  says: the restricted modifier checks the caller with the authority for this selector
  for:
  - what
- id: can-call-src
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/manager/AccessManagedUpgradeable.sol
  lines:
  - 115
  - 132
  has: AuthorityUtils.canCallWithDelay( authority(), caller, address(this), bytes4(data[0:4]) );
  says: the authority decides whether a caller may call this contract's function selector
  for:
  - notes
- id: resolved
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 486
  - 489
  has: if (entry.netDebit == 0 || participant.paid || participant.defaulted)
  says: an entry is settled only for a debtor that has not paid or already defaulted
  for:
  - evidence-1
  - what
- id: finality
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 729
  - 735
  has: if (block.timestamp <= finalityDeadline)
  says: settlement requires the cycle's finality deadline to have passed
  for:
  - notes
- id: checkpoint
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 814
  - 824
  has: if (!_signedBy(entry.debtor, hashCheckpoint(checkpoint), entry.checkpointSignature))
  says: the checkpoint signature is rechecked against the debtor named in the entry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tail
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 830
  - 850
  has: if (!_signedBy(entry.debtor, hashPaymentAuthorization(authorization), entry.tailSignatures[i]))
  says: each payment authorization in the tail is rechecked against the debtor named in the entry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signedby
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 854
  - 857
  has: ECDSA.tryRecoverCalldata(digest, signature)
  says: a signature counts only when ECDSA recovers the debtor's address, with no ERC-1271 path
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 189
  - 192
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: an empty ecrecover result is returned as InvalidSignature, so the check fails
  for:
  - evidence-2
  - justification
  - what
- id: skip
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 497
  - 500
  has: emit SettlementSkipped(cycleId, entry.debtor, "invalid authorization");
  says: a debtor whose authorization fails is skipped and its collateral is not seized
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: seize
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 510
  - 518
  has: cycle.totalDefaultCovered += seized;
  says: collateral seized through treasury.seizeUpTo is added to the cycle's default cover
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: funded
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 752
  - 755
  has: return cycle.totalPaidIn + cycle.totalDefaultCovered + $.cycleTopUp[cycleId];
  says: the default cover is part of what funds the cycle's creditors
  for:
  - justification
  - what
- id: abandon
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 611
  - 626
  has: cycle.status = CycleStatus.Shortfall;
  says: after finality plus seven days an underfunded cycle with an unresolved debtor becomes a shortfall
  for:
  - justification
  - what
- id: prorata
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 765
  - 779
  has: return Math.mulDiv(netCredit, _available(cycleId, cycle), cycle.totalNetCredit - $.creditResolved[cycleId]);
  says: in a shortfall creditors are paid pro rata from what the cycle holds, not their full credit
  for:
  - justification
  - what
- id: pay
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 357
  - 362
  has: if (block.timestamp > submissionDeadline) { revert PaymentWindowElapsed(SafeCast.toUint64(submissionDeadline));
    }
  says: a debtor can pay only until the submission deadline
  for:
  - notes
- id: upgrade
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  line: 152
  has: function _authorizeUpgrade(address) internal override restricted {}
  says: the implementation's upgrade function is restricted through the authority
  for:
  - action
  - evidence-3
  - justification
- id: uups
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: lib/openzeppelin-contracts/contracts/proxy/utils/UUPSUpgradeable.sol
  lines:
  - 88
  - 91
  has: function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy
    { _authorizeUpgrade(newImplementation); _upgradeToAndCallUUPS(newImplementation, data); }
  says: upgradeToAndCall (selector 0x4f1ef286) calls the restricted _authorizeUpgrade
  for:
  - action
  - evidence-3
  - justification
- id: init
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  lines:
  - 146
  - 150
  has: if (manager.code.length == 0) revert AccessManagedInvalidAuthority(manager);
  says: initialize sets the AccessManager as the proxy's authority, once
  for:
  - evidence-3
- id: team
  source: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  file: src/ClearingHouse.sol
  line: 136
  has: string private constant EIP712_NAME = "4micaClearingHouse";
  says: the contract's EIP-712 domain name is 4micaClearingHouse
  for:
  - project
- id: authority
  call: '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  fn: authority()(address)
  is: '0xA6148BFbDA01B8B8AAdB3ba2D381F4F7c66490bc'
  says: the proxy's authority is AccessManager 0xA6148BFbDA01B8B8AAdB3ba2D381F4F7c66490bc
  for:
  - action
  - admin
  - evidence-3
  - justification
- id: role-settle
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  - '0xe923646b'
  is: 4
  says: settleDefaultsFromCollateralBatch's selector maps to role 4 on the AccessManager
  for:
  - evidence-3
  - what
- id: role-commit
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  - '0xe5716bb5'
  is: 4
  says: commitCycle's selector maps to role 4 on the AccessManager
  for:
  - notes
- id: role-upgrade
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  - '0x4f1ef286'
  is: 6
  says: upgradeToAndCall's selector maps to role 6 on the AccessManager
  for:
  - action
  - evidence-3
  - justification
- id: operator-role
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 4
  - '0x1b6ee7479021835e9661929da6143e1b0b65c422'
  is:
  - true
  - 0
  says: role 4 is held by 0x1b6ee7479021835e9661929da6143e1b0b65c422 at the block
  for:
  - evidence-3
  - what
- id: operator-code
  code: '0x1b6ee7479021835e9661929da6143e1b0b65c422'
  is: empty
  says: the account holding role 4 has no code
  for:
  - notes
- id: operator-nonce
  nonce: '0x1b6ee7479021835e9661929da6143e1b0b65c422'
  is: 18
  says: the account holding role 4 has sent 18 transactions
  for:
  - notes
- id: has-role
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 6
  - '0xdcdb53f7de9f156e412185b1cabe0980d01408d9'
  is:
  - true
  - 2592000
  says: the Safe 0xdcdb53f7 holds the upgrade role 6 with a 30-day execution delay
  for:
  - action
  - evidence-3
  - justification
- id: has-admin
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 0
  - '0xdcdb53f7de9f156e412185b1cabe0980d01408d9'
  is:
  - true
  - 259200
  says: the Safe also holds role 0, the admin of role 4, with a 3-day delay
  for:
  - action
  - justification
- id: can-call
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0xdcdb53f7de9f156e412185b1cabe0980d01408d9'
  - '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  - '0x4f1ef286'
  is:
  - false
  - 2592000
  says: the Safe can call upgradeToAndCall only after a 30-day delay
  for:
  - action
  - evidence-3
  - justification
- id: not-closed
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: isTargetClosed(address)(bool)
  args:
  - '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  is: false
  says: the AccessManager has not closed the ClearingHouse as a target
  for:
  - action
  - evidence-3
  - justification
- id: role-admin
  call: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  fn: getRoleAdmin(uint64)(uint64)
  args:
  - 4
  is: 0
  says: role 4 is administered by role 0
  for:
  - action
  - justification
- id: safe-code
  code: '0xdcdb53f7de9f156e412185b1cabe0980d01408d9'
  is: contract
  bytes: 123
  says: the role holder is a contract with 123 bytes of code
  for:
  - action
  - evidence-3
  - justification
- id: safe-threshold
  call: '0xdcdb53f7de9f156e412185b1cabe0980d01408d9'
  fn: getThreshold()(uint256)
  is: 2
  says: the role holder's Safe threshold is 2
  for:
  - action
  - evidence-3
  - justification
- id: safe-owners
  call: '0xdcdb53f7de9f156e412185b1cabe0980d01408d9'
  fn: getOwners()(address[])
  is:
  - '0x0B2A5c40bbB6F635067d71d9Ab86A2E6BE19C2C6'
  - '0xd1cD3aF158f41FCEB0b16480ede4daA138fA54d6'
  - '0x4a29Ac964AACD2F189645829426BB1fbb851218e'
  says: the Safe has three owners
  for:
  - action
  - evidence-3
  - justification
- id: safe-nonce
  call: '0xdcdb53f7de9f156e412185b1cabe0980d01408d9'
  fn: nonce()(uint256)
  is: 2
  says: the Safe has executed 2 transactions
  for:
  - action
  - evidence-3
  - justification
- id: proxy-code
  code: '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  is: contract
  bytes: 130
  says: the proxy has 130 bytes of code
  for:
  - evidence-3
- id: impl-slot
  storage: '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  says: the EIP-1967 implementation slot points to 0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf
  for:
  - evidence-3
- id: impl-code
  code: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  is: contract
  bytes: 19834
  says: the implementation has 19,834 bytes of code
  for:
  - notes
- id: sel-settle
  selector: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  fn: settleDefaultsFromCollateralBatch(bytes32,(address,uint256,bytes32[],(address,bytes32,address,uint256,uint64),bytes,(address,bytes32,address,uint256,uint256,uint64,bytes32)[],bytes[])[])
  says: the settle selector 0xe923646b is present in the implementation code
  for:
  - notes
- id: sel-upgrade
  selector: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  fn: upgradeToAndCall(address,bytes)
  says: the upgradeToAndCall selector 0x4f1ef286 is present in the implementation code
  for:
  - action
  - evidence-3
- id: no-1271
  bytecode: '0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is absent from the implementation bytecode
  for:
  - action
  - evidence-2
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  is: 0
  says: the ClearingHouse holds no ETH at the block
  for:
  - notes
- id: treasury
  call: '0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4'
  fn: treasury()(address)
  is: '0x4748Ad85CDA806accAD422E10723C52213fC5CB2'
  says: the ClearingHouse seizes collateral through Treasury 0x4748Ad85CDA806accAD422E10723C52213fC5CB2
  for:
  - notes
- id: treasury-paused
  call: '0x4748ad85cda806accad422e10723c52213fc5cb2'
  fn: paused()(bool)
  is: false
  says: the Treasury is not paused at the block
  for:
  - notes
- id: logs-role
  logs: '0xa6148bfbda01b8b8aadb3ba2d381f4f7c66490bc'
  topic: '0xf98448b987f1428e0e230e1f3c6e2ce15b5693eaf31827fbd0b1ec4b424ae7cf'
  from: 26606000
  to: 26607999
  count: 10
  has: 0000000000000000000000001b6ee7479021835e9661929da6143e1b0b65c422
  says: RoleGranted logs grant role 4 to the operator and role 6 to the Safe in blocks 26,606,306 to 26,606,340
  for:
  - evidence-3
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for a signer with real code; only its own code can vouch and a warm
    signer only cuts the price
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3077175e, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: kept: Verified ClearingHouse proxy 0x3077175e (implementation 0x9a074d2b): settleDefaultsFromCollateralBatch
    (0xe923646b, restricted role 4) rechecks the debtor''s signed checkpoint and payment authorizations with ECDSA.tryRecoverCalldata
    only (ClearingHouse.sol 808-857), skips the entry when the signature fails, and does not seize the debtor''s
    collateral for creditors. PQ-15 voided-by-migration, LOW: creditors lose collateral cover (funds-loss) when
    a debtor moves its account to real code, and a live admin can upgrade (authority AccessManager 0xa6148b; upgrade
    role 6 held by a 2-of-3 Safe 0xdcdb53f7 with 30-day delay; role 4 held by operator 0x1b6ee7). Fix: upgrade to
    ask signers with real code through ERC-1271 before any debtor moves its account to real code. Refuter agreed.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm settleDefaultsFromCollateralBatch re-checks the debtor's checkpoint and tail signatures with ECDSA only, skips on failure, and a live role-6 Safe can upgrade; PQ-15 fits, no duplicate."
  claims: "b0340258b570e97c40c56fd324c9a0e2a028562e460203c8d6f27b78a4a513fc"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "8ae20ca8d3750b2242156f6f5672a00f09c21749c8e3e7df3713c121d058cdc0"
related: []
---

## What happens

A keeper re-checks a defaulting debtor's signed checkpoints to seize collateral for creditors. If its account has real code, the check fails, the entry is skipped, and creditors lose that cover. Warming it only cuts the price; only the debtor's own code could vouch, and it gains by not vouching.

## Evidence

- [settleDefaultsFromCollateralBatch](https://etherscan.io/address/0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf#code) re-checks a defaulting debtor's signed checkpoint and payment authorizations and skips the entry when the recovery does not equal the debtor.
- [ClearingHouse](https://etherscan.io/address/0x9a074d2b28a86508ecbf7e8df09f882e28a8afcf#code) checks those signatures with ECDSA only, with no ERC-1271 path; a debtor whose account has real code makes the check fail and its collateral is not seized.
- [The proxy](https://etherscan.io/address/0x3077175e9d3eeb6b4194d0949eb9ebb2f23a44a4#code) is live: its settlement role 4 is held by an operator, and its upgrade role 6 is held by a 2-of-3 Safe with a 30-day delay, so the team can upgrade it to accept ERC-1271.

## Reviewer notes

### Mechanism

Proxy 0x3077175e (ERC-1967) delegates to ClearingHouse 0x9a074d2b; authority() is AccessManager 0xA6148BFb (initialize 146-150). settleDefaultsFromCollateralBatch (ClearingHouse.sol 471-524, selector 0xe923646b, restricted) needs a cycle in PaymentWindowOpen or Defaulted status past its finality deadline (478-481, 729-735). Per entry it checks the Merkle proof (490-495) and _authorizedGross (808-852): the checkpoint (814-824) and tail authorizations (830-850) must recover entry.debtor. _signedBy (854-857) calls ECDSA.tryRecoverCalldata only; an empty ecrecover gives InvalidSignature (ECDSA.sol 189-192), so the entry is skipped (497-500), treasury.seizeUpTo (510) is not called, and the collateral is not added to totalDefaultCovered (515-517), which funds the cycle (752-755). After finality plus 7 days (134) abandonUnresolvedDebits (611-626) sets Shortfall and creditors are paid pro rata (765-779). The debtor signed off chain and gains by migrating. Upgrade: _authorizeUpgrade is restricted (152); upgradeToAndCall is role 6, held by the 2-of-3 Safe 0xdcdb53f7 with a 30-day delay (canCall false, 2,592,000), target not closed; role 0 (admin) is held by that Safe; settle/commit are role 4, held by 0x1b6ee747. Accepting ERC-1271 is a simple upgrade, but creditors lose collateral without it: HIGH under R4.

Rated HIGH (R4, the owner, 2026-12-25): creditors lose collateral without the update.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: ERC-1271 or code-size path: _signedBy only calls ECDSA.tryRecoverCalldata (854-857); 0x1626ba7e is absent from the bytecode.
- Ruled out: unused implementation: this is the ERC-1967 proxy in use; the slot holds 0x9a074d2b, authority() is set, and initialize has run.
- Ruled out: key state: the signer is entry.debtor, named in the entry and compared with the recovery (814-824, 844-846).
- Ruled out: setter / taken-back: no function cancels a debtor's checkpoint or authorization; paying netDebit before the submission deadline (357-362) funds the creditors instead.
- Ruled out: breaks with nobody migrating: no fixed gas; ECDSA.tryRecoverCalldata reaches Solidity's ecrecover with all remaining gas (ECDSA.sol 189); no replay in the dossier.
- Ruled out: value: Multicall3 getEthBalance returns 0 ETH; the tool reads no priced tokens (value.usd 0); other tokens it may have held were not listed.
- Ruled out: no copies or dependents are listed; whether any cycle exists is recorded only in events and was not read; the card does not claim one.
- Ruled out: signatures checked in the same call that uses them (permits, quotes) are a different issue.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): creditors lose collateral without the update.

