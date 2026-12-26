---
id: k1meevalidator-1cdae7dc-rotate-signer-before-migrating
format: 2
title: Smart account owners must rotate their key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  name: K1MeeValidator
  project: biconomy
  label: 'Biconomy: MEE K1 Validator v1.2.0'
  code: verified
  code_url: https://etherscan.io/address/0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 265
impact: liveness
action: Set a new owner key with transferOwnership from the smart account before moving the old owner's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/lib/util/EcdsaHelperLib.sol
  lines:
  - 34
  - 36
  has: tryRecover(signature) == expectedSigner
  says: a signature counts only when ECDSA recovery gives the expected owner, else the check returns false
  for:
  - evidence-1
  - justification
  - what
- id: gas-fwd
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 192
  - 195
  has: staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20)
  says: the recovery forwards all gas to the precompile and reads an empty answer as no address
  for:
  - what
- id: owner-stored
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 54
  - 55
  has: mapping(address => address) public smartAccountOwners;
  says: one owner address is stored for each smart account
  for:
  - what
- id: uop-owner
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 169
  has: address owner = getOwner(userOp.sender);
  says: a user operation is checked against the owner recorded for its account
  for:
  - what
- id: owner-default
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 276
  - 279
  has: 'return owner == address(0) ? smartAccount : owner;'
  says: the expected owner is the stored owner, or the account itself when none is stored
  for:
  - notes
- id: erc1271
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  line: 370
  has: isValidSig = EcdsaHelperLib.isValidSignature(getOwner(msg.sender), hash, signature);
  says: the module's own signed-message answer uses the same ECDSA comparison with the owner
  for:
  - evidence-1
- id: rotate
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 108
  - 111
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the calling smart account replaces its own owner key with transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: install
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/validators/stx-validator/K1MeeValidator.sol
  lines:
  - 87
  - 92
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the owner is written when the account installs the module
  for:
  - what
- id: rotate-sel
  selector: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  fn: transferOwnership(address)
  says: the deployed code carries the function that replaces an owner key
  for:
  - evidence-2
- id: owner-now
  call: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  fn: smartAccountOwners(address)(address)
  args:
  - '0x86f8c5821f6c61b2296bba9cd2526415a385bc13'
  is: '0x6bde484220396d170b814f0348fa04e38771c650'
  says: the owner recorded for that smart account at the block is that key
  for:
  - action
  - evidence-3
  - whose
- id: installed
  call: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  fn: isInitialized(address)(bool)
  args:
  - '0x86f8c5821f6c61b2296bba9cd2526415a385bc13'
  is: true
  says: the module is installed for that smart account at the block
  for:
  - evidence-3
- id: owner-eoa
  code: '0x6bde484220396d170b814f0348fa04e38771c650'
  is: empty
  says: the owner key's account holds no code today
  for:
  - evidence-3
- id: acct-code
  code: '0x86f8c5821f6c61b2296bba9cd2526415a385bc13'
  is: contract
  says: the account that relies on the validator is a contract of its own
  for:
  - whose
- id: acct-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86f8c5821f6c61b2296bba9cd2526415a385bc13'
  is: 0
  says: the account held no ETH at the block
  for:
  - notes
- id: use
  tx: '0xd28c2eeec57c334227d47fe8e2371628b54eeba4ac4d1dbb81ea6fa0fc02a032'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the transaction that carried the account's operation went to the entry point and succeeded
  for:
  - evidence-3
- id: op-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x00000000000000000000000086f8c5821f6c61b2296bba9cd2526415a385bc13'
  from: 26343435
  to: 26343435
  min: 1
  says: the entry point emitted a user operation event for that account in that block
  for:
  - evidence-3
- id: project
  source: '0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4'
  file: contracts/lib/util/EcdsaHelperLib.sol
  line: 9
  has: '@author Biconomy'
  says: the verified source names Biconomy as the author of this code
  for:
  - project
- id: acct-impl
  storage: '0x86f8c5821f6c61b2296bba9cd2526415a385bc13'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x54f220e4f0deab58be26153df5a674668b9d7fb2'
  says: the smart account runs that implementation, whose execute the next check reads
  for:
  - notes
