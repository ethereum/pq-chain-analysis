---
id: tokenrecycler-2fdcdb17-fixed-signer
format: 2
title: PERQ recycling stops for good if its oracle moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the recycling and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  name: TokenRecycler
  code: verified
  code_url: https://etherscan.io/address/0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new recycler with another oracle key before the current oracle's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  file: contracts/TokenRecycler.sol
  line: 93
  has: address signer = keccak256(abi.encodePacked(price, deadline)).toEthSignedMessageHash().recover(signature);
  says: recycle recovers the signer of the price and deadline with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  file: contracts/TokenRecycler.sol
  line: 94
  has: require(hasRole(ORACLE_ROLE, signer), 'Signer is not the oracle');
  says: the recovered address must hold the oracle role
  for:
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  file: contracts/TokenRecycler.sol
  lines:
  - 103
  - 110
  has: ERC20Burnable(address(recycledToken)).burnFrom(msg.sender, burnAmount);
  says: recycle credits amount times the signed price as rewards and burns the caller's tokens
  for:
  - what
- id: grants
  source: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  file: contracts/TokenRecycler.sol
  lines:
  - 63
  - 64
  has: _grantRole(ORACLE_ROLE, oracle);
  says: the constructor grants only ADMIN_ROLE and ORACLE_ROLE, never the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grantrole
  source: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: granting a role needs that role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the oracle role is the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rootadmin
  call: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role is its own admin, so only a holder can grant it
  for:
  - action
  - evidence-2
  - what
- id: granted
  logs: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 21273083
  to: 21273083
  count: 2
  says: 'the deployment granted exactly two roles: the admin role and the oracle role'
  for:
  - evidence-2
  - what
- id: no-admin
  call: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc2db1f645080bf9e448a7194d6bf4d0d30df5253'
  is: 'false'
  says: the contract's admin does not hold the default admin role
  for:
  - what
- id: no-admin-deployer
  call: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8910e54d12aa925d6e6d89dba48f9681e2544291'
  is: 'false'
  says: the deployer does not hold the default admin role
  for:
  - what
- id: oracle
  call: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x68e79a7bf1e0bc45d0a330c573bc367f9cf464fd326078812f301165fbda4ef1'
  - '0xf8ef200d5311ba79c9e65416760c593474b1d84e'
  is: 'true'
  says: 0xf8ef…d84e holds the oracle role at the block
  for:
  - what
- id: oracle-code
  code: '0xf8ef200d5311ba79c9e65416760c593474b1d84e'
  is: empty
  says: the oracle's account has no code at the block
  for:
  - notes
- id: token
  call: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: recycledToken()(address)
  is: '0x2a414884a549ef5716bc1a4e648d3dc03f08b2cf'
  says: the recycled token is 0x2a41…b2cf
  for:
  - what
- id: symbol
  call: '0x2a414884a549ef5716bc1a4e648d3dc03f08b2cf'
  fn: symbol()(string)
  is: PERQ
  says: the recycled token is PERQ
  for:
  - what
- id: no-1271
  selector: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call
  for:
  - evidence-1
- id: "who-sends"
  source: "0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa"
  file: "contracts/TokenRecycler.sol"
  line: 96
  has: "require(recycledToken.balanceOf(msg.sender) >= amount, 'Insufficient amount of tokens');"
  says: "recycle acts for its sender: holders send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2fdcdb17, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TokenRecycler burns PERQ and credits rewards at a price signed by one oracle key with ECDSA, with
    no ERC-1271 branch. Moved from rotate-signer to fixed-signer: the oracle role''s admin is the default admin
    role, which nobody holds, and roles are granted only in the constructor, so the key cannot be replaced. PQ-17
    migration notice, INFORMATIONAL, re-rated from LOW: nothing breaks unless the oracle''s account takes real code,
    after which recycling stops for good; the fix is a new recycler with another oracle key. The path is open (oracle
    holds its role, PERQ not paused) but unused in 90 days. The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover then ORACLE_ROLE, no ERC-1271, oracle role admin is an unheld default admin so the key is fixed; INFORMATIONAL PQ-17 fits."
  claims: "e2f63ac61ec21e5977466d535d97f29f49b8804c0fd7ea3bd53e2b9189f68327"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only recycling stops; rewards are a ledger credit with no on-chain payout, and holders keep their tokens; no one can grant the oracle role again, so third-party holds."
  claims: "d043754b6b453173c7bbc543acac5128d45e958bd25c855d12c0c8142fa61d50"
related: []
---

## What happens

This contract burns PERQ tokens and credits rewards at a price that one oracle key signs with ECDSA. If that key's account moves to real code, recycling stops; no function can add another oracle. Holders cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [recycle](https://etherscan.io/address/0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa#code) recovers the price signature with ECDSA and requires the oracle role; it never asks the signer's account.
- The [constructor](https://etherscan.io/address/0x2fdcdb17799557dce6f26921f12b7fa1dbcd79fa#code) grants the oracle role and no default admin, so nobody can grant that role again.

## Reviewer notes

### Mechanism

recycle (TokenRecycler.sol, line 93) recovers the signer of keccak256(price, deadline) with ECDSA and on line 94 requires that it holds ORACLE_ROLE; it then credits amount * price to addressToReward, sends the beneficiary share and burns the rest of the caller's PERQ. The constructor (lines 63-64) grants ADMIN_ROLE to 0xc2db1f645080bf9e448a7194d6bf4d0d30df5253 and ORACLE_ROLE to 0xf8ef200d5311ba79c9e65416760c593474b1d84e, an account with no code. The contract never calls _setRoleAdmin, so getRoleAdmin(ORACLE_ROLE) is DEFAULT_ADMIN_ROLE (0x00), whose admin is itself, and nobody was ever granted it: grantRole (AccessControl.sol line 122) can never succeed for ORACLE_ROLE. ADMIN_ROLE only sets the beneficiary, its share, and withdraws tokens or ETH. The oracle can renounce its role but nothing can add a new one. The contract is not a proxy and has no copies. Amended text: holders need the key's signature and lose the recycling when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: neither isValidSignature selector is in the runtime code, and recycle has no code test (lines 86-114).
- Ruled out: a direct path: recycle is the only function that credits rewards, and it always needs the oracle signature (lines 86-114).
- Ruled out: a second oracle granted later: only the constructor grants roles (lines 63-64), the deployment block holds exactly two RoleGranted logs, and the default admin role is held by neither the admin nor the deployer.
- Ruled out: use by proxies or copies: the study's tables list no proxy, clone or copy running this code; the address was initialized by its own constructor.
- Ruled out: a path closed today: the oracle holds its role at the block and the token's implementation has burnFrom; whether anyone still calls recycle was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
