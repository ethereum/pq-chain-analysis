---
id: ambireaccount-880851a2-wallet-owner-keys
format: 2
title: "Ambire account moves its funds on one ECDSA key a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "One privileged ECDSA key moves everything; MEDIUM as it can hand the privilege to a contract signer, which can drop it."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x880851a20750faebd1fe460f8c10878fef5c514a"
  name: "AmbireAccount"
  project: ambire
  label:
  code: verified
  code_url: https://etherscan.io/address/0x880851a20750faebd1fe460f8c10878fef5c514a#code
  proxy_of: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 603
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give a post-quantum or contract signer the privilege and remove the ECDSA key, or move the funds out."
evidence_level: source
checks:
- id: recover
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: "src/AmbireAccount.sol"
  line: 160
  has: "signerKey = SignatureValidator.recoverAddr("
  says: execute recovers the signing key from the signature
  for: [what]
- id: priv
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: "src/AmbireAccount.sol"
  line: 165
  has: "require(privileges[signerKey] != bytes32(0), 'INSUFFICIENT_PRIVILEGE');"
  says: any key with a privilege set runs the calls alone
  for: [what, evidence-1]
- id: ecdsa
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: "src/libs/SignatureValidator.sol"
  line: 103
  has: "signerKey = ecrecover(hash, v, r, s);"
  says: the standard signature modes recover the key with ecrecover
  for: [what, evidence-1]
- id: wallet-mode
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: "src/libs/SignatureValidator.sol"
  line: 148
  has: "require(ERC1271_MAGICVALUE_BYTES32 == wallet.isValidSignature(hash, sig), 'SV_WALLET_INVALID');"
  says: a contract signer is accepted through ERC-1271
  for: [justification, action]
- id: set-priv
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: "src/AmbireAccount.sol"
  line: 102
  has: "require(msg.sender == address(this), 'ONLY_ACCOUNT_CAN_CALL');"
  says: only the account itself, through a signed call, changes privileges
  for: [justification, action]
- id: key-priv
  call: "0x880851a20750faebd1fe460f8c10878fef5c514a"
  fn: privileges(address)(bytes32)
  args: ["0x3bf1e51278af73f258717550f41e0fb1008bd7b8"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000002"
  says: the key holds a privilege on this account
  for: [what, evidence-2]
- id: key-code
  code: "0x3bf1e51278af73f258717550f41e0fb1008bd7b8"
  is: empty
  says: the privileged signer is a key with no code
  for: [what, evidence-2]
- id: revoked
  call: "0x880851a20750faebd1fe460f8c10878fef5c514a"
  fn: privileges(address)(bytes32)
  args: ["0xf3b65d0e2f30c1b668e894d3e65f957362aa37fd"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: a contract that once held a privilege no longer does
  for: [notes]
- id: team
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: "src/AmbireAccount.sol"
  line: 16
  has: "contract AmbireAccount is IAmbireAccount {"
  says: the verified source names the Ambire account contract
  for: [project]
- id: whose
  source: "0x0f2aa7bcda3d9d210df69a394b6965cb2566c828"
  file: "src/AmbireAccount.sol"
  line: 168
  has: "executeBatch(calls);"
  says: the account runs the calls its privileged signer signed, so its funds are that signer's (the owner's)
  for: [whose]
- id: signed
  tx: "0x2caae6c6ad19914a14ec02f1342ad7464bb04f20c468ccd06cee81dae77d093a"
  to: "0x880851a20750faebd1fe460f8c10878fef5c514a"
  ok: true
  says: a signed execute on this account succeeded at block 23,945,882
  for: [what]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Privileged key 0x3bf1e512 holds privilege 2, standard-mode ecrecover accepts it, its execute signature is on chain, and a contract signer can take the privilege: MEDIUM."
  claims: "52aadf22831c23b461cfa84c7d48043929ff227096ad7880a2ac5c9e399b1d38"
related: []
---

## What happens

This Ambire account runs any batch of calls signed by one key it has given a privilege. Its privileged signer is an ECDSA key. A quantum attacker who recovers that key from its public signatures signs as it and moves everything the account holds.

## Evidence

- The [account logic](https://etherscan.io/address/0x0f2aa7bcda3d9d210df69a394b6965cb2566c828#code) recovers the signer with ecrecover and runs the calls if that key has any privilege.
- Key [0x3bf1e512](https://etherscan.io/address/0x3bf1e51278af73f258717550f41e0fb1008bd7b8) holds a privilege on [this account](https://etherscan.io/address/0x880851a20750faebd1fe460f8c10878fef5c514a) and has no code.

## Reviewer notes

### Mechanism

execute (AmbireAccount.sol from line 144) recovers the signer through SignatureValidator.recoverAddr (line 160), which uses ecrecover in the standard modes (SignatureValidator.sol line 103), and requires a non-zero privilege for it (line 165); the batch then runs any call. validateUserOp does the same for user operations (lines 350-351). A SmartWallet mode accepts a contract signer through ERC-1271 (line 148), and setAddrPrivilege is callable only by the account itself (line 102), so the key can give a post-quantum or contract signer the privilege, which can then drop the key: the fix is the owner migrating, MEDIUM. Rated as one wallet.

### Checks

- eth_getCode at block 26,649,000: 45 bytes
- EIP-1167 clone of 0x0f2aa7bcda3d9d210df69a394b6965cb2566c828 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,649,000: no answer
- Sourcify/Blockscout/Routescan for 0x880851a20750faebd1fe460f8c10878fef5c514a: verified, name AmbireAccount
- Sourcify/Blockscout/Routescan for 0x0f2aa7bcda3d9d210df69a394b6965cb2566c828: verified, name AmbireAccount
- value at block 26,649,000: 0.29 ETH + 3 priced tokens = $603
- A contract signer, 0xf3b65d0e, once held a privilege; it is now zero.
- The key was recovered offline from the signatures of the account's own execute transactions; the node shows its privilege. Other keys may also hold one: privileges is a mapping and cannot be listed.
- The execute in tx 0x2caae6c6 (block 23,945,882) carries a signature that recovers to the privileged key 0x3bf1e512, so its public key is on chain.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