- id: exec-entry
  source: '0x54f220e4f0deab58be26153df5a674668b9d7fb2'
  file: contracts/nexus/Nexus.sol
  line: 148
  has: onlyEntryPoint
  says: the account's execute is callable only by the entry point, so an owner has no direct call
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "trusted-entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x00000000000000000000000086f8c5821f6c61b2296bba9cd2526415a385bc13"]
  from: 26343435
  to: 26343435
  min: 1
  says: "EntryPoint v0.7 ran an operation of an account that uses this validator"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1cdae7dc-rs, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: K1MeeValidator is Biconomy''s ERC-7579 validator for Nexus accounts: each ECDSA mode recovers
    the signature and compares it with the owner stored for that smart account (EcdsaHelperLib 34-36, K1MeeValidator
    370), which the account replaces with transferOwnership; no mode asks an owner with code through ERC-1271. PQ-17,
    INFORMATIONAL from LOW: only the owner of an account must rotate its key before that account takes real code,
    and the account''s execute is open only to the entry point, so the owner has no direct call that would do the
    same act. It is in use (not a proxy; the EIP-1967 slots are zero; Nexus routes validation here as the account''s
    default validator, read at the block). The safe-account mode asks a recorded Safe through checkSignatures and
    the calldata-owner function decides no account operation, both ruled out. project: biconomy rests on ''@author
    Biconomy'' in the verified source, and the explorer label''s v1.2.0 differs from version()''s 1.1.0. Refuter
    agreed with no objection. The replay of tx 0xd28c fails under EIP-8151 with nobody migrated, which is the gas-limit
    break the lane''s EntryPoint v0.7 row now covers, not this notice.'
- who: "reader-63"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: uop-owner and owner-stored give one stored owner per account, ecdsa shows no ERC-1271 fallback, and rotate with exec-entry leave transferOwnership as the only way to replace the key."
  claims: "7e00813b64eeda34e2bec801becec3235a3d0219996779e5da6ad58d97800a5a"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-ran clean: userOp modes end in tryRecover == stored owner (K1MeeValidator.sol:169), no 1271 path, transferOwnership (108-111) rotates, and the sampled account ran an op with a code-less owner"
  claims: "7e00813b64eeda34e2bec801becec3235a3d0219996779e5da6ad58d97800a5a"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "585a61351d1eec2cccc7b14b42b9e09e37ba2d37de661baaefd980ef13bdc635"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs for its own account and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "f2fafea5de39dfd7753ba66048c877a032a887cb3888f99faffbd0b9a2d61a2d"
related: []
---

## What happens

This validator accepts an operation only when its signature recovers to the account's owner key. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches. The account can also replace the key with transferOwnership.

## Evidence

- Signatures are recovered with ECDSA and compared with the account's owner, and signed messages too ([EcdsaHelperLib.sol](https://etherscan.io/address/0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4#code)).
- The smart account itself replaces its owner key with transferOwnership ([K1MeeValidator.sol](https://etherscan.io/address/0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4#code)).
- Account 0x86f8...bc13 has owner 0x6Bde...c650 here, a key without code; one of its operations ran ([tx](https://etherscan.io/tx/0xd28c2eeec57c334227d47fe8e2371628b54eeba4ac4d1dbb81ea6fa0fc02a032)).

## Reviewer notes

### Mechanism

validateUserOp (K1MeeValidator.sol 161-190) reads owner = getOwner(userOp.sender) (line 169); getOwner returns smartAccountOwners[sender], or the sender itself when that entry is zero (276-279). Four of its five modes end in EcdsaHelperLib.isValidSignature (34-36): Solady's tryRecover of the hash, then of its eth_sign form, must equal that owner, else false. No path asks an owner that has code for an ERC-1271 signature; the module's own signed-message answer (line 370) uses the same comparison. The owner is written by onInstall (87-92) and replaced by transferOwnership (108-111), which sets smartAccountOwners[msg.sender] for the calling account. Solady's tryRecover forwards all gas to 0x01 and reads an empty return as no address (ECDSA.sol 192-195). Under EIP-8151 a recovery for an owner whose account has real code returns nothing unless its wallet vouched first. The owner can send handleOps itself on EntryPoint v0.7, which takes a caller with code, so its own wallet runs first and vouches for its signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 answer for an owner that has code: no mode calls the owner; each compares an ECDSA recovery with it (EcdsaHelperLib 34-36, K1MeeValidator 370).
- Ruled out: The safe-account mode asks the recorded Safe through checkSignatures and recovers no owner; there the owner is a Safe contract, not a key, so that mode is not this notice.
- Ruled out: validateSignatureWithData (258-269) checks an owner passed in calldata, not the stored one, and decides no account operation.
- Ruled out: The account's execute is open only to the entry point (its implementation 0x54f220e4..., Nexus.sol line 148), so the owner has no direct call that would do the same act.
- Ruled out: The dossier's replay of tx 0xd28c... fails under EIP-8151 with nobody migrated (140,818 gas used of the transaction's 996,442), so a separate break-at-activation row exists on this path: its operation allows 82,500 gas for account validation, read from its input, and the higher recovery price is what it has no margin for. The runs with code at the signer fail as the plain run does, and no run with more gas is recorded, so this card neither rates nor fixes that break.
- Ruled out: The account checked held no ETH at the block, so the loss is rated as operations stopping, not funds locked; other accounts were not read.
- Ruled out: The dossier finds no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
