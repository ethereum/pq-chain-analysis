---
id: singletonpaymasterv7-777777777777-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the admin or manager can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  name: SingletonPaymasterV7
  project: pimlico
  code: verified
  code_url: https://etherscan.io/address/0x777777777777a14bf66d815e424e1f71f2082ebe#code
  copies: 2
  family: ca508fbac2ce3a74ff77d3c788e35c7f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with addSigner and remove the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/SingletonPaymasterV7.sol
  line: 170
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: verifying mode recovers the paymaster signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/SingletonPaymasterV7.sol
  lines:
  - 172
  - 173
  has: bool isSignatureValid = signers[recoveredSigner];
  says: the recovered address must be in the stored signer list, else validation fails
  for:
  - evidence-1
  - justification
  - what
- id: recover20
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/SingletonPaymasterV7.sol
  line: 199
  has: address recoveredSigner = ECDSA.recover(hash, cfg.signature);
  says: ERC-20 mode recovers the paymaster signer with ECDSA
  for:
  - evidence-1
  - what
- id: lookup20
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/SingletonPaymasterV7.sol
  line: 201
  has: bool isSignatureValid = signers[recoveredSigner];
  says: ERC-20 mode also accepts only a signer in the stored list
  for:
  - evidence-1
  - what
- id: add
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/base/MultiSigner.sol
  lines:
  - 48
  - 49
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: addSigner marks a new signer valid, for the admin or a manager
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/base/MultiSigner.sol
  lines:
  - 43
  - 44
  has: function removeSigner(address _signer) public onlyAdminOrManager {
  says: removeSigner drops a signer, for the admin or a manager
  for:
  - action
  - evidence-2
  - justification
- id: acl
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/base/ManagerAccessControl.sol
  lines:
  - 20
  - 21
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender))
    {
  says: onlyAdminOrManager admits holders of the admin or the manager role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4337aa1cb877d55fecf1f70110aed8c1d2ade2c9'
  is: true
  says: 0x4337aa1c...e2c9 holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: admincode
  code: '0x4337aa1cb877d55fecf1f70110aed8c1d2ade2c9'
  is: empty
  says: the admin is an account with no code
  for:
  - notes
- id: adminnonce
  nonce: '0x4337aa1cb877d55fecf1f70110aed8c1d2ade2c9'
  is: 83
  says: the admin account has sent 83 transactions, so its key is live
  for:
  - notes
- id: manager
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x4337cc48f31ccb2299986415cafc5a92a6d17e70'
  is: true
  says: 0x4337cc48...7e70 holds the manager role at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: signers(address)(bool)
  args:
  - '0x433704c40f80cbff02e86fd36bc8bac5e31eb0c1'
  is: true
  says: 0x433704c4...b0c1 is a valid signer at the block
  for:
  - what
- id: signercode
  code: '0x433704c40f80cbff02e86fd36bc8bac5e31eb0c1'
  is: empty
  says: the signer is an account with no code yet
  for:
  - what
- id: signernonce
  nonce: '0x433704c40f80cbff02e86fd36bc8bac5e31eb0c1'
  is: 1275
  says: the signer account has sent 1,275 transactions, so its key is live
  for:
  - notes
- id: deploylog
  logs: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  topic: '0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24'
  from: 22045104
  to: 22045104
  has: 433704c40f80cbff02e86fd36bc8bac5e31eb0c1
  says: the deployment block's SignerAdded event added that signer
  for:
  - notes
- id: deposit
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: getDeposit()(uint256)
  is: 0
  says: the paymaster's deposit at the EntryPoint is zero at the block
  for:
  - what
- id: team
  source: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  file: src/SingletonPaymasterV7.sol
  line: 20
  has: /// @author Pimlico (https://github.com/pimlicolabs/singleton-paymaster/blob/main/src/SingletonPaymasterV7.sol)
  says: the verified source names Pimlico as its author
  for:
  - project
- id: deployadmin
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x863932b53bcfd69583e3666243e77a934f5dee01'
  is: false
  says: the deploying contract does not hold the admin role
  for:
  - notes
- id: deploymgr
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x863932b53bcfd69583e3666243e77a934f5dee01'
  is: false
  says: the deploying contract does not hold the manager role
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x4337aa1cb877d55fecf1f70110aed8c1d2ade2c9'
  is: []
  says: the admin can add a signer with a direct call
  for:
  - notes
- id: signer-remove-owner
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x4337aa1cb877d55fecf1f70110aed8c1d2ade2c9'
  is: []
  says: the admin can remove a signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x777777777777a14bf66d815e424e1f71f2082ebe'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f0000000000000000000000001111111111111111111111111111111111111111241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  says: anyone else is refused
  for:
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
- who: r-77777777, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pimlico SingletonPaymasterV7: accepts a sponsorship only with an ECDSA signature from a stored
    signer (0x433704c4…, no code); no ERC-1271 path, no fixed gas. Nothing breaks unless that signer moves to code:
    migration notice, LOW to INFORMATIONAL, PQ-17. Action: the admin (0x4337aa1c…, live) replaces the signer with
    addSigner and removeSigner first. EntryPoint deposit 0 at the block; whose left null. Signers taken from the
    deployment block''s logs only. Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "449888211b84f203bc8619880dc6505ded0b3c3574d90ba25ad2f8ea392e65ba"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a signer from its list; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "647092bc9f1bb0082fefc52a3c18bbab4325fa72c81a93bba10953f516511801"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: addSigner/removeSigner behind admin-or-manager role, admin (no code, nonce 83) succeeds by direct call, stranger refused (new checks ok); unfixed removed correctly"
  claims: "de2e601593d33926c22fb876c0f92dbd6e42ab51554c02559a2ffd3bce5ce0d5"
related: []
---

## What happens

This paymaster sponsors user operations only when a stored signer signs them with ECDSA. If that signer's account takes real code, sponsoring stops until the owner sets another signer: the recovery runs before any code of the signer. An EIP-7702 delegation keeps working.

## Evidence

- [The verified source](https://etherscan.io/address/0x777777777777a14bf66d815e424e1f71f2082ebe#code) recovers the signer with ECDSA and accepts it only if it is in the stored signer list.
- An [admin](https://etherscan.io/address/0x4337aa1cb877d55fecf1f70110aed8c1d2ade2c9) or a manager can add and remove signers with addSigner and removeSigner.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (EntryPoint only) parses paymasterAndData. In verifying mode (_validateVerifyingMode, lines 167-176) and ERC-20 mode (_validateERC20Mode, lines 196-219) it hashes the user operation, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover builtin with all gas, ECDSA.sol line 142) and looks it up in the signers mapping (MultiSigner.sol line 27). A signer not in the list makes validation fail. addSigner and removeSigner (MultiSigner.sol lines 43-51) are onlyAdminOrManager (ManagerAccessControl.sol lines 20-25). At block 26,438,999: 0x4337aa1c...e2c9 holds DEFAULT_ADMIN_ROLE (an account with no code, nonce 83), 0x4337cc48...7e70 holds MANAGER_ROLE (no code, nonce 0, presumed live), and 0x433704c4...b0c1 is a signer (no code, nonce 1,275). The deployment transaction (block 22,045,104) added that signer and granted the roles; the deploying contract 0x863932b5...ee01 holds neither role at the block. getDeposit() is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature call; the recovered address is only looked up in the signers mapping.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin, which forwards all available gas (ECDSA.sol line 142); the paymaster's verification gas limit is set per user operation by whoever builds it, not in this code.
- Ruled out: the deploying contract 0x863932b5...ee01 as admin, manager or signer: hasRole and signers return false for it at the block.
- Ruled out: other signers added after deployment: not enumerated (it needs a log scan); the card names only the signer read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census session's ruling on #5704 (AGENTS.md ruling 1 of 2026-12-23): a live admin replaces signers by a direct call behind a role check; unfixed no-vouch removed.
