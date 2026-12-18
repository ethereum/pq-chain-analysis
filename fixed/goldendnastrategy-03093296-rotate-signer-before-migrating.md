---
id: goldendnastrategy-03093296-rotate-signer-before-migrating
format: 2
title: 'GoldenDnaStrategy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622"
  name: "GoldenDnaStrategy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x915c8d4efa22c05bc0d63408bbf06ecac5fb181e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the signer with setAllowlistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: entry
  selector: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  fn: getGoldenBEC(bytes,bytes)
  says: getGoldenBEC, the signed entry, is in the deployed code
  for:
  - what
  - evidence-1
- id: recover
  source: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  file: contracts/strategies/GoldenDnaStrategy.sol
  line: 410
  has: address recoveredAddress = digest.recover(_signature);
  says: validateGoldenSignature recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  file: contracts/strategies/GoldenDnaStrategy.sol
  line: 411
  has: return recoveredAddress == allowlistSigningKey;
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
  - justification
- id: no-1271
  bytecode: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
  - evidence-1
- id: setter
  source: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  file: contracts/strategies/GoldenDnaStrategy.sol
  line: 122
  has: function setAllowlistSigningAddress(address newSigningKey) public onlyOwner {
  says: only the owner can change the signer, with setAllowlistSigningAddress
  for:
  - what
  - evidence-2
  - justification
  - action
- id: owner
  call: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  fn: owner()(address)
  is: '0x915c8d4efa22c05bc0d63408bbf06ecac5fb181e'
  says: the owner at the block is 0x915c8d4e
  for:
  - evidence-2
  - justification
  - action
- id: owner-code
  code: '0x915c8d4efa22c05bc0d63408bbf06ecac5fb181e'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x915c8d4efa22c05bc0d63408bbf06ecac5fb181e'
  min: 1
  says: the owner has sent transactions
  for:
  - justification
  - notes
- id: signer
  storage: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  slot: '0x2'
  is: '0x000000000000000000000000f3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e'
  says: the signer it keeps in storage (allowlistSigningKey, slot 2) is 0xf3f95f49 at the block
  for:
  - what
  - evidence-3
  - action
- id: signer-code
  code: '0xf3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - what
  - evidence-3
  - justification
- id: guard-key
  source: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  file: contracts/strategies/GoldenDnaStrategy.sol
  line: 400
  has: if (allowlistSigningKey == address(0)) revert EIP712BECSigningKeyNotSet();
  says: 'guard: the check reverts while no signer is set; one is set at the block'
  for:
  - notes
- id: guard-enabled
  source: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  file: contracts/strategies/GoldenDnaStrategy.sol
  line: 357
  has: if (!enabled) revert BECNotEnabled();
  says: 'guard: getGoldenBEC reverts unless the contract is enabled'
  for:
  - what
  - notes
- id: guard-enabled-state
  call: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  fn: isEnabled()(bool)
  is: true
  says: 'guard: the contract is enabled at the block'
  for:
  - what
  - notes
- id: guard-cap
  source: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  file: contracts/strategies/GoldenDnaStrategy.sol
  line: 358
  has: if (goldenIds.length > 2) revert BECCapLimitReached();
  says: 'guard: at most three golden creatures can be minted'
  for:
  - what
  - notes
- id: guard-cap-state
  storage: '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  slot: '0x5'
  is: '0x0'
  says: 'guard: goldenIds (slot 5) is empty at the block: no golden creature has been minted'
  for:
  - what
  - notes
- id: guard-minter
  call: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622'
  is: true
  says: 'guard: the core contract BECCore grants this strategy MINTER_ROLE, which mintWithSeed requires'
  for:
  - what
  - notes
- id: guard-core-cap
  source: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  file: contracts/BECCore.sol
  line: 57
  has: if (baseCreatureId + _quantity > 133333) revert BECCapLimitReached();
  says: 'guard: BECCore mints only while its next token id stays within 133,333'
  for:
  - notes
- id: guard-core-cap-state
  call: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  fn: nextTokenId()(uint256)
  is: 1054
  says: 'guard: BECCore''s next token id is 1,054 at the block, far below the cap'
  for:
  - notes
sources:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getGoldenBEC requires the recovered signer to equal allowlistSigningKey (GoldenDnaStrategy 410-411); minting is enabled with room under the cap; the signer is a plain key and setAllowlistSigningAddress is onlyOwner."
  claims: "192b3d7dc79aee55363088038fa41d2a7c16909db3bcf9b55efb2a37347641f1"
related: []
---

## What happens

GoldenDnaStrategy mints golden creatures in getGoldenBEC, which checks an ECDSA signature from the signer it keeps in storage; minting is on. If that signer's account takes real code its signatures are refused; an EIP-7702 delegation still works. The owner can replace the signer first.

## Evidence

- [getGoldenBEC](https://etherscan.io/address/0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigningAddress](https://etherscan.io/address/0x03093296c2bfd0e49d1254eea27bc7f5cf3bf622#code) changes the signer; only the owner, an account without code, can call it.
- The signer at the block is [0xf3f9…6e9e](https://etherscan.io/address/0xf3f95f496281f1a05ec5b1cac3ce9adc5c9f6e9e), an account without code.

## Reviewer notes

### Mechanism

getGoldenBEC (contracts/strategies/GoldenDnaStrategy.sol, line 356) calls validateGoldenSignature (line 395), which recovers a signer on line 410 and compares it on line 411 with allowlistSigningKey (slot 2). The signed message binds the last golden id, the deltas and the caller. On success it asks BECCore to mintWithSeed one creature to the caller. Neither isValidSignature selector is in the code, so the signer's account is never asked. setAllowlistSigningAddress (line 122, onlyOwner) writes the signer. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Every guard on the signed path, read at the block: enabled is true (line 357; only enable() writes it, to true); goldenIds is empty, below the cap of three (line 358); a signer is set (line 400); BECCore grants this contract MINTER_ROLE and its next token id, 1,054, is below its cap of 133,333 (BECCore.sol line 57). The path is live.
- The signer has sent no transaction; a key that has never sent one is presumed live. The owner, also the admin of BECCore, is an account without code that has sent transactions.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and validateGoldenSignature has no such branch.
- upgradeable is left as the scaffold read it: the code has a DELEGATECALL opcode and no proxy slot; no upgrade function is in the verified source.
- These leads were found while a removed card was confirmed: that card named BECLab's setVariationName path, which is not in this contract's code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-09: signed path, guards and signer read at the block; filed as a migration notice.
