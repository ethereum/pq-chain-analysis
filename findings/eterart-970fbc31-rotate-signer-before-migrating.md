---
id: eterart-970fbc31-rotate-signer-before-migrating
format: 2
title: EterArt signed mint fails once the issuer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the issuer's account takes real code; the issuer can replace the key with changeIssuer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  name: EterArt
  code: verified
  code_url: https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call changeIssuer with a new key before the issuer account takes real code.
evidence_level: source
checks:
- id: sign-decl
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 315
  has: function mint(
  says: the signed mint takes a signature and a price
  for:
  - what
- id: recover
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 328
  has: require(ecrecover(keccak256(
  says: the signed mint recovers the signature with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 328
  has: v, r, s) == _issuer);
  says: the recovered address must equal the stored issuer
  for:
  - evidence-1
  - justification
  - what
- id: issuer-decl
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 65
  has: address public _issuer;
  says: the issuer is stored in contract state
  for:
  - evidence-1
  - what
- id: rotate-decl
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 212
  has: function changeIssuer(address _to) public
  says: changeIssuer changes the stored issuer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-guard
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 213
  has: require(msg.sender == _issuer);
  says: only the current issuer can call changeIssuer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-set
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 214
  has: _issuer = _to;
  says: changeIssuer writes the new issuer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-decl
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 306
  has: function mint(uint _tokenId, address _to) public
  says: a second mint takes a token id and recipient with no signature
  for:
  - evidence-3
  - what
- id: direct-guard
  source: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  file: EterArt.sol
  line: 307
  has: require(msg.sender == _issuer);
  says: the direct mint requires the caller to be the issuer
  for:
  - evidence-3
  - what
- id: issuer
  call: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  fn: issuer()(address)
  is: '0x19c6cda3d71bb9fdae267753e048dec7e4195756'
  says: the stored issuer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: issuer-code
  code: '0x19c6cda3d71bb9fdae267753e048dec7e4195756'
  is: empty
  says: the issuer account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: issuer-nonce
  nonce: '0x19c6cda3d71bb9fdae267753e048dec7e4195756'
  is: 44
  says: the issuer account has sent 44 transactions
  for:
  - action
  - evidence-2
  - justification
- id: total-supply
  call: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  fn: totalSupply()(uint256)
  is: 97
  says: 97 tokens exist, so the contract is in use
  for:
  - notes
- id: code-here
  code: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  is: contract
  bytes: 5101
  says: this address runs the contract code itself, not a proxy
  for:
  - notes
- id: no-1271
  bytecode: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x970fbc3126e19dc57f6649133436c2def00051a8'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy isValidSignature selector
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
- who: r-970fbc31-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EterArt 0x970fbc31: the signed mint (EterArt.sol 315-331) hashes length, hex token id and hex price
    with the eth_sign prefix and requires ecrecover(keccak256(...), v, r, s) == _issuer (328); _issuer is storage
    (65), set to the deployer in the constructor (83-85); changeIssuer (212-215) requires msg.sender == _issuer
    and writes _issuer = _to, so the issuer rotates the key. The other mint (306-310) requires msg.sender == _issuer.
    At the block issuer() is an EOA with no code and nonce 44, totalSupply is 97, and the contract holds 0 ETH.
    No ERC-1271 selector; ecrecover forwards all gas. PQ-17 INFORMATIONAL migration notice: the issuer rotates via
    changeIssuer before its account takes real code. Refuter agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the signed mint (EterArt.sol 315-331) requires ecrecover(...) == _issuer (328); _issuer is storage (65), set to the deployer in the constructor (83-85), and changeIssuer (212-215) requires msg.sender == _issuer and writes _issuer = _to; the other mint (306-310) requires msg.sender == _issuer. issuer() 0x... has no code and nonce 44; no ERC-1271 selector; totalSupply 97. Pattern PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "8477493d0cb6d8f526ad48206e1fa873fae1e7405fba647b99e1e4df8c3ee482"
related: []
---

## What happens

The signed mint requires ecrecover of its signature to equal the stored issuer. The issuer can also mint directly with mint(uint _tokenId, address _to). The issuer has no code; if its account takes real code without calling changeIssuer, the signed mint stops accepting signatures.

## Evidence

- The [verified source](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) recovers the mint signature with ecrecover and compares it with _issuer.
- [changeIssuer](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) sets _issuer when the issuer calls; the issuer has no code and has sent 44 transactions.
- [mint(uint _tokenId, address _to)](https://etherscan.io/address/0x970fbc3126e19dc57f6649133436c2def00051a8#code) is a second way to mint, open only to the issuer.

## Reviewer notes

### Mechanism

The signed mint (EterArt.sol lines 315-331) hashes length, the hex token id and the hex price with the eth_sign prefix and requires ecrecover(keccak256(...), v, r, s) == _issuer (line 328). _issuer is storage (line 65), set to the deployer in the constructor (lines 83-85). changeIssuer (lines 212-215) requires msg.sender == _issuer and writes _issuer = _to, so the issuer can rotate the key. The other mint (lines 306-310) requires msg.sender == _issuer and takes no signature. At block 26,438,999 issuer() is 0x19c6cda3d71bb9fdae267753e048dec7e4195756, an account with no code and nonce 44, so the signed path is live. Under EIP-8151 ecrecover returns empty output when the recovered account has real code, so once the issuer's account takes real code no signature recovers to _issuer and the signed mint fails until changeIssuer is called; an EIP-7702 delegation still recovers. No ERC-1271 path exists in the source or the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: the source compares ecrecover directly with _issuer (line 328), and the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: The path is live, not closed: _issuer is set to a non-zero account with no code and nonce 44, and changeIssuer is guarded only by msg.sender == _issuer.
- Ruled out: This address is the deployed contract itself, not an unused implementation: it holds 5,101 bytes of contract code (no proxy), and totalSupply() is 97 at the block.
- Ruled out: No fixed gas amount on the recovery: the source calls ecrecover directly with no assembly gas cap, so no fixed-gas issue is claimed.
- Ruled out: No replay or sender gas limit lead: the dossier's scan and use tables are empty for this address.
- Ruled out: EIP-8151 still recovers an account holding an EIP-7702 delegation; only real code stops the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
