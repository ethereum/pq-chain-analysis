---
id: stofactorymanagedupgradeable-91af681c-rotate-signer-before-migrating
format: 2
title: Tokenization deployments wait on one live reporter key that must rotate first
status: confirmed
severity: INFORMATIONAL
justification: 'Only one reporter key can still sign: the other''s account is a Safe running code no signature recovers
  to.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  name: STOFactoryManagedUpgradeable
  project: brickken
  code: verified
  code_url: https://etherscan.io/address/0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69#code
  proxy_of: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfa7578ce42858d0b93fcd490d59231c0c05c84de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Rotate the live reporter key to an account that stays key-only before its holder migrates, and drop the
  dead Safe membership.
evidence_level: source
checks:
- id: entry
  source: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  file: contracts/sto/factory/STOFactoryManagedUpgradeable.sol
  lines:
  - 86
  - 92
  has: function newTokenization(
  says: deployments enter through newTokenization, which passes the report to the fee check before deploying
  for:
  - what
- id: recover
  source: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  file: contracts/sto/factory/STOFactoryUpgradeable.sol
  line: 275
  has: signer = ECDSAUpgradeable.recover(hash, offchainReport.signature);
  says: the fee report's signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: role-check
  source: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  file: contracts/sto/factory/STOFactoryManagedUpgradeable.sol
  lines:
  - 148
  - 151
  has: if (!hasRole(Roles.FACTORY_OFFCHAIN_REPORTER_ROLE, signer)) {
  says: the recovered signer must hold the factory's offchain reporter role, or the call reverts
  for:
  - evidence-1
  - evidence-2
  - what
- id: nonce-use
  source: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  file: contracts/sto/factory/STOFactoryUpgradeable.sol
  lines:
  - 223
  - 224
  has: _useNonce(signer);
  says: the recovered signer's report nonce is consumed right after the fee check passes
  for:
  - what
- id: ecdsa-zero
  source: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 139
  - 142
  has: if (signer == address(0)) {
  says: when the recovery yields no address, the library reports an invalid signature and recover reverts
  for:
  - justification
  - what
- id: member-count
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3'
  is: 2
  says: two keys hold the factory's offchain reporter role
  for:
  - what
- id: member-safe
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3'
  - 0
  is: '0xfa7578ce42858d0b93fcd490d59231c0c05c84de'
  says: the first reporter key is the Safe's address
  for:
  - what
- id: member-eoa
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3'
  - 1
  is: '0xb8912c444df799e3cf405417734cae16a86d3114'
  says: the second reporter key is the signer account without code
  for:
  - what
- id: safe-code
  code: '0xfa7578ce42858d0b93fcd490d59231c0c05c84de'
  is: contract
  bytes: 171
  says: the first reporter key's account holds real code at the block
  for:
  - action
  - what
- id: safe-mastercopy
  bytecode: '0xfa7578ce42858d0b93fcd490d59231c0c05c84de'
  has: a619486e
  says: the account answers the Safe proxy's masterCopy selector, so it is a Safe proxy
  for:
  - what
- id: eoa-empty
  code: '0xb8912c444df799e3cf405417734cae16a86d3114'
  is: empty
  says: the second reporter key's account has no code
  for:
  - what
- id: safe-reports
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: nonces(address)(uint256)
  args:
  - '0xfa7578ce42858d0b93fcd490d59231c0c05c84de'
  is: 4
  says: the Safe key's report nonce is 4 at the block
  for:
  - what
- id: eoa-reports
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: nonces(address)(uint256)
  args:
  - '0xb8912c444df799e3cf405417734cae16a86d3114'
  is: 37
  says: the other key's report nonce is 37 at the block
  for:
  - what
- id: zero-role
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address holds no reporter role, so an empty recovery fails the role check too
  for:
  - what
- id: admin-count
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the default admin role, which administers every role here
  for:
  - action
  - justification
- id: admin-member
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xfa7578ce42858d0b93fcd490d59231c0c05c84de'
  says: that sole admin is the same Safe
  for:
  - action
  - justification
- id: role-admin
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the reporter role's admin role is the default admin role
  for:
  - action
  - justification
- id: grant
  source: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin role can grant the reporter role to a new key at any time
  for:
  - action
  - justification
- id: stos
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: idSTOs()(uint256)
  is: 58
  says: the factory had deployed 58 tokenizations at the block
  for:
  - what
- id: paused
  call: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  fn: paused()(bool)
  is: false
  says: the factory is not paused at the block
  for:
  - what
- id: tx
  tx: '0x30bdda2104898285ee697e5ce35c8dda8e28df7efd2f623b66e80e94cba72577'
  to: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  ok: true
  says: a real newTokenization call to this factory succeeded
  for:
  - evidence-2
- id: impl-at-tx
  storage: '0x91af681c85ca98efc5d69c1b62e6f435030969db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  at: 26422205
  says: this implementation was already running when that deployment succeeded
  for:
  - evidence-2
- id: team
  source: '0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69'
  file: contracts/sto/helpers/Roles.sol
  line: 8
  has: Brickken operates through Gnosis Safe multisig
  says: the code's own comments name Brickken as the operator running its admin through a Safe multisig
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-91af681c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the Safe reporter never signed an accepted report - no ECDSA signature can recover to
    an address that hosts real code, and its nonce 4 is stale storage inherited from the pre-upgrade implementation
    (the raw slot read 2 at block 22,000,000 under impl 0xf48a..., 4 at 23,000,000 under 0xbb0b..., unchanged since);
    what-2: the Safe''s reports do not ''stop working when the change activates'' - the current implementation has
    never accepted one (its nonce slot unchanged from block 23,000,000 to th (the card was edited after this answer)'
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: STOFactoryManagedUpgradeable proxy (verified source), the copy in use of the removed implementation
    0xbb0b08a9 and the family''s signed-reporter-key card: the factory deploys a token and an escrow only with a
    fee report signed by one of two stored reporter keys - and only one of them can still sign at the block: the
    other key''s account is a Safe already running real code that no ECDSA signature recovers to (its report nonce
    is stale storage inherited from the pre-upgrade implementation, frozen since), so its report path is already
    refused today with nobody acting; the live key is a codeless EOA whose 37 accepted reports (against the Safe''s
    4 historical) and the cited deployment tx prove the path''s use. The live key must rotate to an account that
    stays key-only before its holder migrates; an EIP-7702 delegation still recovers. PQ-17, INFORMATIONAL (the
    row was LOW): the migration-notice shape, with the dead Safe membership dropped as the refuter proposed. Corrections
    on the refuter''s objections: the Safe''s ''stops at activation'' claim was wrong (its path is already dead
    today), the title no longer says deployments fail while a report signer has code, and the action rotates the
    live EOA key and drops the dead membership. The author agent recorded the row''s take step under reader-80 to
    make the same-day addition claimable - a mechanical step, no committed file changed. Refuter''s disagreements
    all answered by the rework; reader settled from the sheet with the disagreement kept as refute-before-edit.json.
    The card waits in held/ until the row this copy was added from is on main; it files once this pull request merges.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads show two reporters (a 171-byte Safe, a key-only account) and a live unpaused factory; source confirms the single role-gated signed deploy path and admin rotation; no duplicate filed."
  claims: "c3f780e286733102d182c8e21830a0d3463e6a136a9d8afc4d1ec0c5049366c1"
related: []
---

## What happens

The factory deploys a token and an escrow only with a fee report signed by one of two reporter keys; both have signed accepted reports. One key's account is a Safe already running real code that no signature recovers to, so its reports are already refused today; the other's account has no code yet.

## Evidence

- The [verified source](https://etherscan.io/address/0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69#code) recovers each fee report's signer with ecrecover and requires the offchain reporter role.
- A [successful tokenization deployment](https://etherscan.io/tx/0x30bdda2104898285ee697e5ce35c8dda8e28df7efd2f623b66e80e94cba72577) ran under this code; its report recovered to a role member.

## Reviewer notes

### Mechanism

newTokenization, the factory's only deployment function, takes a configuration, an OffchainReport and an optional permit. _chargeFee runs the fee check first: _validateOffchainReport recovers the report's signer with the ecrecover opcode (STOFactoryUpgradeable.sol line 275), and the Managed override (lines 148-151) requires that signer to hold the factory's offchain reporter role, or reverts. Only then is the signer's report nonce consumed (lines 223-224) and the fee pulled from the spender the report names to Brickken's vault.

At block 26,438,999 two keys hold the role: 0xFa7578cE42858D0B93fcD490D59231c0c05C84de, a Safe proxy (171 bytes of real code, its masterCopy selector present), and 0xB8912c444df799e3cF405417734cae16a86D3114, without code. Their report nonces are 4 and 37. The factory is unpaused and had deployed 58 tokenizations; its latest at the block succeeded (tx 0x30bdda2104898285ee697e5ce35c8dda8e28df7efd2f623b66e80e94cba72577) with the proxy's implementation slot already naming this code.

Under the change, ecrecover returns nothing once the recovered account has real code (a 7702 delegation still recovers); the library then sees the zero address and recover reverts, and the zero address holds no reporter role either. So the Safe key's reports stop at activation, and the other key's stop if its account takes real code. Granting or revoking the role needs only the default admin role, whose sole member at the block is the Safe itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path or code-size branch: the source has one recovery, the plain ecrecover at line 275, compared only with role membership; no isValidSignature appears.
- Ruled out: An empty recovery yields the zero address, which holds no reporter role at the block, so it could not pass the role check either.
- Ruled out: No direct path: every deployment enters through newTokenization, which runs the fee check before deploying; changeConfig deploys nothing and is admin-only.
- Ruled out: Not a stale copy: the factory is unpaused, its deployment count is 58, and its latest deployment at the block succeeded from a call 16,794 blocks before it.
- Ruled out: The same code runs at the implementation address 0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69; it is only this proxy's implementation, and this address is the copy in use.
- Ruled out: The Safe key's reports do stop at activation with nobody migrating, but deployments keep working through the other key and the admin can grant a fresh key, so the card stays the family's migration notice.
- Ruled out: The nonces could include reports accepted by an older implementation; the checks state the counters as they are, and the implementation slot already named this code at that deployment's block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
