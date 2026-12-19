---
id: cryptostamp3-1l1-6f906b03-signed-shortcut-lost
format: 2
title: Cryptostamp3 holders lose the signed transfer once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed transfer needs the owner's ECDSA signature, and transferFrom does the same act from the
  caller.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f906b03d5afda15118bc0029a4e9c31921e9072'
  name: Cryptostamp3_1L1
  code: verified
  code_url: https://etherscan.io/address/0x6f906b03d5afda15118bc0029a4e9c31921e9072#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to use transferFrom directly before moving their accounts to real code; signed transfers stop
  for them.
evidence_level: source
checks:
- id: sig-recover
  source: '0x6f906b03d5afda15118bc0029a4e9c31921e9072'
  file: Cryptostamp3_1L1.sol
  line: 1851
  has: address signer = ECDSA.recover(hash, _signature);
  says: the signed transfer's signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: sig-owner
  source: '0x6f906b03d5afda15118bc0029a4e9c31921e9072'
  file: Cryptostamp3_1L1.sol
  line: 1852
  has: require(signer == _currentOwner, "Signature needs to match parameters, nonce, and current owner.");
  says: the recovery must equal the token's current owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer-direct
  source: '0x6f906b03d5afda15118bc0029a4e9c31921e9072'
  file: Cryptostamp3_1L1.sol
  line: 1023
  has: function transferFrom(address from, address to, uint256 tokenId) public virtual override {
  says: transferFrom moves the token from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6f906b03d5afda15118bc0029a4e9c31921e9072'
  fn: totalSupply()(uint256)
  is: 140000
  says: the collection has tokens at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f906b03, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This NFT''s signed transfer recovers the signer with ECDSA and requires it to equal the token''s
    current owner, while transferFrom moves the token from the caller. PQ-19 migration notice, severity moved from
    the study''s LOW to INFORMATIONAL. The refuter agreed: a valid signature by a non-owner reverts, no ERC-1271
    branch exists, and a transferFrom by the real owner of token 91945 succeeds.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed transfer recovers with ECDSA and requires signer == currentOwner (lines 1851-1852), transferFrom (line 1023) moves the token from the caller, and no ERC-1271 path exists."
  claims: "f202466c32afffe90826a77bf08709b99e41ee4fd44202f4b94f9b90f19c88e8"
related: []
---

## What happens

This NFT lets a holder move a token with an off-chain ECDSA signature, accepted only when it recovers to the token's current owner. A holder whose account takes real code recovers nothing, so that path stops; transferFrom, a direct call, still moves the token.

## Evidence

- [Cryptostamp3_1L1.sol](https://etherscan.io/address/0x6f906b03d5afda15118bc0029a4e9c31921e9072#code) recovers the signed transfer's signer and requires it to be the token's current owner.
- [The same contract](https://etherscan.io/address/0x6f906b03d5afda15118bc0029a4e9c31921e9072#code) moves a token from the caller with no signature.

## Reviewer notes

### Mechanism

The signed-transfer check recovers the signer with ECDSA.recover at line 1851 and requires it to equal the current owner at line 1852 before moving the token. The ERC721 transferFrom (line 1023) moves a token from the caller with no signature. The collection's totalSupply is 140,000 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: transferFrom (line 1023) moves the token from the caller.
- Ruled out: a closed path: the collection has tokens at the block.
- Ruled out: a fault usable today: the signed transfer only moves the owner's own token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
