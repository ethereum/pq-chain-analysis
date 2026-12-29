---
id: tunnelcontract-374368fb-rotate-signer-before-migrating
format: 2
title: 'WFBTC locked in the FBTC tunnel is stuck if two executors take real code'
status: candidate
severity: HIGH
justification: 'Users can''t make an executor vouch; if two of four move, locked WFBTC stays until the tunnel''s admin upgrades it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8'
  code: bytecode
  code_url: https://etherscan.io/address/0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a#code
  proxy_of: '0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a'
  copies: 9
  family: 360854de617c4663d3b2c58a0842331c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: 'Replace any executor with updateExecutors, or upgrade the tunnel, before a second executor''s account takes real code.'
evidence_level: source
checks:
- id: ecrecover
  source: '0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a'
  file: contracts/utils/SigVerifier.sol
  line: 19
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: a signature counts only if ecrecover returns the named signer; there is no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a'
  file: contracts/utils/Permissions.sol
  lines:
  - 246
  - 249
  has: __checkSignature(digest, r[i], yParityAndS[i], executor);
  says: every executor named in a call must have signed
  for:
  - evidence-1
- id: member
  source: '0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a'
  file: contracts/utils/Permissions.sol
  lines:
  - 272
  - 279
  has: require(isExecutor, "Non-executor");
  says: each signer must be in the active executor set
  for:
  - what
- id: rotate
  source: '0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a'
  file: contracts/utils/Permissions.sol
  lines:
  - 182
  - 200
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new set when the current executors sign it
  for:
  - action
  - justification
  - what
- id: unlock
  source: '0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a'
  file: contracts/Tunnel/LockContract.sol
  lines:
  - 158
  - 164
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: executeUnlock, which releases locked tokens, needs the executors' signatures
  for:
  - what
- id: set
  call: '0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8'
  fn: getActiveExecutors()(address[],uint256,uint256,uint256)
  is:
  - - '0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C'
    - '0x9E498DD03c5E984C105E83221AA911DEC4844dB5'
    - '0x57d6a3DE4ee808A3162C541C7D089E006f3969aA'
    - '0x3b47b6a52e2C5bd4ca23eF7295Af7c435E63FC92'
  - 3
  - 1
  - 0
  says: four active executors with a threshold of three
  for:
  - evidence-2
  - what
- id: impl
  storage: '0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008af2f1cc706f597e35ce64cf90c8d01b3da3b19a'
  says: the proxy runs the verified implementation read above
  for:
  - notes
- id: acct0
  code: '0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c'
  is: empty
  says: executor 1 is an account with no code
  for:
  - evidence-2
- id: acct1
  code: '0x9e498dd03c5e984c105e83221aa911dec4844db5'
  is: empty
  says: executor 2 is an account with no code
  for:
  - evidence-2
- id: acct2
  code: '0x57d6a3de4ee808a3162c541c7d089e006f3969aa'
  is: empty
  says: executor 3 is an account with no code
  for:
  - evidence-2
- id: acct3
  code: '0x3b47b6a52e2c5bd4ca23ef7295af7c435e63fc92'
  is: empty
  says: executor 4 is an account with no code
  for:
  - evidence-2
- id: locked-now
  call: '0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8'
  fn: lockedBalanceOf(address)(uint256)
  args:
  - '0x7aAd7A95fCf14B826AC96176590C8e7aad19bbd4'
  is: '5000'
  says: 'WFBTC locked in the tunnel at the pinned block: 5000 base units (0.00005 WFBTC)'
  for:
  - what
- id: locked-23500000
  call: '0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8'
  fn: lockedBalanceOf(address)(uint256)
  args:
  - '0x7aAd7A95fCf14B826AC96176590C8e7aad19bbd4'
  is: '5000'
  at: 23500000
  says: 'the same amount at block 23,500,000: nothing locked or unlocked since'
  for:
  - what
- id: "who-sends"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/Tunnel/LockContract.sol"
  lines: [158, 164]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeUnlock checks the executors' signatures, not its sender"
  for:
  - what
  - justification
  - notes
- id: "x-upgrade"
  source: "0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a"
  file: "contracts/Tunnel/TunnelContract.sol"
  line: 29
  has: "function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {"
  says: "the admin upgrades the tunnel"
  for:
  - what
  - justification
  - notes
  - action
- id: "x-upgrade-admin"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "0x"
  says: "upgradeTunnel(20250620), the hub's current version, succeeds when the admin calls it"
  at: 26700000
  for:
  - what
  - justification
  - notes
  - action
- id: "x-upgrade-executor"
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x9e498dd03c5e984c105e83221aa911dec4844db5"
  reverts_with: "Require admin"
  says: "upgradeTunnel from another executor reverts"
  at: 26700000
  for:
  - what
  - justification
  - notes
  - action
- id: admin
  call: "0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the tunnel's admin is executor 1, an account without code"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-374368fb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: the card does not say the tunnel is idle; locked WFBTC is 5000 base units (0.00005
    WFBTC), identical at blocks 23,500,000 and 26,438,999 (1000 at 23,000,000), and the card needs that and a two-block
    check.; what-1: reads as an active bridge; add the amount and that nothing has been released or locked since
    at least block 23.5M. (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FBTC Bridge tunnel (proxy): unlock needs ECDSA signatures from 3 of 4 executors (plain accounts),
    no ERC-1271; only a vote of the current executors replaces them (admin recovery through upgradeTunnel via the
    hub is not checked and not claimed); whose unestablished. The refuter objected to the missing idleness: I added
    its checks (the locked WFBTC, 5000 base units, is the same at block 23.5M). INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: ecrecover==signer only (SigVerifier.sol:19), executor set 4 with threshold 3, all code-less, updateExecutors needs current threshold signatures."
  claims: "f4fcb3183663b76bea6fcee66797cbe94c1b92b556f293f67731bc2ad2a11954"
related: []
---

## What happens

The FBTC Bridge tunnel releases locked WFBTC when 3 of its 4 executors sign with ECDSA; they also sign new sets. If two take real code, neither passes, and users' locked tokens wait for the admin to upgrade the tunnel. Users can't make an executor vouch; an EIP-7702 delegation keeps working.

## Evidence

- [__checkSignature](https://etherscan.io/address/0x8af2f1cc706f597e35ce64cf90c8d01b3da3b19a#code) accepts a signature only if ecrecover returns the named executor.
- [Active executors](https://etherscan.io/address/0x374368fbc18a0dd3c8044bcbe9cc76f718e56da8#readProxyContract): four accounts without code, threshold three.

## Reviewer notes

### Mechanism

executeUnlock, executeMint, executeLock and executeBurn call _checkMultiSignatures (Permissions.sol 234-250), which needs at least threshold executors from the active set and checks each with ecrecover in __checkSignature (SigVerifier.sol 13-20); there is no ERC-1271 call. updateExecutors (182-216) installs a new set only when the current threshold signs it, active 1.5 to 5 days later. Proposers act by calling, not by signature. The admin cannot change executors directly. Whoever sends executeUnlock brings the executors' signatures. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH, like tunnelcontract-0d9fa5e2: others' funds would lock for good, and an upgrade by the live admin prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: ERC-1271 for executors with code: none in SigVerifier.sol 13-20.
- Ruled out: A direct path for executors: they only sign; proposers and the admin act by calls and do not replace executors.
- Ruled out: Fixed gas for ecrecover: it is a plain call with all gas.
- Ruled out: Idle or retired: it holds 5,000 units of WFBTC, unchanged since block 23,500,000, and its executors are plain accounts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the admin is now read (#6034).
