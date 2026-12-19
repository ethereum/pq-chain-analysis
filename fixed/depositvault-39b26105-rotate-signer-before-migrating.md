---
id: depositvault-39b26105-rotate-signer-before-migrating
format: 2
title: Vault administrators must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Administrator signatures stop counting once an account takes real code; the owner can still move
  funds directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39b2610536755af8cdd519daa161b56da6c18039'
  name: DepositVault
  code: verified
  code_url: https://etherscan.io/address/0xba834c583231e79ea08aeb5e577317b105b10603#code
  proxy_of: '0xba834c583231e79ea08aeb5e577317b105b10603'
  copies: 1
  upgradeable: 'yes'
  admin: '0x01946ededee7606b4c35ace964ef8a959001d3e8'
value:
  usd: 19801
  basis: held
activity: {}
impact: liveness
action: Have the owner move the tokens out with ownerWithdrawToken, or replace the credential manager, before an
  administrator takes real code.
evidence_level: source
checks:
- id: w-recover
  source: '0xba834c583231e79ea08aeb5e577317b105b10603'
  file: src/DepositVault.sol
  line: 957
  has: ECDSA.tryRecoverCalldata(digest, signatures[i]);
  says: withdraw recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: w-admin
  source: '0xba834c583231e79ea08aeb5e577317b105b10603'
  file: src/DepositVault.sol
  line: 961
  has: if (!isAdministrator(signer)) revert InvalidSignature();
  says: the recovered address must be a stored administrator
  for:
  - evidence-1
  - what
- id: lib-ecdsa
  source: '0xba834c583231e79ea08aeb5e577317b105b10603'
  file: solady-source/src/utils/ECDSA.sol
  line: 223
  has: staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20)
  says: the library recovers with the ecrecover precompile and has no ERC-1271 fallback
  for:
  - justification
  - what
- id: set-admins
  source: '0xba834c583231e79ea08aeb5e577317b105b10603'
  file: src/DepositVault.sol
  lines:
  - 378
  - 383
  has: if (msg.sender != credentialManager) revert NotCredentialManager();
  says: only the credential manager replaces the administrator set
  for:
  - evidence-2
- id: set-cm
  source: '0xba834c583231e79ea08aeb5e577317b105b10603'
  file: src/DepositVault.sol
  lines:
  - 362
  - 364
  has: if (msg.sender != owner) revert NotOwner();
  says: the owner can replace the credential manager
  for:
  - action
- id: cm
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: credentialManager()(address)
  is: '0xf38b31666bdee90de2c9c18961fcb08c666205a6'
  says: the credential manager at the block
  for:
  - action
- id: owner
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: owner()(address)
  is: '0x01946ededee7606b4c35ace964ef8a959001d3e8'
  says: the owner at the block
  for:
  - action
- id: owner-live
  nonce: '0x01946ededee7606b4c35ace964ef8a959001d3e8'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
- id: quorum
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: withdrawalQuorum()(uint256)
  is: '2'
  says: two signatures are required
  for:
  - what
- id: admin-0
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: administrators(uint256)(address)
  args:
  - '0'
  is: '0x5665cfb8f634aad588c551a740d787aa26f99261'
  says: first administrator
  for:
  - what
- id: admin-1
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: administrators(uint256)(address)
  args:
  - '1'
  is: '0x354da4867599a08c2775d4b9151d58614fbcd879'
  says: second administrator
  for:
  - what
- id: admin-end
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: administrators(uint256)(address)
  args:
  - '2'
  reverts: true
  says: there is no third administrator
  for:
  - what
- id: admin-plain-0
  code: '0x5665cfb8f634aad588c551a740d787aa26f99261'
  is: empty
  says: the first administrator has no code
  for:
  - justification
  - what
- id: admin-plain-1
  code: '0x354da4867599a08c2775d4b9151d58614fbcd879'
  is: empty
  says: the second administrator has no code
  for:
  - justification
  - what
- id: owner-withdraw-guard
  source: '0xba834c583231e79ea08aeb5e577317b105b10603'
  file: src/DepositVault.sol
  lines:
  - 1006
  - 1007
  has: if (msg.sender != owner) revert NotOwner();
  says: ownerWithdrawToken is an owner-only direct transfer of any token
  for:
  - action
  - what
