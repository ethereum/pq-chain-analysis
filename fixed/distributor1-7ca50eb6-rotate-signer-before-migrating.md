---
id: distributor1-7ca50eb6-rotate-signer-before-migrating
format: 2
title: Clique airdrop claim signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop only if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  name: Distributor1
  code: verified
  code_url: https://etherscan.io/address/0x7ca50eb6f717843a134aacca58ebf09fa34707ca#code
  copies: 2
  family: bb7588a1340db16f02d3c3594c72e73c
  upgradeable: 'no'
  admin: '0x64cb17c17ba72f77f5b313695bcf18e2dc8892f8'
value:
  usd: 26
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new claim signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  file: src/Distributor1.sol
  lines:
  - 154
  - 159
  has: if (recoveredSigner != signer) revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claimfn
  source: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  file: src/Distributor1.sol
  lines:
  - 119
  - 124
  has: _signatureCheck(_amount, _signature);
  says: claim checks the signature before paying out
  for:
  - what
- id: setsigner
  source: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  file: src/Distributor1.sol
  lines:
  - 66
  - 68
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  fn: owner()(address)
  is: '0x64cb17c17ba72f77f5b313695bcf18e2dc8892f8'
  says: the owner is set, not zero
  for:
  - action
  - justification
- id: active
  call: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  fn: active()(bool)
  is: 'true'
  says: claims are switched on
  for:
  - what
- id: bal
  call: '0xbe0ed4138121ecfc5c0e56b40517da27e6c5226b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  is: '468494823383931833'
  says: the contract still holds airdrop tokens
  for:
  - what
- id: clique
  source: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  file: src/Distributor1.sol
  line: 20
  has: Clique Airdrop contract
  says: the source names it Clique's airdrop
  for:
  - what
- id: ownercode
  code: '0x64cb17c17ba72f77f5b313695bcf18e2dc8892f8'
  is: contract
  says: the owner is a contract account
  for:
  - notes
- id: signer
  call: '0x7ca50eb6f717843a134aacca58ebf09fa34707ca'
  fn: signer()(address)
  is: '0x3f81649efc518fb142b830b7dce4862b86cb93b1'
  says: the stored signer is set
  for:
  - what
- id: signernonce
  nonce: '0x3f81649efc518fb142b830b7dce4862b86cb93b1'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: signercode
  code: '0x3f81649efc518fb142b830b7dce4862b86cb93b1'
  is: empty
  says: the signer has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7ca50eb6-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''claims are open'' omits that the contract has had no calls in 90 days and no known
    claims since 2024; state the dormancy'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Clique''s Distributor1 airdrop pays claims only with a signature from one stored signer key (no
    code, never sent a transaction), which the owner, a contract account, can replace with setSigner; the owner
    can also take the remaining tokens out, so nothing is locked. Re-rated from LOW to INFORMATIONAL PQ-17. The
    refuter agreed with every part and asked only that the card call the contract dormant; declined, as on other
    rows: no check at the card''s block backs dormancy without a wide log read.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines and node reads back every claim: claim requires recovered==stored signer, owner (Safe proxy) can setSigner, claims active with tokens held, signer never sent a tx so presumed live; INFORMATIONAL PQ-17 fits."
  claims: "d4865c6174303617750cf2d67a2091356accf3cbed4c1cb4fc37cbad005d40c3"
related: []
---

## What happens

This airdrop pays a claim only when the stored signer's ECDSA signature over the claimer and amount recovers to that signer. Claims are open and it still holds tokens to pay. If the signer's account takes real code, no claim passes; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x7ca50eb6f717843a134aacca58ebf09fa34707ca#code) compares the recovered address with the stored signer, which the owner can replace with setSigner.

## Reviewer notes

### Mechanism

claim (lines 109-127) checks the Merkle proof, then _signatureCheck (lines 144-160) recovers an eth-signed hash of (msg.sender, amount, this, chainid) with ECDSA.recoverCalldata and reverts unless it equals the stored signer. setSigner (lines 66-68), onlyOwner, replaces it. At the block the owner is a contract account, pendingOwner is zero, the airdrop is active and holds about 0.47 of its token. The signer account has no code and a nonce of 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _signatureCheck has none (lines 144-160).
- Ruled out: a fixed gas amount: the solady recoverCalldata forwards all gas (scan reports no constant gas).
- Ruled out: a direct claim without the signature: claim always runs _signatureCheck (line 122); the owner can still withdraw the tokens with withdrawTokens, so nothing is locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
