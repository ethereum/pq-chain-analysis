---
id: vault-a009a9fd-rotate-signer-before-migrating
format: 2
title: Vault settlement key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The verifier key's signatures fail only once it moves to real code; the admin multisig can grant
  the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xded92703c7883ebdc983d1aab1ddefec5eea13d5#code
  proxy_of: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  copies: 4
  family: 0f93914f4d57f6e6b229a16e165c23ce
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 394
impact: liveness
action: Grant the settlement verifier role to a new key and revoke the old one before the current key's account
  moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  line: 484
  has: address signer = signatureHash.recover(signature);
  says: settle recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  line: 485
  has: 'require(hasRole(SETTLEMENT_VERIFIER_ROLE, signer), "Vault: Invalid signature");'
  says: the recovered signer must hold the settlement verifier role
  for:
  - evidence-1
  - justification
  - what
- id: settle-pay
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  lines:
  - 495
  - 503
  has: token.safeTransfer(settleData.solvers[i], settleData.amounts[i]);
  says: a settlement pays solvers from the vault's funds
  for:
  - what
  - whose
- id: deposit-pull
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: src/Vault.sol
  line: 243
  has: token.safeTransferFrom(from, address(this), request.sources[chainIndex].value);
  says: deposits pull users' tokens into the vault
  for:
  - what
  - whose
- id: grant
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xded92703c7883ebdc983d1aab1ddefec5eea13d5'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 157
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role
  for:
  - action
- id: role-admin
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xb2aae56e04a0ecce2db783ad104ba6982fa4790cb3ca68c3b2b07ae138c35270'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the settlement verifier role is administered by the default admin role
  for:
  - notes
- id: safe-admin
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  is: true
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-upgrader
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  is: true
  says: the Safe holds the upgrader role
  for:
  - notes
- id: safe-threshold
  call: '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  fn: getOwners()(address[])
  is:
  - '0x9CE2C4F87ec9B78D4A846eD8Dd7B425f18Ba9166'
  - '0x409a933A2B6108c3387D8735653E33E357F37727'
  - '0xbA274d3821F5a2176987a59dAB97Eb9b11A72076'
  - '0x55c5487284c9A5260E72733A752387d5C31C7246'
  - '0x7dAF08B0E42e5501e1170d305221Ca059808D87E'
  - '0x70a4F624A4E62C539abf0002634377b646612b1C'
  says: the admin Safe has six owners
  for:
  - evidence-2
- id: safe-nonce
  call: '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  fn: nonce()(uint256)
  is: 17
  says: the admin Safe has executed 17 transactions
  for:
  - notes
- id: verifier-role
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb2aae56e04a0ecce2db783ad104ba6982fa4790cb3ca68c3b2b07ae138c35270'
  - '0x5d7bb9e670991989a136f485740d0a261b54a5aa'
  is: true
  says: the current verifier key holds the settlement verifier role
  for:
  - what
- id: verifier-code
  code: '0x5d7bb9e670991989a136f485740d0a261b54a5aa'
  is: empty
  says: the verifier key's account has no code
  for:
  - notes
- id: old-verifier
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb2aae56e04a0ecce2db783ad104ba6982fa4790cb3ca68c3b2b07ae138c35270'
  - '0xe30671f48041068ba32d5780a87291145fa941ea'
  is: false
  says: the initial verifier no longer holds the role
  for:
  - notes
- id: deployer-admin
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3273656fe82e6eb179b0b24da4a8f7684c0b8165'
  is: false
  says: the deployer no longer holds the admin role
  for:
  - notes
- id: deployer-upgrader
  call: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x3273656fe82e6eb179b0b24da4a8f7684c0b8165'
  is: false
  says: the deployer no longer holds the upgrader role
  for:
  - notes
- id: rotated
  logs: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25854272
  to: 25854272
  topics:
  - '0xb2aae56e04a0ecce2db783ad104ba6982fa4790cb3ca68c3b2b07ae138c35270'
  count: 1
  has: 5d7bb9e670991989a136f485740d0a261b54a5aa
  says: the settlement verifier role was granted to the current key, by the Safe, at block 25,854,272
  for:
  - action
  - evidence-2
- id: rotate-tx
  tx: '0x4d027745fde68282e27c10243a16708c09a8bc241552796d175ddf91bea9113e'
  to: '0xee2167a697ded59e5bf9e65d8d807a193bdae13d'
  ok: true
  says: the Safe transaction that replaced the verifier key succeeded
  for:
  - evidence-2
- id: settle-tx
  tx: '0x383f13f96deb37106883aade9d6c21eb34fa13723658a0003df39e4ef9f4cfa1'
  to: '0xa009a9fdc0ef474e7a3938a89f80329139291568'
  ok: true
  says: a settlement succeeded at block 26,360,472
  for:
  - notes
