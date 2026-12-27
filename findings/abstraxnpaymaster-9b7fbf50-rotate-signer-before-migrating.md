---
id: abstraxnpaymaster-9b7fbf50-rotate-signer-before-migrating
format: 2
title: Abstraxn paymaster refuses a sponsor signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; the admin or a manager can add another
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  name: AbstraxnPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x9b7fbf505863af3a4a0103430a89ae46df28dde0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner and remove the old one before moving a signer's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  file: contracts/AbstraxnPaymaster.sol
  line: 167
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: in verifying mode the sponsor is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: valid
  source: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  file: contracts/AbstraxnPaymaster.sol
  line: 169
  has: bool isSignatureValid = signers[recoveredSigner];
  says: the recovered address must be in the signers set
  for:
  - evidence-1
  - justification
  - what
- id: rec20
  source: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  file: contracts/AbstraxnPaymaster.sol
  line: 196
  has: address recoveredSigner = ECDSA.recover(hash, cfg.signature);
  says: in ERC-20 mode the sponsor is recovered with ECDSA
  for:
  - what
- id: valid20
  source: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  file: contracts/AbstraxnPaymaster.sol
  line: 198
  has: bool isSignatureValid = signers[recoveredSigner];
  says: in ERC-20 mode too the recovered address must be in the signers set
  for:
  - what
- id: add
  source: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  file: contracts/base/MultiSigner.sol
  line: 48
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: the admin or a manager adds signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: remove
  source: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  file: contracts/base/MultiSigner.sol
  line: 43
  has: function removeSigner(address _signer) public onlyAdminOrManager {
  says: the admin or a manager removes signers
  for:
  - action
  - justification
  - what
- id: guard
  source: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  file: contracts/base/ManagerAccessControl.sol
  lines:
  - 20
  - 22
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender))
    {
  says: only holders of the admin or manager role pass the guard
  for:
  - action
  - evidence-1
  - what
- id: add-other
  call: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a plain address cannot add a signer
  for:
  - evidence-1
  - what
- id: ep
  call: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the paymaster serves EntryPoint v0.7
  for:
  - what
- id: deposit
  call: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  fn: getDeposit()(uint256)
  is: '0'
  says: the paymaster has no deposit in the EntryPoint at the block
  for:
  - what
- id: validate-sel
  bytecode: '0x9b7fbf505863af3a4a0103430a89ae46df28dde0'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x9b7fbf505863af3a4a0103430a89ae46df28dde0"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x3fff03852a6ebb812141f480678608392534f929"
  is: "0x"
  says: the admin replaces the signer by a direct call (addSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x9b7fbf505863af3a4a0103430a89ae46df28dde0"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
- id: admin-role
  call: "0x9b7fbf505863af3a4a0103430a89ae46df28dde0"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x3fff03852a6ebb812141f480678608392534f929"]
  is: true
  says: this account holds the default admin role at the block
  for: [action, notes]
- id: admin-live
  nonce: "0x3fff03852a6ebb812141f480678608392534f929"
  min: 1
  says: the admin account has sent transactions
  for: [action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9b7fbf50, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: AbstraxnPaymaster checks both modes'' signatures with plain ECDSA against
    its signer set (no ERC-1271); the admin or a manager can add or remove signers.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both modes check signers[ECDSA.recover(...)] (AbstraxnPaymaster.sol:167-169, 196-198), no ERC-1271; add/removeSigner are onlyAdminOrManager (MultiSigner.sol:43,48)"
  claims: "aec3e03b592619a4ac903537c65bf8d60f38938fdbb321375f5caa458fed5403"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer-set member in the bundler's transaction, where the signer's code cannot run first, so no vouch can be set; unfixed no-vouch holds."
  claims: "8a69ca1491ea2cee397b092952ccfeeb636948448e7881758ed1fed45c94f148"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "ae7ba53479a6c608e79347513412b323b79f7ddffcb88d56b0ee2d6cc5eec0da"
related: []
---

## What happens

This paymaster sponsors a user operation only when ECDSA recovers a key in its signers set; the admin or a manager adds and removes signers. If that signer's account takes real code, its sponsorships are refused; no vouch can be set in the bundler's validation. It has no EntryPoint deposit now.

## Evidence

- [The paymaster](https://etherscan.io/address/0x9b7fbf505863af3a4a0103430a89ae46df28dde0#code) accepts a sponsorship when the ECDSA-recovered address is in signers; addSigner is admin- or manager-only.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (only the EntryPoint 0x0000000071727De22E5E9d8BAf0edAc6f37da032 may call it) goes to _validateVerifyingMode or _validateERC20Mode. Both recover the sponsor with OpenZeppelin ECDSA.recover (AbstraxnPaymaster.sol lines 167 and 196) and set sigFailed unless signers[recovered] is true (lines 169 and 198). MultiSigner.addSigner and removeSigner (lines 43 and 48) are onlyAdminOrManager (ManagerAccessControl.sol lines 20-25); a plain address reverts. Under EIP-8151 a signer whose account has real code no longer recovers, so its sponsorships fail; the admin or a manager can add another signer first. At the block the paymaster's EntryPoint deposit and stake are zero, so it has nothing there to spend until someone calls deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: both modes check signers[ECDSA.recover(...)] only (lines 167-169, 196-198).
- Ruled out: a direct path without a signature: validatePaymasterUserOp is EntryPoint-only and both modes need a recovered signer.
- Ruled out: a proxy or upgrade path: no DELEGATECALL and empty proxy slots (scaffold read); the code is not upgradeable.
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin ECDSA, which uses plain ecrecover with all gas.
- Covered: the admin 0x3fff…f929 replaces the signer by addSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

- Role holders: RoleGranted fired only at deployment, for 0x3fff…f929, which got the admin and the manager role (`admin-role`).

### Questions

- Which keys are in signers at the block: the contract has emitted no signer event, so any signer was set at deployment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live admin replaces the signer by a direct call.
