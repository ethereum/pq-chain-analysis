---
id: skinstoken-509faabc-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed delegation; the direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x509faabc284aa9770437423b9f133863da9cb728'
  name: SkinsToken
  code: verified
  code_url: https://etherscan.io/address/0x509faabc284aa9770437423b9f133863da9cb728#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that move their accounts to real code to delegate by calling delegate directly.
evidence_level: source
checks:
- id: bysig-recover
  source: '0x509faabc284aa9770437423b9f133863da9cb728'
  file: contracts/Votes.sol
  line: 139
  has: address signer = _recover(delegatee, nonce, expiry, v, r, s);
  says: delegateBySig recovers the signer of the delegation
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x509faabc284aa9770437423b9f133863da9cb728'
  file: contracts/Votes.sol
  line: 232
  has: return ecrecover(digest, v, r, s);
  says: the recovery is a plain ecrecover of the EIP-712 digest, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: bysig-delegate
  source: '0x509faabc284aa9770437423b9f133863da9cb728'
  file: contracts/Votes.sol
  line: 143
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: twin
  source: '0x509faabc284aa9770437423b9f133863da9cb728'
  file: contracts/Votes.sol
  lines:
  - 116
  - 117
  has: return _delegate(msg.sender, delegatee);
  says: delegate does the same act for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0x509faabc284aa9770437423b9f133863da9cb728'
  file: contracts/Votes.sol
  line: 137
  has: if (block.timestamp > expiry) revert VotesExpiredSignature(expiry);
  says: the only time guard is the signature's own expiry
  for:
  - what
- id: nonce
  source: '0x509faabc284aa9770437423b9f133863da9cb728'
  file: contracts/Votes.sol
  line: 142
  has: _useCheckedNonce(signer, nonce);
  says: each signature uses the signer's next nonce
  for:
  - what
- id: ctor
  source: '0x509faabc284aa9770437423b9f133863da9cb728'
  file: contracts/Skins.sol
  line: 39
  has: balances[multisig] = totalSupply;
  says: the constructor mints the whole supply at this address; there is no initializer
  for:
  - notes
- id: code
  code: '0x509faabc284aa9770437423b9f133863da9cb728'
  is: contract
  says: the address holds contract code
  for:
  - notes
- id: impl-slot
  storage: '0x509faabc284aa9770437423b9f133863da9cb728'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - what
- id: sel-bysig
  selector: '0x509faabc284aa9770437423b9f133863da9cb728'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - what
- id: sel-delegate
  selector: '0x509faabc284aa9770437423b9f133863da9cb728'
  fn: delegate(address)
  says: the deployed code has delegate
  for:
  - what
- id: no1271
  bytecode: '0x509faabc284aa9770437423b9f133863da9cb728'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - what
- id: no1271-shl
  bytecode: '0x509faabc284aa9770437423b9f133863da9cb728'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of the ERC-1271 selector
  for:
  - what
- id: no-owner
  selector: '0x509faabc284aa9770437423b9f133863da9cb728'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-upgrade
  selector: '0x509faabc284aa9770437423b9f133863da9cb728'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-pause
  selector: '0x509faabc284aa9770437423b9f133863da9cb728'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-509faabc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): SkinsToken''s delegateBySig uses plain
    ecrecover; delegate does the same for the caller. Live, with no owner, pause or proxy. The refuter agreed; the
    card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (Votes.sol:129-144) recovers with plain ecrecover (232) and delegates the signer; delegate (116-117) does the same for msg.sender; no 1271, owner, pause or proxy"
  claims: "01c6f2746698d4558c505cf4c6dbeecb1114670fd61e5d7911f83779e7f9d9e8"
related: []
---

## What happens

This token lets a holder delegate its votes by an ECDSA signature anyone can submit, or by calling delegate itself. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working. The path is live: the contract is not a proxy and has no owner or pause.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x509faabc284aa9770437423b9f133863da9cb728#code) recovers the signer with ecrecover and moves its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol 129-144) rejects an expired signature (137), recovers the signer from an EIP-712 Delegation digest with ecrecover (_recover, 210-233), rejects address zero (140), consumes the signer's nonce (142) and calls _delegate(signer, delegatee) (143). delegate (116-118) calls _delegate(msg.sender, delegatee), the same act for the caller. No ERC-1271 path. The token is minted in its constructor (Skins.sol 38-41); it has no initializer, owner, pause or upgrade path, so the only guards are the per-signature expiry and the per-signer nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has none and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a permit: the token has no permit function; delegateBySig is its only recovery.
- Ruled out: an implementation never used alone: the constructor mints the supply at this address and there is no initializer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
