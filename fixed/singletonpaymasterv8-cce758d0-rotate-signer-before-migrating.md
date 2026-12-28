---
id: singletonpaymasterv8-cce758d0-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer's account takes real code, and an admin or manager can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcce758d01775d6c9fc822a4e33b70f019dbdc963'
  name:
  code: bytecode
  code_url: https://etherscan.io/address/0xcce758d01775d6c9fc822a4e33b70f019dbdc963#code
  copies: 5
  family: 777461c44065ed66a9067bd46b330a4d
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Add a new signer with addSigner and remove the old one with removeSigner before a signer key's account moves
  to real code.
evidence_level: bytecode
checks:
- id: verify-mode
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/SingletonPaymasterV7.sol
  lines:
  - 169
  - 170
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: verifying mode recovers the sponsor signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: lookup-verify
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/SingletonPaymasterV7.sol
  lines:
  - 172
  - 173
  has: bool isSignatureValid = signers[recoveredSigner]; uint256 validationData = _packValidationData(!isSignatureValid,
    validUntil, validAfter);
  says: verifying mode accepts the signature only if the recovered address is a listed signer
  for:
  - evidence-1
  - justification
  - what
- id: erc20-mode
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/SingletonPaymasterV7.sol
  line: 199
  has: address recoveredSigner = ECDSA.recover(hash, cfg.signature);
  says: ERC-20 mode recovers the sponsor signature with ECDSA
  for:
  - what
- id: lookup-erc20
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/SingletonPaymasterV7.sol
  lines:
  - 201
  - 202
  has: bool isSignatureValid = signers[recoveredSigner]; uint256 validationData = _packValidationData(!isSignatureValid,
    cfg.validUntil, cfg.validAfter);
  says: ERC-20 mode accepts the signature only if the recovered address is a listed signer
  for:
  - what
- id: pack
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/SingletonPaymasterV7.sol
  line: 64
  has: _requireFromEntryPoint();
  says: validation is called by the EntryPoint, which reads the signature-failed flag
  for:
  - evidence-1
  - what
- id: ecrecover
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xcce758d01775d6c9fc822a4e33b70f019dbdc963'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: ctor-signers
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/base/MultiSigner.sol
  lines:
  - 33
  - 37
  has: signers[_initialSigners[i]] = true;
  says: the constructor lists the initial signers without an event
  for:
  - evidence-2
