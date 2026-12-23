---
id: beccore-4fe22c69-rotate-signer-before-migrating
format: 2
title: 'BECCore: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No signer is set, so the check is off. If the owner sets one, a signer with real code breaks image updates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x4fe22c694d9ec7cd9e854f9b201405803ef89a64"
  name: "BECCore"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4fe22c694d9ec7cd9e854f9b201405803ef89a64#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x915c8d4efa22c05bc0d63408bbf06ecac5fb181e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the signer with setAllowlistSigningAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: entry
  selector: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  fn: setIPFSTokenURI(uint256,string,bytes)
  says: setIPFSTokenURI, the signed entry, is in the deployed code
  for:
  - what
  - evidence-1
- id: recover
  source: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  file: contracts/BECURIStorage.sol
  line: 174
  has: address recoveredAddress = digest.recover(_signature);
  says: validateIPFSUriSignature recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  file: contracts/BECURIStorage.sol
  line: 175
  has: return recoveredAddress == allowlistSigningKey;
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
  - justification
- id: no-1271
  bytecode: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
  - evidence-1
- id: setter
  source: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  file: contracts/BECURIStorage.sol
  line: 146
  has: function setAllowlistSigningAddress(address _signingKey) public onlyOwner {
  says: only the owner can set the signer, with setAllowlistSigningAddress
  for:
  - what
  - evidence-2
  - justification
  - action
- id: owner
  call: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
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
- id: guard-key
  source: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  file: contracts/BECURIStorage.sol
  line: 164
  has: if (allowlistSigningKey == address(0)) revert EIP712BECSigningKeyNotSet();
  says: 'guard: setIPFSTokenURI reverts while no signer is set'
  for:
  - what
  - justification
  - notes
- id: guard-key-state
  storage: '0x4fe22c694d9ec7cd9e854f9b201405803ef89a64'
  slot: '0x12'
  is: '0x0'
  says: 'guard: no signer is set at the block (allowlistSigningKey, slot 18, is zero)'
  for:
  - what
  - evidence-2
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: setIPFSTokenURI checks a recovered signer against allowlistSigningKey (BECURIStorage 174-175), which is unset so the call reverts; only the owner's setAllowlistSigningAddress (146) can set it."
  claims: "943fe5a5a55b60c93e2c9ef6b9656eb345e1fb997a0e55a4415702b5b441317e"
related: []
---

## What happens

BECCore lets anyone set a creature's IPFS image in setIPFSTokenURI with an ECDSA signature from the signer it keeps in storage. No signer is set, so the call reverts. If the owner sets one and that account later takes real code, its signatures are refused; an EIP-7702 delegation still works.

## Evidence

- [setIPFSTokenURI](https://etherscan.io/address/0x4fe22c694d9ec7cd9e854f9b201405803ef89a64#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigningAddress](https://etherscan.io/address/0x4fe22c694d9ec7cd9e854f9b201405803ef89a64#code) sets the signer, which is not set at the block; only the owner, an account without code, can call it.

## Reviewer notes

### Mechanism

setIPFSTokenURI (contracts/BECURIStorage.sol, line 87) calls validateIPFSUriSignature (line 159), which reverts while allowlistSigningKey (slot 18) is zero (line 164), then recovers a signer on line 174 and compares it on line 175. The signed message binds the creature id, the URI and the caller. On success it stores the creature's IPFS image URI. Neither isValidSignature selector is in the code, so the signer's account is never asked. setAllowlistSigningAddress (line 146, onlyOwner) writes the signer. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures would be refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The signed path is dormant: allowlistSigningKey is zero at the block, so setIPFSTokenURI reverts before any recovery. The owner, an account without code that has sent transactions, can set a signer with setAllowlistSigningAddress; the path is not closed for good. No other guard is on the path.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and validateIPFSUriSignature has no such branch.
- The card this replaces named BECLab's setVariationName path, which is not in this contract's code. The golden mint of GoldenDnaStrategy, which has the same owner, is a card of its own.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-09: signed path, guard and signer read at the block; filed as a dormant migration notice.
