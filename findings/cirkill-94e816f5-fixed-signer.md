---
id: cirkill-94e816f5-fixed-signer
format: 2
title: Cirkill pre-sale mint stops if its fixed signing key takes real code
status: candidate
severity: INFORMATIONAL
justification: The signing key is a constant that nothing can replace; if its account takes real code, no pre-sale
  signature verifies.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  name: Cirkill
  code: verified
  code_url: https://etherscan.io/address/0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x330da6bcbda450818484ed6314a5927e4d1896b4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
evidence_level: source
checks:
- id: decl
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  line: 1896
  has: contract Cirkill is ERC721
  says: the verified contract is named Cirkill
  for:
  - name
- id: name
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  line: 1896
  has: contract Cirkill
  says: the contract is declared as Cirkill
  for:
  - justification
  - what
- id: const
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  line: 1918
  has: address public constant signingAddress = 0xaAB57dedC05A3677dAC050b402F5ca52ea176156;
  says: the signing address is a constant of the code
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  line: 2049
  has: require(verifyHash(hash, v, r, s) == signingAddress, "Invalid signature");
  says: the pre-sale mint requires the recovered address to equal the constant
  for:
  - evidence-2
  - what
- id: recover
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  line: 2434
  has: return ecrecover(messageDigest, v, r, s);
  says: verification is ecrecover alone
  for:
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  lines:
  - 2033
  - 2040
  has: require(preSaleEnabled, "Pre-Sale is paused");
  says: the pre-sale mint needs supply below the cap and the pre-sale flag on, except for the owner
  for:
  - what
- id: no1271
  selector: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: sigcode
  code: '0xaab57dedc05a3677dac050b402f5ca52ea176156'
  is: empty
  says: the signing address has no code
  for:
  - what
- id: signonce
  nonce: '0xaab57dedc05a3677dac050b402f5ca52ea176156'
  is: 0
  says: the signing address has sent no transaction
  for:
  - what
- id: presaleon
  call: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  fn: preSaleEnabled()(bool)
  is: 'true'
  says: the pre-sale flag is on
  for:
  - what
- id: supply
  call: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  fn: totalSupply()(uint256)
  is: '2014'
  says: 2,014 tokens are minted
  for:
  - what
- id: cap
  call: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  fn: MAX_ELEMENTS()(uint256)
  is: '9950'
  says: the supply cap is 9,950
  for:
  - what
- id: unpaused
  call: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: pausegate
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  lines:
  - 2348
  - 2352
  has: whenNotPaused
  says: every token transfer, minting included, requires the contract not to be paused
  for:
  - what
- id: publicon
  call: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  fn: publicSaleEnabled()(bool)
  is: 'true'
  says: the public sale flag is on
  for:
  - what
- id: safemint
  source: '0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28'
  file: Cirkill_flat.sol
  line: 2073
  has: function safeMint(uint256 count) public payable saleIsOpen {
  says: safeMint takes no signature and is open while the public sale flag is on
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94e816f5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/what happens: omits that safeMint (public sale) is open now with no signature and the
    same price, so the notice should say migration only loses pre-sale access (the card was edited after this answer)'
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-settled under the gate''s rule on confirmed cards (#2224): the draft keeps the same text and
    checks; value.whose stays empty because no check shows whose money is at stake, so the card carries that as
    a question and is a candidate; the author''s, refuter''s and reviewer''s earlier verdicts on the claims stand
    (a new reviewer verdict is recorded for the candidate).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleSafeMint (Cirkill_flat.sol:2048-2049) requires ecrecover == constant signingAddress (1918); no code, nonce 0, pre-sale on, supply 2014<9950, unpaused; safeMint open unsigned."
  claims: "43e5a8246b66449672098d7ece7cec4491540e452d6d7a03668a6cae812c0d70"
related: []
---

## What happens

Cirkill's pre-sale mint accepts only a signature from one address fixed in the code. That address has no code and has sent no transaction; if it takes real code, the pre-sale mint reverts. The path runs now (pre-sale on, supply below the cap). The public sale is open too, with no signature.

## Evidence

- [The signing address](https://etherscan.io/address/0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28#code) is a constant in the contract.
- [The pre-sale mint](https://etherscan.io/address/0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28#code) requires that signature, checked by ecrecover alone.

## Reviewer notes

### Mechanism

const: the signing address is a constant. presale: the pre-sale mint requires the recovered address to equal it. recover: the recovery is ecrecover with no other branch. no1271: the code has no isValidSignature selector. gate, presaleon, supply, cap, unpaused and pausegate: the guards of the pre-sale path at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the code lacks the ERC-1271 selector, so a signer with real code is never asked.
- Ruled out: gate, presaleon, supply, cap and unpaused show the pre-sale is open at the block; the owner's mint is a separate path; publicon and safemint show the public sale open and signature-free.

### Questions

- Whose money is at stake is not established: no check shows who holds the token or relies on the contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
