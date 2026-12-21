---
id: vault-5f7ee0a7-fixed-signer
format: 2
title: Vault owner loses signed pinger and heir changes after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; no function replaces the owner key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8#code
  copies: 5
  family: a87ac2266d883f0eb03dd2c1969ac2f6
  upgradeable: 'no'
  admin: '0xe18d4ae09e564aa68a4f8308d19723ec48f18449'
value:
  usd: 53
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set the pinger and heir module you want before the owner account moves to real code.
evidence_level: source
checks:
- id: pinger-sig
  source: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  file: src/Vault.sol
  lines:
  - 470
  - 473
  has: require(signer == owner, "Invalid signature");
  says: setAuthorizedPinger recovers the signer with ECDSA and requires the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: heir-sig
  source: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  file: src/Vault.sol
  lines:
  - 502
  - 513
  has: address signer = ECDSA.recover(ethSignedMessageHash, signature);
  says: setHeirModule recovers the signer with ECDSA, requires the owner and sets the module
  for:
  - action
  - evidence-1
  - what
- id: owner-fixed
  source: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  file: src/Vault.sol
  line: 92
  has: owner = _owner;
  says: the owner is set in the constructor
  for:
  - justification
- id: owner
  call: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  fn: owner()(address)
  is: '0xe18d4ae09e564aa68a4f8308d19723ec48f18449'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0xe18d4ae09e564aa68a4f8308d19723ec48f18449'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-live
  nonce: '0xe18d4ae09e564aa68a4f8308d19723ec48f18449'
  is: 16
  says: the owner has sent 16 transactions
  for:
  - notes
- id: ping
  source: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  file: src/Vault.sol
  line: 114
  has: function ping() external onlyOwner {
  says: ping is a direct owner call
  for:
  - what
- id: withdraw
  source: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  file: src/Vault.sol
  lines:
  - 147
  - 149
  has: external onlyOwner whenNotPaused nonReentrant
  says: withdraw is a direct owner call
  for:
  - what
- id: not-paused
  call: '0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f7ee0a7-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: setAuthorizedPinger (Vault.sol 454-476) and setHeirModule (492-515) hash the request with the vault
    address, chain id and nonce, recover the signer with OpenZeppelin ECDSA.recover and require signer == owner.
    owner is set in the constructor (line 92) and no function writes it. ping (114-118), withdraw (147-193), pause
    and unpause are onlyOwner direct calls. At the block the owner is an account without code with nonce 16, the
    pinger is set, the nonce is 1, the vault is not paused and not claimed. INFORMATIONAL PQ-17 under fixed-signer
    (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both setters recover with plain ECDSA and require the constructor-set owner; ping/withdraw are direct owner calls, so INFORMATIONAL PQ-17 migration-notice fits; all checks re-ran ok."
  claims: "493d7a6d2e5f7ce7621f69beb985e4dfecca1960266858de0347a6d4bc1b98b1"
related: []
---

## What happens

This inheritance vault changes its authorized pinger and its heir module only on an ECDSA signature of its owner. If the owner's account takes real code, both changes stop working; an EIP-7702 delegation keeps working. The owner keeps ping and withdraw, which are direct calls.

## Evidence

- [setAuthorizedPinger and setHeirModule](https://etherscan.io/address/0x5f7ee0a7c917d3176773a78bd4cd8288afa8fcc8#code) recover the signer with ECDSA and require it to equal the owner.

## Reviewer notes

### Mechanism

setAuthorizedPinger (Vault.sol 454-476) and setHeirModule (492-515) hash the request with the vault address, chain id and nonce, recover the signer with OpenZeppelin ECDSA.recover and require signer == owner. owner is set in the constructor (line 92) and no function writes it. ping (114-118), withdraw (147-193), pause and unpause are onlyOwner direct calls. At the block the owner is an account without code with nonce 16, the pinger is set, the nonce is 1, the vault is not paused and not claimed.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: both functions call ECDSA.recover and compare with owner, with no code check (lines 470-471, 502-503).
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA uses a plain ecrecover call.
- Ruled out: a function that replaces the owner: owner is written only in the constructor (line 92).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
