---
id: amazingpandaverse-caa46139-fixed-signer
format: 2
title: Presale signer's account must stay free of real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  name: AmazingPandaverse
  code: verified
  code_url: https://etherscan.io/address/0xcaa46139e25dc7bd8c7effb21f0454d5e179add5#code
  copies: 1
  admin: '0xdb64700694f70c80c1149c2c53869517c72af20a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the whitelist signer's account free of real code.
evidence_level: source
checks:
- id: name
  source: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  file: AmazingPandaverse.sol
  line: 13
  has: contract AmazingPandaverse is
  says: the contract is named AmazingPandaverse
  for:
  - name
- id: fn
  source: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  file: AmazingPandaverse.sol
  line: 111
  has: function buyPresale(
  says: the presale mint function header
  for:
  - evidence-1
- id: recover
  source: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  file: AmazingPandaverse.sol
  lines:
  - 135
  - 138
  has: signer == whitelistSigner
  says: the recovered address is compared with the stored whitelist signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: decl
  source: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  file: AmazingPandaverse.sol
  line: 46
  has: address whitelistSigner = 0xDf174521DfF3677F8d19F1279F778a1F794c6B2c;
  says: the whitelist signer is set at its declaration
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot
  storage: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  slot: '0x0d'
  is: '0x000000000000000000000000df174521dff3677f8d19f1279f778a1f794c6b2c'
  says: storage slot 13 holds the signer address
  for:
  - what
- id: signer-code
  code: '0xdf174521dff3677f8d19f1279f778a1f794c6b2c'
  is: empty
  says: the signer address has no code
  for:
  - what
- id: flag
  call: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  fn: presaleActive()(bool)
  args: []
  is: false
  says: the presale flag reads false
  for:
  - justification
  - what
- id: setsale
  source: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  file: AmazingPandaverse.sol
  line: 231
  has: function setSaleInfo(bool presaleActive_, uint256 publicPrice_) public onlyOwner {
  says: setSaleInfo sets the presale flag and is owner-only
  for:
  - what
- id: owner
  call: '0xcaa46139e25dc7bd8c7effb21f0454d5e179add5'
  fn: owner()(address)
  args: []
  is: '0xdb64700694f70c80c1149c2c53869517c72af20a'
  says: the owner address
  for:
  - what
- id: owner-code
  code: '0xdb64700694f70c80c1149c2c53869517c72af20a'
  is: empty
  says: the owner address has no code
  for:
  - what
- id: "who-sends"
  source: "0xcaa46139e25dc7bd8c7effb21f0454d5e179add5"
  file: "AmazingPandaverse.sol"
  line: 134
  has: "bytes32 digest = keccak256(abi.encodePacked(TYPEHASH, msg.sender, approvedLimit));"
  says: "buyPresale acts for its sender: presale buyers send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xcaa46139, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Presale signatures are checked with ECDSA against a signer set at its declaration;
    the presale flag reads false.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyPresale recovers via ECDSA and requires signer == whitelistSigner (AmazingPandaverse.sol:135-138), fixed at line 46; signer has no code; presaleActive() reads false, setSaleInfo is onlyOwner."
  claims: "0e694ca6d8bc54329d1ad39aa55c1c4d779ed2ee2d74bd08d0fb8b97af2f9bf0"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyPresale compares ecrecover to fixed whitelistSigner (lines 46, 137), no setter; presale inactive but owner can reopen (setSaleInfo onlyOwner); signer has no code; buyers lose, unfixed third-party"
  claims: "052163672ccdd45c1705e995072ab6da26ca4b575f292a9c306106e6a23ddccf"
related: []
---

## What happens

The presale mint needs an ECDSA signature from one signer set in the code, with no setter. If its account takes real code, presale mints fail and presale buyers can't make it vouch; an EIP-7702 delegation keeps working. The presale is off; the owner can open it.

## Evidence

- [buyPresale](https://etherscan.io/address/0xcaa46139e25dc7bd8c7effb21f0454d5e179add5#code) compares the recovered address with the whitelist signer.
- [The signer](https://etherscan.io/address/0xcaa46139e25dc7bd8c7effb21f0454d5e179add5#code) is declared with a fixed address.

## Reviewer notes

### Mechanism

recover and fn show the presale function recovering a signer and comparing it to the stored signer; decl shows where the signer is set and slot reads it from storage; signer-code and signer-nonce read that address. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The setter question is not claimed: decl shows only where the signer is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
