---
id: cirkill-94e816f5-fixed-signer
format: 2
title: Cirkill pre-sale mint stops if its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and cannot make it vouch; nothing replaces it.'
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
unfixed: third-party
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
- id: "who-sends"
  source: "0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28"
  file: "Cirkill_flat.sol"
  line: 2064
  has: "uint256 addressTokenCount = balanceOf(msg.sender);"
  says: "preSaleSafeMint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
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
  note: 're-rated: Re-settled after the lead''s correction (#2282): whose describes value.usd by its basis; this
    address holds nothing, so whose is empty and the supply read no longer backs it; the text and the other checks
    are as the earlier accepted draft; a new reviewer verdict is recorded.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleSafeMint (Cirkill_flat.sol:2049) requires verifyHash==constant signingAddress (1918), ecrecover alone (2434); signer empty, nonce 0, pre-sale on, supply 2014<9950, unpaused."
  claims: "8b21ac66d26988c5032d1fc16d3791b4dc52ff9e469a978f93b9a131a91d2d49"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale buyers hold the key's signature and lose the presale mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "ba7e17ab1b240a862cfb0cf367eb8b5651c76c0e24aa8e57cad8023a2dac8af3"
related: []
---

## What happens

Cirkill's pre-sale mint accepts only a signature from one key fixed in the code. If its account takes real code, the pre-sale mint reverts and buyers cannot make it vouch; an EIP-7702 delegation keeps working. The pre-sale is on; the public sale is open too and needs no signature.

## Evidence

- [The signing address](https://etherscan.io/address/0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28#code) is a constant in the contract.
- [The pre-sale mint](https://etherscan.io/address/0x94e816f5acd7a3754fa5515bcc5aacc6a2a71d28#code) requires that signature, checked by ecrecover alone.

## Reviewer notes

### Mechanism

const: the signing address is a constant. presale: the pre-sale mint requires the recovered address to equal it. recover: the recovery is ecrecover with no other branch. no1271: the code has no isValidSignature selector. gate, presaleon, supply, cap, unpaused and pausegate: the guards of the pre-sale path at the block. Amended text: presale buyers send the key's signature and lose the presale mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the code lacks the ERC-1271 selector, so a signer with real code is never asked.
- Ruled out: gate, presaleon, supply, cap and unpaused show the pre-sale is open at the block; the owner's mint is a separate path; publicon and safemint show the public sale open and signature-free.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
