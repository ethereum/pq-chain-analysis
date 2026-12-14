---
id: koalatoken-b5132fa0-signed-shortcut-lost
format: 2
title: KOALA holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Signed delegation stops for holders with real code; delegating by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  name: KoalaToken
  code: verified
  code_url: https://etherscan.io/address/0xb5132fa00f08fbfdc244ce022a9906ab135e1868#code
  copies: 2
  family: c278a234bbfbe137a19f382670e59e4d
  upgradeable: 'no'
  admin: '0xd1cf85667b8cd5dfec09e70ec3bd320295fb89d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who move their accounts to real code to call delegate() directly instead of signing a delegation.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  line: 900
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-guards
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  lines:
  - 901
  - 903
  has: 'require(now <= expiry, "KOALA::delegateBySig: signature expired");'
  says: the only guards are a non-zero signer, the signer's own nonce and the expiry
  for:
  - notes
- id: sig-delegates
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  line: 904
  has: return _delegate(signatory, delegatee);
  says: the signed path delegates the signer's own votes
  for:
  - evidence-1
  - justification
  - what
- id: twin
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  lines:
  - 851
  - 852
  has: return _delegate(msg.sender, delegatee);
  says: delegate() does the same act for the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-guard
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  lines:
  - 966
  - 971
  has: _delegates[delegator] = delegatee;
  says: _delegate sets the delegate with no flag, pause or owner check
  for:
  - notes
- id: pragma
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  line: 786
  has: pragma solidity 0.6.12;
  says: the token contract is compiled with Solidity 0.6.12
  for:
  - notes
- id: owner-ctor
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  lines:
  - 740
  - 744
  has: _owner = msgSender;
  says: the owner is set by the constructor; there is no initializer
  for:
  - notes
- id: code
  code: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  is: contract
  bytes: 6897
  says: the address holds the token's code at the block
  for:
  - notes
- id: sel-sig
  selector: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateBySig
  for:
  - notes
- id: sel-twin
  selector: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  fn: delegate(address)
  says: the deployed code has delegate
  for:
  - notes
- id: no1271
  bytecode: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  has: 1626ba7e
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  has: 0b135d3f
  absent: true
  says: nor the one-bit-shifted form of that selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  fn: owner()(address)
  is: '0xd1cf85667b8cd5dfec09e70ec3bd320295fb89d1'
  says: the owner, who can mint, at the block
  for:
  - what
- id: supply
  call: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  fn: totalSupply()(uint256)
  is: '0'
  says: no KOALA exists at the block
  for:
  - what
- id: mint
  source: '0xb5132fa00f08fbfdc244ce022a9906ab135e1868'
  file: browser/KoalaToken.sol
  lines:
  - 794
  - 795
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: only the owner mints
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5132fa0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): KOALA holders whose accounts take real
    code lose signed delegation. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers via ecrecover with no ERC-1271 (lines 900-904, bytecode lacks 1626ba7e); delegate() does the same act directly (851-852); per-signer guards only, path live"
  claims: "96e9f4ab9285fe3be43ff99d08eaa9ad5987e2ebfe8e32d40cce3617123f2083"
related: []
---

## What happens

KoalaToken lets a holder delegate its votes by a direct call or by an ECDSA-signed message anyone can submit. No KOALA exists at the block; the owner can mint. A holder whose account takes real code loses signed delegation; an EIP-7702 delegation keeps working, and the direct call stays open.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xb5132fa00f08fbfdc244ce022a9906ab135e1868#code) recovers the signer with ecrecover and moves that signer's votes; it never asks ERC-1271.
- [delegate](https://etherscan.io/address/0xb5132fa00f08fbfdc244ce022a9906ab135e1868#code) does the same for the caller, with no signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 864-905) builds an EIP-712 digest, recovers the signatory with ecrecover (line 900), requires it to be non-zero, its nonce to match nonces[signatory] and the expiry not passed (lines 901-903), then calls _delegate(signatory, delegatee) (line 904). The recovered address is compared with nothing stored: it is the delegator. delegate (lines 851-853) calls _delegate(msg.sender, delegatee): the same act for the caller. _delegate (lines 966-976) has no flag, pause or owner check; both paths share it. The guards on the signed path are per signer (nonce, expiry), none is contract-wide, so the path is live at the block; with a total supply of 0 it moves no votes until the owner mints. The token is set up by its constructors (lines 464-468, 740-744), not an initializer; the owner can mint (line 794) and change nothing on the delegation path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (lines 864-905), and the runtime code holds neither 0x1626ba7e nor its one-bit-shifted form.
- Ruled out: a contract-wide guard that could make the signed path dormant: none in delegateBySig or _delegate (lines 864-905, 966-976).
- Ruled out: an implementation used only behind proxies: the token is set up by its own constructors and has no initializer. Its supply is 0 at the block, so delegation moves no votes until the owner mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
