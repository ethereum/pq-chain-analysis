---
id: cciprizetoken-9f1e8f87-signed-shortcut-lost
format: 2
title: RIZE token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve and transfer still work, and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  name: CCIPRizeToken
  project: t-rize
  code: verified
  code_url: https://etherscan.io/address/0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 533
impact: liveness
action: Approve spenders with a direct approve call, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: permit
  source: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers its signer with ECDSA only and has no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: auth
  source: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  file: contracts/EIP3009.sol
  line: 316
  has: '!SignatureChecker.isValidSignatureNow('
  says: authorization signatures go through SignatureChecker
  for:
  - evidence-2
  - what
- id: erc1271
  source: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 23
  - 26
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: if ECDSA does not match, the signer's own code is asked through ERC-1271
  for:
  - evidence-2
  - what
- id: approve
  source: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call that needs no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer
  source: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 109
  - 112
  has: function transfer(address to, uint256 value) public virtual returns (bool) {
  says: transfer is a direct call that needs no signature
  for:
  - justification
  - what
- id: team
  source: '0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605'
  file: contracts/RizeToken.sol
  line: 13
  has: t-rize.io
  says: the source names its author's T-Rize address
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f1e8f87, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RIZE (CCI prize token): permit recovers with ECDSA only, while signed transfer authorisations
    ask the signer''s ERC-1271 code; approve and transfer need no signature, so PQ-19, re-rated from the old LOW
    to INFORMATIONAL. The only value found is 36 USD of USDC held by the token itself; whose stays empty. The refuter
    agreed. The dossier names no other copy.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:61) recovers with ECDSA.recover only; direct approve (ERC20.sol:132) and transfer stay open; no 1271 in permit; no duplicate."
  claims: "6924b8b1cd776548f6ce08e3a772411aa6f14b3322d0d65b5f971556568b197d"
related: []
---

## What happens

RIZE lets a holder approve a spender with a signed permit that it checks with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Signed transfer authorizations also ask the signer's own code; approve and transfer need no signature.

## Evidence

- [permit](https://etherscan.io/address/0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605#code) recovers its signer with ECDSA and reverts if it is not the owner.
- [Transfer authorizations](https://etherscan.io/address/0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605#code) try ECDSA, then ask the signer's own code through ERC-1271.
- [approve](https://etherscan.io/address/0x9f1e8f87c6321b84bad7dda7dfb86d5115a47605#code) is a plain call that needs no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) builds the typed hash and calls ECDSA.recover, which reverts unless ecrecover returns a non-zero address equal to the owner. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that owner. transferWithAuthorization, receiveWithAuthorization and cancelAuthorization (EIP3009.sol) call SignatureChecker.isValidSignatureNow, which tries ECDSA and then calls isValidSignature on the signer, so a signer whose real code answers ERC-1271 for the 65-byte signature still works. approve (ERC20.sol line 132) and transfer (line 109) need no signature. The contract is immutable (no proxy slots) and its code gives ecrecover no fixed gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-gas recovery: ECDSA.tryRecover (ECDSA.sol line 142) calls ecrecover with all gas, no constant amount.
- Ruled out: an upgrade or key setter: the code is immutable, no EIP-1967 slot is set and no key is stored; the signer is the holder.
- Ruled out: the signed path being the only path: approve and transfer are direct calls with no pause or blacklist in this token's code (RizeToken.sol), so a rated issue does not apply.
- Ruled out: no ETH exit and no pooled funds: the token holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
