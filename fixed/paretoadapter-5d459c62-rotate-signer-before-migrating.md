---
id: paretoadapter-5d459c62-rotate-signer-before-migrating
format: 2
title: 'ParetoAdapter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Redeeming is shut at the block. If the vault''s owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  name: ParetoAdapter
  code: verified
  code_url: https://etherscan.io/address/0x5d459c6281c50339486ccd1ae392ba43bcfefde9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  line: 267
  has: address recovered = ECDSA.recover(digest, signature);
  says: _decodeAuthorization recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  line: 268
  has: if (recovered != signer) revert ParetoAdapter__InvalidSignature(recovered, signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  file: src/unwind/euler/adapters/ParetoAdapter.sol
  line: 98
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  fn: getSigner()(address)
  is: '0x6747a8b7a0361e2363c85d7173d97640a8179c69'
  says: The signer it keeps in storage is 0x6747a8b7a0361e2363c85d7173d97640a8179c69 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6747a8b7a0361e2363c85d7173d97640a8179c69'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-path
  source: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  file: 'src/unwind/euler/adapters/ParetoAdapter.sol'
  line: 131
  has: 'i_writeOffEscrow.createWriteOffRequest(_shares, underlyingsRequested);'
  says: 'requestRedeem, after the signature check, files a write-off request in the escrow'
  for: [what, notes]
- id: shut-path-escrow
  call: '0x5d459c6281c50339486ccd1ae392ba43bcfefde9'
  fn: 'getWriteOffEscrow()(address)'
  is: '0xc3c9b18efaf05ad94ec1867a677cd8b1eaf50086'
  says: 'the escrow it calls'
  for: [notes]
- id: shut-path-escrow-impl
  storage: '0xc3c9b18efaf05ad94ec1867a677cd8b1eaf50086'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2b914f5e396b0017a866c7e36af9fbba46c2d887'
  says: 'the escrow is a proxy running this implementation'
  for: [notes]
- id: shut-path-vault
  call: '0xc3c9b18efaf05ad94ec1867a677cd8b1eaf50086'
  fn: 'idleCDOEpoch()(address)'
  is: '0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b'
  says: 'the Pareto vault the escrow asks'
  for: [notes]
- id: shut-path-vault-impl
  storage: '0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x49fc162c08a0ebddb00d7876fe435b9d479ebe6c'
  says: 'the vault is a proxy running this implementation'
  for: [notes]
- id: shut-condition
  source: '0x2b914f5e396b0017a866c7e36af9fbba46c2d887'
  file: 'contracts/IdleCreditVaultWriteOffEscrow.sol'
  line: 89
  has: 'if (!IdleCDOEpochVariant(idleCDOEpoch).isEpochRunning()) revert EpochNotRunning();'
  says: 'createWriteOffRequest reverts unless the vault''s epoch is running'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b'
  fn: 'isEpochRunning()(bool)'
  is: false
  says: 'the vault''s epoch is stopped at the block: requestRedeem is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x49fc162c08a0ebddb00d7876fe435b9d479ebe6c'
  file: 'IdleCDOEpochVariant.sol'
  lines: [4179, 4180]
  has: 'function startEpoch() external { _checkOnlyOwnerOrManager();'
  says: 'the vault''s owner or manager starts an epoch with startEpoch'
  for: [what, evidence-2, notes]
- id: shut-setter-run
  call: '0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b'
  data: '0xa2c8b177'
  from: '0xfb3bd022d5dacf95ee28a6b07825d4ff9c5b3814'
  is: '0x'
  says: 'startEpoch called by the owner succeeds at the block'
  for: [what, evidence-2, notes]
- id: shut-condition-2
  source: '0x2b914f5e396b0017a866c7e36af9fbba46c2d887'
  file: 'contracts/IdleCreditVaultWriteOffEscrow.sol'
  line: 94
  has: '_checkAllowed(msg.sender);'
  says: 'createWriteOffRequest also checks its caller'
  for: [what, justification, notes]
- id: shut-condition-2-body
  source: '0x2b914f5e396b0017a866c7e36af9fbba46c2d887'
  file: 'contracts/IdleCreditVaultWriteOffEscrow.sol'
  line: 185
  has: 'if (!IdleCDOEpochVariant(idleCDOEpoch).isWalletAllowed(wallet)) revert NotAllowed();'
  says: 'the caller must be allowed by the vault'
  for: [what, justification, notes]
- id: shut-flag-2
  call: '0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b'
  fn: 'isWalletAllowed(address)(bool)'
  args: ['0x5d459c6281c50339486ccd1ae392ba43bcfefde9']
  is: false
  says: 'the vault does not allow this adapter at the block: requestRedeem is shut'
  for: [what, evidence-2, notes]
- id: shut-setter-2
  source: '0x49fc162c08a0ebddb00d7876fe435b9d479ebe6c'
  file: 'IdleCDOEpochVariant.sol'
  lines: [4152, 4154]
  has: 'function setKeyringParams(address _keyring, uint256 _keyringPolicyId, bool _keyringAllowWithdraw) external { _checkOnlyOwnerOrManager(); keyring = _keyring;'
  says: 'the vault''s owner or manager changes the wallet check with setKeyringParams'
  for: [what, evidence-2, notes]
- id: shut-setter-2-run
  call: '0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b'
  data: '0xb3a1f032000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfb3bd022d5dacf95ee28a6b07825d4ff9c5b3814'
  is: '0x'
  says: 'setKeyringParams called by the owner succeeds at the block'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b'
  fn: 'owner()(address)'
  is: '0xfb3bd022d5dacf95ee28a6b07825d4ff9c5b3814'
  says: 'the vault''s owner'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0xfb3bd022d5dacf95ee28a6b07825d4ff9c5b3814'
  fn: 'getThreshold()(uint256)'
  is: 3
  says: 'the owner is a Safe that needs 3 signatures'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ParetoAdapter.sol:267-268 compares ECDSA.recover with s_signer, setSigner (line 98) replaces it, no 1271 selector, and getSigner 0x6747\u20269c69 has no code."
  claims: "429e9d5e828eaf95e2e06b126c52a6de904c081ab629d9baacb4a4e95412fe70"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _decodeAuthorization (ParetoAdapter.sol:267-268) requires the stored EOA signer 0x6747\u20269c69; setSigner is admin-only; epoch stopped and adapter not allowed, both reopenable by the vault owner"
  claims: "b87c5893ea5185d2f8c2f3e6306e247484e51ebb0e5e33718dbdca913846ab0e"
related: []
---

## What happens

ParetoAdapter's requestRedeem accepts only an ECDSA signature of the signer it keeps in storage. At the block it is shut: the Pareto vault's epoch is stopped and the vault does not allow the adapter. Its owner can reopen it; then a signer with real code breaks it. setSigner changes the signer.

## Evidence

- [_decodeAuthorization](https://etherscan.io/address/0x5d459c6281c50339486ccd1ae392ba43bcfefde9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x5d459c6281c50339486ccd1ae392ba43bcfefde9#code) changes the signer. Redeeming is shut: the vault's epoch is stopped and it does not allow the adapter; its owner can reopen it with [startEpoch and setKeyringParams](https://etherscan.io/address/0x95ae17a364ed1db3e98524439ba7940c2fe8cf5b#code).
- The signer at the block is [0x6747…9c69](https://etherscan.io/address/0x6747a8b7a0361e2363c85d7173d97640a8179c69), an account without code.

## Reviewer notes

### Mechanism

_decodeAuthorization (src/unwind/euler/adapters/ParetoAdapter.sol, line 254) recovers a signer on line 267 and tests it on line 268 against the signer it keeps in storage (getSigner() returns 0x6747a8b7a0361e2363c85d7173d97640a8179c69). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/unwind/euler/adapters/ParetoAdapter.sol, line 98) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: requestRedeem files a write-off request in the escrow 0xc3c9…0086 (line 131), whose createWriteOffRequest reverts unless the vault 0x95ae…cf5b has isEpochRunning (false at the block; escrow implementation line 89) and allows the caller (line 94, line 185; isWalletAllowed for this adapter is false). The vault's owner, Safe 0xfb3b…3814 with threshold 3, can reopen it with startEpoch (vault implementation line 4179) and setKeyringParams (line 4152); both succeed as calls from the owner at the block. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
