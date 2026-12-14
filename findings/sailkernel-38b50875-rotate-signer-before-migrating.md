---
id: sailkernel-38b50875-rotate-signer-before-migrating
format: 2
title: Safe agent signers lose authority if they move to real code without ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer takes real code without ERC-1271; a manager can be replaced, a permission
  signer cannot.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  name: SailKernel
  code: verified
  code_url: https://etherscan.io/address/0x38b508756c976e876eff05a29e731a4d348ba6ed#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: 'Before a signer''s account takes real code: replace a manager with setManager; give a permission signer''s
  new code ERC-1271.'
evidence_level: source
checks:
- id: callers-dispatch
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  line: 1487
  has: if (!_recoverOrERC1271(cfg.manager, digest, managerSig)) revert InvalidManagerSignature();
  says: dispatch checks the manager's signature through _recoverOrERC1271
  for:
  - what
- id: callers-batch
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  line: 1604
  has: if (!_recoverOrERC1271(cfg.manager, digest, managerSig)) revert InvalidManagerSignature();
  says: dispatchBatch checks the manager's signature through _recoverOrERC1271
  for:
  - notes
- id: callers-signer
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  line: 2024
  has: if (!_recoverOrERC1271(configs[account].permissionSigner, digest, sig)) revert InvalidSignerSignature();
  says: permission-signer operations check its signature through _recoverOrERC1271
  for:
  - what
- id: exec
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  line: 1514
  has: if (!ISafe(account).execTransactionFromModule(target, value, data, 0)) revert SafeExecutionFailed();
  says: a dispatch runs the call from the user's Safe, so the money at stake is the Safe's
  for:
  - what
  - whose