- id: copy-slot
  storage: '0x86b60e813f9b739516ddbdc443526be5ef8336aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000568cebd3e7ff50be202366e6789845b906cfdd07'
  says: the other proxy runs implementation 0x568ceb...
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a009a9fd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Settlements stop only if the verifier key moves to real code'' is false: settle
    tx 0x383f... left 894 gas of headroom (limit 79,184, used 78,290) while the cold recovery costs 3,100 more under
    the change, so settlements at the sender''s current gas limit fail on activation; drop ''only'' (e.g. ''A settlement
    key that moves to real code stops settlements; the admin multisig can grant the role to a new key'').; breaks-by-itself:
    the activation-day gas failure of settle is not filed: the  (the card was edited after this answer)'
- who: reader-59, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: settle pays only on an ECDSA signature from a settlement-verifier role holder
    (lines 484-485); the live 3-of-6 admin Safe can grant the role to a new key and has rotated it before. LOW to
    INFORMATIONAL. Refuter''s objection resolved: the justification now speaks only of the key''s signatures; the
    settle gas margin (tx 0x383f13, 894 gas spare) is the same contract and pattern as the existing card vault-a009a9fd-sender-gas-limits,
    now in related, and is raised on the task as a lead for that card.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle recovers with ECDSA and checks the verifier role (recover, role-check); the 3-of-6 Safe holds the admin role and rotated the key before"
  claims: "5bdad4d943ca18f236fe515b00405393e2e3020b274b6f53320466cfc82a4277"
related: [vault-a009a9fd-sender-gas-limits]
---

## What happens

This vault pays solvers from deposited funds only when a settlement carries an ECDSA signature from a holder of the settlement verifier role. If that key's account takes real code, settlements stop until the admin multisig grants the role to another key; an EIP-7702 delegation keeps working.

## Evidence

- [settle](https://etherscan.io/address/0xded92703c7883ebdc983d1aab1ddefec5eea13d5#code) recovers the signer with ECDSA and requires it to hold the settlement verifier role.
- The [admin multisig](https://etherscan.io/address/0xee2167a697ded59e5bf9e65d8d807a193bdae13d), a 3-of-6 Safe, holds the admin role and [replaced the verifier key](https://etherscan.io/tx/0x4d027745fde68282e27c10243a16708c09a8bc241552796d175ddf91bea9113e) before.

## Reviewer notes

### Mechanism

settle (Vault.sol, lines 471-505) hashes the settlement data, prefixes it as an Ethereum signed message, recovers the signer with ECDSA (line 484) and requires hasRole(SETTLEMENT_VERIFIER_ROLE, signer) (line 485); it then checks the nonce, chain, universe and vault address and pays each solver in ETH or tokens from the vault. There is no pause and no other path that releases funds to solvers. The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), so grantRole and revokeRole (AccessControlUpgradeable, lines 142 and 157) can replace the verifier key. At block 26,438,999 the verifier key 0x5d7b...54a5aa holds the role, has no code and has never sent a transaction (an MPC or off-chain signing key); it was granted by the Safe 0xee21...e13d in tx 0x4d0277... at block 25,854,272, which revoked the earlier verifier 0xe306...41ea. The Safe (version 1.4.1, threshold 3 of 6, nonce 17) holds DEFAULT_ADMIN_ROLE and UPGRADER_ROLE. The path is open: the settle transaction 0x383f13... recovered the current key at block 26,360,472.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a verifier with code: settle has none (lines 483-485).
- Ruled out: the deployer 0x3273...8165 as admin: it renounced DEFAULT_ADMIN_ROLE at block 25,272,212 and holds neither admin nor upgrader role at the block (checks deployer-admin, deployer-upgrader).
- Ruled out: the initial verifier 0xe306...41ea: it no longer holds the role (check old-verifier).
- Ruled out: the path being closed: settle has no pause or phase guard, and a settle call succeeded in tx 0x383f13... (check settle-tx).
- Ruled out: other copies: 0x86b60e813f9b739516ddbdc443526be5ef8336aa is an EIP-1967 proxy of implementation 0x568cebd3e7ff50be202366e6789845b906cfdd07 (slot read at the block), with its own state; 0x568ceb... and 0xded927... are implementations, not used alone here.
- Ruled out: a separate lead not folded in: the deposit replay 0xb18ea9d6... reverts under EIP-8151 alone (gas limit 177,027) and the settle transaction 0x383f13... used 78,290 of a 79,184 gas limit; both are sender-gas-limit leads for a rated finding of their own, not this notice. The deposit path checks the user's own signature (another row).
- Ruled out: a project slug: the @author line names people, not a team; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
