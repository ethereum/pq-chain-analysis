---
id: pqswapvault-68284c62-own-signature-only-exit
format: 2
title: Vault cannot be emptied once its ECDSA key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Funds leave only with this key's signature; the vault has no recovery and no function that names another key.
category: migration-notice
pattern: PQ-16
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x68284c62ce7ebbb2018c4be782fb0c2541bad062'
  name: PQSwapVault
  project: quanthereum
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x68284c62ce7ebbb2018c4be782fb0c2541bad062#code
  proxy_of: '0x9ea299dd6d5ef987b55a1e97bf8b32040654304a'
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Take the funds out before the ECDSA key's account takes real code, or have that account vouch in the withdrawal.
evidence_level: source
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25a6b-6a94-71b1-bb08-4cc5ad8d4476, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone forwards to the verified implementation whose source requires both signatures for every exit and disables recovery at recMode 0, and the vault's own args name its ECDSA key with recovery off, so only that key's signature moves funds and its account can vouch."
  claims: "e1c5ae7145df84650d519bcc948acb78c2beae60b11186acae8a224e9e179f15"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: withdraw, execute and attest check the two signatures and no caller, and both keys come from the vault owner's phrase. The owner is the one who loses, and once its ECDSA key's account has code, that wallet sends the withdrawal and vouches for its own signature first."
related:
- pqswapvault-560cd12b-own-signature-only-exit
- pqswapvault-04959efc-own-signature-only-exit
- pqswapvault-dcb755f6-own-signature-only-exit
checks:
- id: key
  call: '0x68284c62ce7ebbb2018c4be782fb0c2541bad062'
  data: '0x61127fb1'
  is: '0x9b46a9c724015f745d78ed9980e473d74c2fb2fa3e0cfe8f3e1fea0c91e870c9000000000000000000000000917628dd2c9ba10bbe6d58195ec47365dff342dd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b1a2bc2ec500000000000000000000000000000000000000000000000000000000000005f5e100'
  says: the vault names 0x917628dd2c9ba10bbe6d58195ec47365dff342dd as its ECDSA key and has recovery off
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: two-signatures
  source: '0x9ea299dd6d5ef987b55a1e97bf8b32040654304a'
  file: project/src/PQSwapVault.sol
  line: 11
  has: Funds leave the vault only with two signatures from the user's phrase
  says: the source says funds leave only with two signatures
  for:
  - what
  - evidence-1
  - whose
  - notes
- id: team
  source: '0x9ea299dd6d5ef987b55a1e97bf8b32040654304a'
  file: project/src/PQSwapVault.sol
  line: 9
  has: Logic of a Quanthereum vault
  says: the source names the project
  for:
  - project
- id: withdraw-check
  source: '0x9ea299dd6d5ef987b55a1e97bf8b32040654304a'
  file: project/src/PQSwapVault.sol
  line: 367
  has: _checkSignatures(a.pqPk, a.coSigner, digest, pqSig, ecSig);
  says: a withdrawal checks both signatures and no caller
  for:
  - what
  - evidence-1
  - notes
- id: recover
  source: '0x9ea299dd6d5ef987b55a1e97bf8b32040654304a'
  file: project/src/QuanthereumAuth.sol
  line: 119
  has: address signer = ecrecover(digest, v, r, s);
  says: the second one is checked with ecrecover
  for:
  - what
  - evidence-1
  - notes
- id: no-1271
  source: '0x9ea299dd6d5ef987b55a1e97bf8b32040654304a'
  file: project/src/PQSwapVault.sol
  line: 16
  has: No owner, admin, pause or upgrade. No ERC-1271
  says: the source says there is no admin, upgrade or ERC-1271 path
  for:
  - justification
  - action
  - upgradeable
  - admin
  - notes
- id: no-recovery
  source: '0x9ea299dd6d5ef987b55a1e97bf8b32040654304a'
  file: project/src/PQSwapVault.sol
  line: 489
  has: if (a.recMode != 1) revert RecoveryDisabled();
  says: a vault without recovery has no other exit
  for:
  - justification
  - what
  - notes
- id: clone
  bytecode: '0x68284c62ce7ebbb2018c4be782fb0c2541bad062'
  has: 363d3d373d3d3d363d739ea299dd6d5ef987b55a1e97bf8b32040654304a5af43d82803e903d91602b57fd5bf3
  says: the code forwards every call to the implementation that was read
  for:
  - proxy_of
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This vault holds one user's tokens. They leave only with two signatures from the user's phrase, one post-quantum and one ECDSA. If the ECDSA key's account takes real code, that signature is refused unless its own code vouches, and nothing leaves. The vault has no recovery key.

## Evidence

- The [vault's source](https://etherscan.io/address/0x9ea299dd6d5ef987b55a1e97bf8b32040654304a#code) sends funds out only with a post-quantum and an ECDSA signature, and checks the second with ecrecover.
- The [vault](https://etherscan.io/address/0x68284c62ce7ebbb2018c4be782fb0c2541bad062#code) fixes its ECDSA key at creation and was made without a recovery key.

## Reviewer notes

### Mechanism

An EIP-1167 clone of 0x9ea299dd6d5ef987b55a1e97bf8b32040654304a with 133 bytes of arguments, made by the factory 0x899acd3243d78e165c79c69889b48e440a53c996. withdraw, execute, attest and revokeRecovery each call _checkSignatures: ecrecover against coSigner, then a SPHINCS+ verifier. Anyone may submit, so the key's own wallet can send the withdrawal and vouch in it. With recMode 1 a second pair of keys could start a recovery and sweep after a delay; this vault has recMode 0.

### Checks

- eth_getCode at block 26,680,000: 178 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Etherscan for 0x68284c62ce7ebbb2018c4be782fb0c2541bad062: verified, name PQSwapVault
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The ECDSA key 0x917628dd2c9ba10bbe6d58195ec47365dff342dd comes from the same phrase as the post-quantum key and has no transaction and no code at the block.
- Set aside in #4768 as a contract that asks a signer with code by ERC-1271. It does not: the contract it calls is the verifier of the post-quantum signature.
- The factory's create needs the same two signatures. Nothing is held there, so it has no entry of its own.
- Ruled out: an owner, an upgrade, an ERC-1271 path, a direct withdrawal.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: rechecked for #4709 and #4768 with a static search for calls to ecrecover, after the first scan had missed functions. Filed: one of the factory's four vaults.
- 2026-12-24: #4838: moved to fixed/: the vault's owner signs, can send and is the one who loses, so its wallet vouches first.
