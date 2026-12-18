---
id: jiyuu-77d9046e-rotate-signer-before-migrating
format: 2
title: Jiyuu's verification signer must be replaced before that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signer's own migration breaks it; an EIP-7702 delegation keeps working and the owner can
  rotate first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  name: Jiyuu
  code: verified
  code_url: https://etherscan.io/address/0x77d9046ee15faaceb89439ffdde4be071c2f07bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb4eac5dee23f92f8397d01cc72877fb84e2b3524'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verification signer with setVerificationRules before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  file: Jiyuu.sol
  line: 1351
  has: address signer = ecrecover(prefixedHash, _v, _r, _s);
  says: verificationToBuy recovers the signer from the signature with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  file: Jiyuu.sol
  lines:
  - 1353
  - 1358
  has: if (signer == verificationAddress) { addressVerified[_msgSender()] = true; addressVerifiedBlock[_msgSender()]
    = block.number; } else { revert("Not a valid signature"); }
  says: the recovered signer must equal the stored verification address or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  file: Jiyuu.sol
  lines:
  - 1340
  - 1344
  has: function setVerificationRules(address _verificationAddress, bool _verificationRequired) external onlyOwner
  says: setVerificationRules is onlyOwner and replaces the verification signer and the requirement flag
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  file: Jiyuu.sol
  lines:
  - 1584
  - 1588
  has: if (verificationRequired) { require(to == tx.origin, "Must send tokens to calling address"); require(addressVerified[to]
    && addressVerified[tx.origin],"Verify you are human first"); require(addressVerifiedBlock[to] < block.number,
    "Buying too fast"); }
  says: when verificationRequired is true, a buy needs the buyer marked as verified
  for:
  - what
- id: state
  storage: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  slot: 29
  is: '0x000000000000000000000000c7597f00edac4f6e9349b8b7a63467eda10c2a1f'
  says: slot 29 holds the stored signer in its low 20 bytes and the requirement flag false
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: trading
  call: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  fn: tradingActive()(bool)
  is: true
  says: trading is active at the block
  for:
  - evidence-3
- id: reject
  call: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  fn: verificationToBuy(uint8,bytes32,bytes32)
  args:
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not a valid signature
  says: verificationToBuy runs at the block and rejects a signature that is not from the stored signer
  for:
  - evidence-3
- id: owner
  call: '0x77d9046ee15faaceb89439ffdde4be071c2f07bd'
  fn: owner()(address)
  is: '0xb4eac5dee23f92f8397d01cc72877fb84e2b3524'
  says: the owner that can call setVerificationRules at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xb4eac5dee23f92f8397d01cc72877fb84e2b3524'
  min: 1
  says: the owner account has sent transactions, so it can call the setter
  for:
  - evidence-2
- id: signer-code
  code: '0xc7597f00edac4f6e9349b8b7a63467eda10c2a1f'
  is: empty
  says: the stored verification signer holds no contract code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xc7597f00edac4f6e9349b8b7a63467eda10c2a1f'
  is: 0
  says: the stored verification signer has never sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-77d9046e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: Jiyuu 0x77d9046ee15faaceb89439ffdde4be071c2f07bd recovers the signer with
    ecrecover in verificationToBuy and compares it with the stored verification signer (Jiyuu.sol 1351-1358); setVerificationRules
    is onlyOwner and the owner 0xb4ea...3524 (no code, nonce 27) can replace it. verificationRequired is false at
    the block, so the gate is dormant while trading is active; the stored signer 0xc759...2a1f has no code. No ERC-1271
    path exists. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover compared with the stored signer (Jiyuu.sol:1351-1358) and onlyOwner setVerificationRules (1340) confirmed; slot 29, tradingActive(), owner() and the revert read at the block."
  claims: "09494ce5e22c026f25e88da128f9e32d7425a7cbf934e557fea5931c099407b9"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover compared with the stored signer (Jiyuu.sol:1351-1358) and onlyOwner setVerificationRules (1340) confirmed; slot 29, tradingActive(), owner() and the revert read at the block."
  claims: "09494ce5e22c026f25e88da128f9e32d7425a7cbf934e557fea5931c099407b9"
related: []
---

## What happens

Jiyuu can require buyers to show a stored signer's signature. It recovers the signer with ecrecover and reverts on a mismatch; a signer whose account takes real code stops recovering. Verification is not required at the block; the owner can enable it or replace the signer with setVerificationRules.

## Evidence

- The [verified source](https://etherscan.io/address/0x77d9046ee15faaceb89439ffdde4be071c2f07bd#code) recovers the signer with ecrecover and reverts unless it matches the stored verification address.
- [setVerificationRules](https://etherscan.io/address/0x77d9046ee15faaceb89439ffdde4be071c2f07bd#code) is onlyOwner and replaces the stored signer and the requirement; the [owner](https://etherscan.io/address/0xb4eac5dee23f92f8397d01cc72877fb84e2b3524) can call it.
- At the block verification is not required and trading is active; the signed function is callable on [Jiyuu](https://etherscan.io/address/0x77d9046ee15faaceb89439ffdde4be071c2f07bd#code).

## Reviewer notes

### Mechanism

verificationToBuy (Jiyuu.sol lines 1346-1359) requires tradingActive, hashes address(this) and msg.sender with the Ethereum signed-message prefix, recovers signer with ecrecover (line 1351) and compares it with the stored verificationAddress; on a match it sets addressVerified[msg.sender] and addressVerifiedBlock[msg.sender], else it reverts "Not a valid signature" (lines 1353-1358). In _transfer (lines 1583-1588), a buy from the market pair requires addressVerified[to] and addressVerified[tx.origin] when verificationRequired is true. setVerificationRules (lines 1340-1344, onlyOwner) writes both verificationAddress and verificationRequired. At block 26,438,999 slot 29 holds 0xc7597f00edac4f6e9349b8b7a63467eda10c2a1f in its low 20 bytes with verificationRequired false, and tradingActive() is true, so the signed function is callable while the buy gate is off. Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer that takes real code fails the comparison and the call reverts for everyone until the owner replaces the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verificationToBuy only calls ecrecover and compares the result with verificationAddress (lines 1346-1359); it never asks the signer's code.
- Ruled out: another way to set addressVerified: the mapping is written only at line 1354 inside verificationToBuy.
- Ruled out: a different key from the one checked: slot 29 holds 0xc7597f00edac4f6e9349b8b7a63467eda10c2a1f, the address the comparison reads; it has no code at the block and has sent no transaction.
- Ruled out: a dead setter: setVerificationRules is onlyOwner and owner() is 0xb4eac5dee23f92f8397d01cc72877fb84e2b3524 at the block, an account with no code that has sent 27 transactions.
- Ruled out: the path being closed: verificationRequired is false at the block, but tradingActive() is true and the owner can call setVerificationRules to turn the requirement on, so the path is dormant, not closed.
- Ruled out: a proxy or a copy: the address runs verified source directly, not a proxy; the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