- id: remove
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/base/MultiSigner.sol
  lines:
  - 43
  - 46
  has: function removeSigner(address _signer) public onlyAdminOrManager { signers[_signer] = false;
  says: removeSigner delists a signer, for the admin or a manager
  for:
  - action
  - justification
- id: add
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/base/MultiSigner.sol
  lines:
  - 48
  - 51
  has: function addSigner(address _signer) public onlyAdminOrManager { signers[_signer] = true;
  says: addSigner lists a signer, for the admin or a manager
  for:
  - action
  - justification
- id: gate
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/base/ManagerAccessControl.sol
  lines:
  - 20
  - 25
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender))
    {
  says: onlyAdminOrManager admits DEFAULT_ADMIN_ROLE or MANAGER_ROLE holders
  for:
  - action
  - justification
- id: ctor-roles
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/base/BasePaymaster.sol
  lines:
  - 19
  - 20
  has: _grantRole(DEFAULT_ADMIN_ROLE, _owner); _grantRole(MANAGER_ROLE, _manager);
  says: the constructor grants the admin and manager roles
  for:
  - evidence-2
- id: withdraw-admin
  source: "0xb08a048e4072c93a6558b656daf5694551d2207e"
  file: src/base/BasePaymaster.sol
  line: 35
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyRole(DEFAULT_ADMIN_ROLE)
    {
  says: only the admin withdraws the paymaster's EntryPoint deposit
  for:
  - whose
- id: signer-set
  call: '0xcce758d01775d6c9fc822a4e33b70f019dbdc963'
  fn: signers(address)(bool)
  args:
  - '0x287c00c14474fb23326c9cd0cc47a5fb48481267'
  is: true
  says: the key set at creation is a signer at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x287c00c14474fb23326c9cd0cc47a5fb48481267'
  is: empty
  says: the listed signer's account has no code at the block
  for:
  - notes
- id: manager-role
  call: '0xcce758d01775d6c9fc822a4e33b70f019dbdc963'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xf655f84f0fa1cdd486d9479b79fe163d5e872226'
  is: true
  says: 0xf655…2226 holds MANAGER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-role
  call: '0xcce758d01775d6c9fc822a4e33b70f019dbdc963'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf655f84f0fa1cdd486d9479b79fe163d5e872226'
  is: true
  says: 0xf655…2226 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: admin-eoa
  code: '0xf655f84f0fa1cdd486d9479b79fe163d5e872226'
  is: empty
  says: the role holder is an account without code
  for:
  - notes
- id: create-tx
  tx: '0x8dc716bd43ece12f3af38d5ab395f4273a46729d15879fc4443e09df513f9a4e'
  to: '0x914d7fec6aac8cd542e72bca78b30650d45643d7'
  ok: true
  says: the creation transaction succeeded through the deployer
  for:
  - evidence-2
- id: granted
  logs: '0xcce758d01775d6c9fc822a4e33b70f019dbdc963'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26399820
  to: 26399820
  count: 2
  has: f655f84f0fa1cdd486d9479b79fe163d5e872226
  says: at creation both roles were granted to 0xf655…2226
  for:
  - evidence-2
- id: deposit
  call: '0xcce758d01775d6c9fc822a4e33b70f019dbdc963'
  fn: getDeposit()(uint256)
  is: '1000000000000000'
  says: its EntryPoint deposit is 0.001 ETH
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000cce758d01775d6c9fc822a4e33b70f019dbdc963"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb3e55974ee1848f21ad8c6a85dfb3850d09cb77710a10a9abecb1fed997ea7f1"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000b08a048e4072c93a6558b656daf5694551d2207e"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xb3e55974ee1848f21ad8c6a85dfb3850d09cb77710a10a9abecb1fed997ea7f1"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, evidence-2, justification, what, whose]
- id: setter-ok
  call: "0xcce758d01775d6c9fc822a4e33b70f019dbdc963"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0xf655f84f0fa1cdd486d9479b79fe163d5e872226"
  is: "0x"
  says: the admin adds a signer by a direct call (addSigner), with no signature check in the paymaster
  for: [justification, action]
- id: setter-refused
  call: "0xcce758d01775d6c9fc822a4e33b70f019dbdc963"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cce758d0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pimlico SingletonPaymasterV8 (verified since the first reading; the card was rewritten from source):
    it sponsors an operation only when the ECDSA-recovered signer is in its signers mapping, with no ERC-1271 path;
    addSigner and removeSigner are open to the admin and manager roles, both held by 0xf655f84f (no code, presumed
    live). The constructor set signer 0x287c00c1 without an event (the reader first misread the logs as no signer;
    the second author found it). Re-rated from LOW to INFORMATIONAL PQ-17. Whose: operator (the 0.001 ETH EntryPoint
    deposit). Refuters agreed with both versions.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both modes recover ECDSA and require signers[recovered] (SingletonPaymasterV7.sol 169-173, 199-202); add/removeSigner under onlyAdminOrManager; roles and signer read true at block"
  claims: "7a0d22073b033608c3a61f8c0142892f1f7a99590c85be8b02a46aeda1efbdda"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "6487d405c2f1173ce8034ca0d7b69e70ed3e897b5a428a4616ca4bc120931918"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the deployed code names itself MixinPaymaster inheriting SingletonPaymasterV8, so the name is corrected; the recovery runs before any code of the signer, so unfixed no-vouch holds"
  claims: "b02bd39e5855a1a27886a6c197fedd0dbe10e0410c25206bbfe542f3b0f84a2f"
- who: "skylenet:T-01a29b68-1c7a-7552-a560-73446af9be3d, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer before any code of that signer can vouch; an admin or manager can replace it first, so the no-vouch migration notice holds."
  claims: "6487d405c2f1173ce8034ca0d7b69e70ed3e897b5a428a4616ca4bc120931918"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts match the tools now: no verified source at this address, only a Similar Match; every other fact and check re-read at the block holds"
  claims: "9fbb8c0c1ef6e44df7506d02cde6ac352005c8802eb189d924b61ebe4b025fd8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The admin or owner replaces the key by a direct call and others are refused, so the card is covered (#5704); the code facts match the tools"
  claims: "008f83a1f5c31829803bd2b8f77aeb171fe1e1f8afc13165d9e7edf727759e0f"
related: []
---

## What happens

This paymaster sponsors an operation only when it is signed with ECDSA by a key in its signer list. If a signer's account takes real code, sponsoring stops until the admin adds a new signer by a direct call. An EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xb08a048e4072c93a6558b656daf5694551d2207e#code), read at a verified copy, recovers each sponsor signature with ECDSA and fails it unless the signer is listed.
- [Creation](https://etherscan.io/tx/0x8dc716bd43ece12f3af38d5ab395f4273a46729d15879fc4443e09df513f9a4e) listed signer 0x287c…1267 and gave 0xf655…2226 the admin and manager roles.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (SingletonPaymasterV7.sol 55-66) accepts calls from the EntryPoint only. In verifying mode (lines 159-177) and ERC-20 mode (186-220) it hashes the operation with the signed-message prefix, recovers the signature with OpenZeppelin ECDSA.recover (ECDSA.sol 142, the ecrecover builtin, all gas forwarded), and sets isSignatureValid = signers[recoveredSigner]; validationData carries !isSignatureValid as the signature-failed flag, so the EntryPoint rejects the operation. There is no ERC-1271 path. The MultiSigner constructor (lines 33-37) lists the initial signers; addSigner and removeSigner (43-51) set and clear the flag under onlyAdminOrManager (ManagerAccessControl.sol 20-25), which accepts DEFAULT_ADMIN_ROLE or MANAGER_ROLE. At block 26,438,999 signer 0x287c00c1…1267 (an account without code) is listed, and 0xf655f84f…2226, an account without code, holds both roles, granted at creation. In verifying mode the gas is paid from the paymaster's EntryPoint deposit (0.001 ETH at the block), which only DEFAULT_ADMIN_ROLE can withdraw (BasePaymaster.sol 35).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Etherscan shows source for this address only as a Similar Match of 0xb08a048e4072c93a6558b656daf5694551d2207e. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin (ECDSA.sol line 142), which forwards all remaining gas.
- Ruled out: an ERC-1271 path for signers with code: the source has none and the selector 0x1626ba7e is absent from the code.
- Ruled out: 'no signer is set' (no SignerAdded log since creation): the constructor writes the initial signers without an event (MultiSigner.sol 33-37), and signers(0x287c00c1…1267) is true at the block.
- Ruled out: the family's replays: they run on the copy 0x9ea4e12b…ec6a with signer 0x3cdb4c64…fd5d, which is not shown as a signer here, so none is cited.
- Ruled out: a project: the source names Pimlico as the code's author, which does not show who runs this deployment, so no project is set.
- Ruled out: enumerating every signer: the mapping has no list getter; the card names the signer listed at creation and the action covers any signer.
- Covered: the admin 0xf655…2226 replaces a signer by addSigner and removeSigner, direct calls (`setter-ok`, `setter-refused`, `remove`).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live admin replaces the signer by a direct call.
