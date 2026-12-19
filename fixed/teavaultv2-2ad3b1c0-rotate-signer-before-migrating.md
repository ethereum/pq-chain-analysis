---
id: teavaultv2-2ad3b1c0-rotate-signer-before-migrating
format: 2
title: TeaVault manager key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Vault signatures fail if a trusted key moves to real code; the owner can replace the manager.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f'
  name: TeaVaultV2
  code: verified
  code_url: https://etherscan.io/address/0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f#code
  copies: 3
  family: c31faf26534357b354af10c5814af82d
  upgradeable: 'no'
  admin: '0x0392feaa5ace1e5ef5446857b2ccdfc03a626ac0'
value:
  usd: 3413
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the manager with assignManager before its account takes real code, if manager signatures are to
  be switched on.
evidence_level: source
checks:
- id: src-check
  source: '0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f'
  file: contracts/TeaVaultV2.sol
  lines:
  - 274
  - 280
  has: signer == Ownable.owner()
  says: isValidSignature recovers with ECDSA and accepts only the owner, or the manager when allowManagerSignature
    is set
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f'
  fn: owner()(address)
  is: '0x0392feaa5ace1e5ef5446857b2ccdfc03a626ac0'
  says: the vault's owner
  for:
  - what
- id: owner-code
  code: '0x0392feaa5ace1e5ef5446857b2ccdfc03a626ac0'
  is: contract
  says: the owner is a contract
  for:
  - what
- id: owner-safe
  call: '0x0392feaa5ace1e5ef5446857b2ccdfc03a626ac0'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe multisig with a threshold of 2
  for:
  - what
- id: mgr-flag
  call: '0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f'
  fn: config()(address,address,address,bool)
  is:
  - '0x66e5958ab7511e01f1723471405de366bf21ec9f'
  - '0x478afa95f40bf5504cff32796c20bfd0b4e38330'
  - '0x85e2e60ea356b01a6000f01ec0a20b171eae103f'
  - false
  says: manager signatures are off at the block; the manager is 0x85e2e60e
  for:
  - what
- id: mgr-code
  code: '0x85e2e60ea356b01a6000f01ec0a20b171eae103f'
  is: empty
  says: the manager is an account without code
  for:
  - what
- id: mgr-nonce
  nonce: '0x85e2e60ea356b01a6000f01ec0a20b171eae103f'
  is: 90
  says: the manager has sent 90 transactions
  for:
  - notes
- id: setflag
  source: '0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f'
  file: contracts/TeaVaultV2.sol
  lines:
  - 98
  - 99
  has: function setAllowManagerSignature(bool _allow) external onlyOwner
  says: only the owner switches manager signatures on or off
  for:
  - action
  - what
- id: setmgr
  source: '0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f'
  file: contracts/TeaVaultV2.sol
  lines:
  - 81
  - 82
  has: function assignManager(address _manager) external onlyOwner
  says: only the owner replaces the manager
  for:
  - action
  - justification
- id: recover
  source: '0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f'
  file: contracts/TeaVaultV2.sol
  line: 274
  has: ECDSA.tryRecover(_hash, _signature)
  says: isValidSignature recovers the signer with ECDSA only, never asking a contract
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ad3b1c0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TeaVaultV2 (verified): isValidSignature accepts an ECDSA signature by the owner (a 2-of-5 Safe,
    which no ECDSA signature can match and which is never asked by ERC-1271) or by the manager while manager signatures
    are on; they are off at the block, and only the owner can switch them on or replace the manager (a live key
    account). Re-rated from LOW to INFORMATIONAL PQ-17; a dormant path, not a closed one, so not removed. The refuter
    agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (TeaVaultV2.sol 273-284) accepts only an ECDSA signer equal to owner() or, while allowManagerSignature is on, the stored manager, which assignManager (owner only) replaces. The checks pass at the block: the owner is a live 2-of-5 Safe, the flag is off and the manager has no code, so the card is a sound INFORMATIONAL PQ-17 migration notice with liveness impact (withdrawals go through the investor's msg.sender, not a signature)."
  claims: "bf04566807723620ad1013da2d1c05263fb5f1c075b30ff6c24a2e749772d28b"
related: []
---

## What happens

The vault signs through ERC-1271 by accepting ECDSA from its owner, or its manager if allowed. The owner is a Safe, which ECDSA never matches; manager signatures are off and the owner can switch them on. A manager account with real code then cannot sign for the vault.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x2ad3b1c08a30af13be89c63dc28de4e6cf076c2f#code) recovers with ECDSA and compares with the owner, or the manager while manager signatures are allowed.

## Reviewer notes

### Mechanism

isValidSignature (TeaVaultV2.sol 273-285) runs ECDSA.tryRecover and returns the ERC-1271 magic value if the signer equals owner() or, when config.allowManagerSignature is true, config.manager. At the block owner() is a 2-of-5 Safe (a contract, so no ECDSA signature ever matches it) and allowManagerSignature is false; the manager 0x85e2e60e is an account without code with nonce 90. The owner can set the flag (setAllowManagerSignature, onlyOwner) and replace the manager (assignManager, onlyOwner) or itself (transferOwnership).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 call to the owner or manager: isValidSignature only recovers with ECDSA (line 274), so the owner Safe's signature path is already dead regardless of EIP-8151.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses the ecrecover builtin with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