- id: owner-withdraw-selector
  selector: '0xba834c583231e79ea08aeb5e577317b105b10603'
  fn: ownerWithdrawToken(address,address,uint256)
  says: the deployed implementation has the owner's direct withdrawal
  for:
  - action
  - justification
  - what
- id: cm-no-setadmins
  selector: '0xf38b31666bdee90de2c9c18961fcb08c666205a6'
  fn: setAdministrators(address[],uint256)
  absent: true
  says: the credential manager's code has no call to the vault's setAdministrators
  for:
  - notes
- id: idle-now
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: lastSignatureUse()(uint256)
  is: '0'
  says: no signed withdrawal or settlement recorded at the block
  for:
  - what
- id: idle-earlier
  call: '0x39b2610536755af8cdd519daa161b56da6c18039'
  fn: lastSignatureUse()(uint256)
  is: '0'
  at: 26000000
  says: none recorded at block 26,000,000 either
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-39b26105, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: owner can withdraw any token directly (ownerWithdrawToken, owner live), so PQ-19 not
    PQ-17; action: the credential manager''s code has no setAdministrators call; say the owner can replace the credential
    manager or move funds out; idleness: the card must say no signed action was ever recorded (lastSignatureUse
    0 at the block and earlier) (the card was edited after this answer)'
- who: reader-27, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Vault administrators must be replaced before their accounts take real code. The vault pays withdrawals
    and runs settlements only when its administrators sign (ECDSA). The quorum is two; both administrators are plain
    accounts and none has signed since block 26M. If one takes real code, quorum fails; the owner can still withdraw
    directly. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose None. Refuter:
    disagree. Action and idleness corrected from the refuter''s checks. Kept PQ-17 against the refuter''s PQ-19:
    the signers are the administrators, and the owner''s withdrawal is another party''s act (tools/verify_card.md).'
- who: "reader-27"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DepositVault.sol:957 tryRecoverCalldata and :961 isAdministrator, Solady ECDSA without ERC-1271 (lib-ecdsa); two codeless administrators; no other card."
  claims: "4036674cebdcbfdc88eb126ab1fb58c5b990cc97108412fb4016b967b397936c"
related: []
---

## What happens

The vault pays withdrawals and runs settlements only when its administrators sign (ECDSA). The quorum is two; both administrators are plain accounts and none has signed since block 26M. If one takes real code, quorum fails; the owner can still withdraw directly.

## Evidence

- [withdraw](https://etherscan.io/address/0xba834c583231e79ea08aeb5e577317b105b10603#code) recovers each signature with ECDSA and reverts unless the signer is an administrator.
- [setAdministrators](https://etherscan.io/address/0xba834c583231e79ea08aeb5e577317b105b10603#code) lets only the credential manager replace the administrator set.

## Reviewer notes

### Mechanism

This address is an EIP-1967 proxy to DepositVault in use (implementation read from the proxy's slot; the implementation's selectors answer through the proxy). withdraw (DepositVault.sol 908-995), executeAtomicSettlement and executeSquashingSettlements (via checkApproval, 1012-1016) recover each signature with Solady ECDSA.tryRecoverCalldata, which calls the ecrecover precompile with all gas and has no ERC-1271 path, then require the recovered address in the stored administrators array. A failed or empty recovery returns address(0) and reverts InvalidSignature. With quorum 2 and two administrators, both must sign. setAdministrators is callable only by credentialManager; the owner (an account with 300 transactions) can point credentialManager elsewhere with setCredentialManager. The owner also has ownerWithdrawToken (marked TODO delete before production), so tokens are not locked while the owner key works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for administrators with code: tryRecoverCalldata only recovers; checkApproval and withdraw have none (DepositVault.sol 957-961, 1013-1015).
- Ruled out: a direct-call shortcut for administrators doing the same act (PQ-19): administrators cannot withdraw or settle by calling; only setMinFirstDepositAmount is open to them.
- Ruled out: an unused vault: lastSignatureUse is 0 at the block, so no use has been recorded; the vault holds a priced token, so the card is not about an empty address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