- id: ecdsa-first
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  lines:
  - 2037
  - 2038
  has: if (err == ECDSA.RecoverError.NoError && recovered == expected) return true;
  says: ECDSA is tried first and accepted when the recovered address is the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-branch
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  line: 2039
  has: if (expected.code.length > 0) {
  says: only when ECDSA does not match and the signer has code is ERC-1271 asked
  for:
  - evidence-1
  - what
- id: erc1271-call
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  lines:
  - 2040
  - 2041
  has: return magic == ERC1271_MAGIC;
  says: a signer with code counts only if isValidSignature returns the ERC-1271 magic
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271-bytecode
  bytecode: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  has: 630b135d3f60e11b
  says: the runtime code builds the isValidSignature selector 0x1626ba7e
  for:
  - evidence-1
- id: allgas
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain Solidity ecrecover that forwards all gas
  for:
  - notes
- id: setmanager
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  lines:
  - 974
  - 985
  has: configs[account].manager = newManager;
  says: setManager, called by the Safe itself (account = msg.sender), replaces its manager
  for:
  - action
  - evidence-2
  - justification
- id: governance
  call: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  fn: governance()(address)
  is: '0x4315B37cA4A315A7042af1Fcb37F8436f4D24356'
  says: the kernel's governance contract
  for:
  - what
- id: paused
  call: '0x4315b37ca4a315a7042af1fcb37f8436f4d24356'
  fn: isPaused()(bool)
  is: 'false'
  says: the protocol is not paused at the block, so dispatch runs
  for:
  - what
- id: config
  call: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  fn: configs(address)(address,address,address,address,bool)
  args:
  - '0xf516aedba31c6e5e581ab45d6dc6f2aa29f536ea'
  is:
  - '0x28cF4d3193D39d1eAE1268c08eD224D0C3caB700'
  - '0x72cc50a0Cf19F737D10FCB82D694d626D6795047'
  - '0x1087312447C8a2BfA15EB9cE23590E3502DBA04b'
  - '0x0000000000000000000000000000000000000000'
  - 'true'
  says: a registered Safe with an active session, its permission signer and manager
  for:
  - notes
- id: signer1-code
  code: '0x28cf4d3193d39d1eae1268c08ed224d0c3cab700'
  is: empty
  says: that Safe's permission signer has no code
  for:
  - notes
- id: signer2-code
  code: '0x72cc50a0cf19f737d10fcb82d694d626d6795047'
  is: empty
  says: that Safe's manager has no code
  for:
  - notes
- id: register-once
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  lines:
  - 933
  - 933
  has: if (registered[account]) revert AccountAlreadyRegistered(account);
  says: an account registers once
  for:
  - action
  - justification
- id: register-signer
  source: '0x38b508756c976e876eff05a29e731a4d348ba6ed'
  file: contracts/core/SailKernel.sol
  lines:
  - 937
  - 938
  has: 'permissionSigner: permissionSigner,'
  says: the permission signer is written at registration
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-38b50875, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification and action: only the manager can be replaced (setManager); the permission signer
    is set once at registration and no function replaces it, so its holder must keep a code-free key or give its
    new code ERC-1271, else the Safe can never register new permissions here (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; SailKernel checks manager and permission-signer signatures ECDSA
    first, ERC-1271 only on mismatch (lines 2036-2047). Live. First author''s not-affected redone. Reader corrected
    justification and action per the refuter''s one objection: setManager replaces only the manager; a permission
    signer is set once at registration (lines 933, 937-938), so its fix is ERC-1271 in its new code.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _recoverOrERC1271 tries ECDSA first (SailKernel.sol 2036-2047); setManager replaces manager; permission signer set once (933, 937-938); live, not paused"
  claims: "1f19a9876b3b225dd0136b81288b8caa44f6ad0d8fc441823a05bb8bc7651689"
related: []
---

## What happens

This module runs calls from a user's Safe when the account's manager signs them, and changes its permissions when its permission signer signs. It tries ECDSA first; a signer whose account takes real code counts only if that code answers ERC-1271. It is live: not paused.

## Evidence

- [_recoverOrERC1271](https://etherscan.io/address/0x38b508756c976e876eff05a29e731a4d348ba6ed#code) accepts an ECDSA match, else asks a signer with code through ERC-1271.
- [setManager](https://etherscan.io/address/0x38b508756c976e876eff05a29e731a4d348ba6ed#code) lets the Safe itself replace its manager.

## Reviewer notes

### Mechanism

dispatch (SailKernel.sol line 1487) and dispatchBatch (line 1604) check the manager's EIP-712 signature with _recoverOrERC1271(cfg.manager, ...), then run the call through the Safe's execTransactionFromModule (line 1514). _verifySignerSig (line 2024), used by the permission-registry operations, setFeePolicy, revokeSession and activateSession, checks the permission signer the same way. _recoverOrERC1271 (lines 2036-2047) runs OpenZeppelin ECDSA.tryRecover first and returns true on a match; otherwise, if the expected signer has code, it calls isValidSignature(digest, sig) and requires 0x1626ba7e. Under EIP-8151 ecrecover returns nothing for a signer with real code, tryRecover reports InvalidSignature (ECDSA.sol lines 190-192), and only ERC-1271 decides: a signer whose new code does not answer it with the same digest and signature loses its authority. An EIP-7702 delegation still recovers. setManager (lines 974-990) is called by the Safe itself and replaces the manager, clearing the permissions. The permission signer is set at registration (_registerAccount, lines 930-944, which refuses a registered account); this kernel has no setter for it, so for it the only route is new code that answers ERC-1271. At the block governance 0x4315b37ca4a315a7042af1fcb37f8436f4d24356 reports not paused, and the Safe 0xf516aedba31c6e5e581ab45d6dc6f2aa29f536ea is registered with an active session, permission signer 0x28cf...b700 and manager 0x72cc...5047, both without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected (an earlier draft): the ERC-1271 fallback runs only after ECDSA fails, so a signer whose new code does not answer ERC-1271 loses its authority; the reader sent it back as a migration notice.
- Ruled out: a fixed gas amount: the recovery is Solidity ecrecover (ECDSA.sol line 190) with all remaining gas, and the ERC-1271 call is a try call without a gas limit.
- Ruled out: registerAccount asks the Safe's own checkSignatures (line 924), the Safe's code, not a recovery by this kernel.
- Ruled out: funds held here: the kernel holds nothing at the block; the money it moves is in the registered Safes.
- Ruled out: copies and proxies: the dossier lists no copies, proxies or dependents; this address is called directly (21 transactions in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
