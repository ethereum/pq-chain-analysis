---
id: onionmeta-ae71193d-fixed-signer
format: 2
title: 'OnionMeta: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the sale or auction mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  name: OnionMeta
  code: verified
  code_url: https://etherscan.io/address/0xae71193d1e914eea9a3164b5f52a19c86949ff50#code
  copies: 1
  upgradeable: 'no'
  admin: '0x698600e210080ee44b68dbf230ea22cbdf458211'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  file: contracts/OnionMeta_gasSafer.sol
  line: 157
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  file: contracts/OnionMeta_gasSafer.sol
  line: 39
  has: address private _signerAddress = 0x6a389354957955Bef004222B3dBF4FAb40Ace650;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6a389354957955bef004222b3dbf4fab40ace650'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  file: 'contracts/OnionMeta_gasSafer.sol'
  line: 164
  has: 'require(_isSaleActive, "Sale must be active to mint OnionMetas");'
  says: 'mintOnionMeta, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  fn: '_isSaleActive()(bool)'
  is: false
  says: 'At the block _isSaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  file: 'contracts/OnionMeta_gasSafer.sol'
  lines:
  - 52
  - 53
  has: 'function flipSaleActive() public onlyOwner {'
  says: 'The owner can turn them on with flipSaleActive'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  fn: 'owner()(address)'
  is: '0x698600e210080ee44b68dbf230ea22cbdf458211'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: auction-state
  call: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  fn: '_isAuctionActive()(bool)'
  is: false
  says: 'auctionMintOnionMeta, the other signed entry, needs the auction, which is off too'
  for:
  - what
  - evidence-2
  - notes
- id: auction-setter
  source: '0xae71193d1e914eea9a3164b5f52a19c86949ff50'
  file: 'contracts/OnionMeta_gasSafer.sol'
  lines:
  - 56
  - 57
  has: 'function flipAuctionActive() public onlyOwner {'
  says: 'The owner can turn the auction on'
  for:
  - what
  - evidence-2
  - notes
- id: "who-sends"
  source: "0xae71193d1e914eea9a3164b5f52a19c86949ff50"
  file: "contracts/OnionMeta_gasSafer.sol"
  line: 172
  has: "_mintOnionMeta(tokenQuantity, msg.sender);"
  says: "mintOnionMeta acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: signer-slot
  storage: "0xae71193d1e914eea9a3164b5f52a19c86949ff50"
  slot: "0x15"
  is: "0x0000000000000000000000006a389354957955bef004222b3dbf4fab40ace650"
  says: "the stored signer is 0x6a38...e650"
  for: [what, justification, notes, evidence-3]
- id: owner-code
  code: '0x698600e210080ee44b68dbf230ea22cbdf458211'
  is: empty
  says: 'the owner has no code'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x698600e210080ee44b68dbf230ea22cbdf458211'
  min: 1
  says: 'the owner is an account that sends transactions'
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(_isSaleActive, \"Sale must be active to mint OnionMetas\");') that fails at the block ( fn: '_isSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function flipSaleActive() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f03ec432fafa4fdbab0fbca787e3318cff6356dfa99d3437ed4a47c35338b961"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OnionMeta_gasSafer.sol:39 sets signer, slot 0x15 holds it; sale and auction mints recover it (line 157); both off, owner (nonce 81) can flip; signer has no code; no 1271 path"
  claims: "38150e30883723248e22f5301e83d1502c192eba297bd45ed5b9dd67a43db5c8"
related: []
---

## What happens

OnionMeta checks the signer's ECDSA signature for sale and auction mints, but the sale and the auction are off. The owner can turn them on; then a signer that takes real code breaks sale and auction mints. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0xae71193d1e914eea9a3164b5f52a19c86949ff50#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0xae71193d1e914eea9a3164b5f52a19c86949ff50#code) and nothing rewrites it; the sale and the auction are off, and the owner can turn them on.
- The signer kept in the contract is [0x6a38…e650](https://etherscan.io/address/0x6a389354957955bef004222b3dbf4fab40ace650), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/OnionMeta_gasSafer.sol, line 156) recovers a signer on line 157 and tests it on line 157 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 39 of contracts/OnionMeta_gasSafer.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers need the key's signature and lose the sale or auction mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _isSaleActive() is false, so mintOnionMeta, the signed entry, reverts at line 164. The owner, an account without code that has sent transactions, can turn them on with flipSaleActive (line 52); the path is not closed for good. auctionMintOnionMeta, the other signed entry, needs _isAuctionActive (line 180), which is false; flipAuctionActive (line 56) turns it on.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-29: screened for a reader: a check ties the signer to the contract (#209).
