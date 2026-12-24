---
id: tipz-f8300a7d-fixed-signer
format: 2
title: Tipz minting stops if its fixed signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  name: Tipz
  code: verified
  code_url: https://etherscan.io/address/0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1#code
  copies: 2
  family: 7f762f88368772215bd3c062056ef52b
  upgradeable: 'no'
  admin: '0xd142f0a480b2f9e1934a02226e54efc83c36467b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while minting is open; after that, minting needs a new contract.
evidence_level: source
checks:
- id: const
  source: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  file: Tipz.sol
  line: 23
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the mint signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  file: Tipz.sol
  lines:
  - 106
  - 107
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: mint requires the recovered signer to be the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  file: ECDSA.sol
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - justification
  - what
- id: signer
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
- id: pause
  call: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  fn: getPause()(bool)
  is: 'false'
  says: sales are not paused
  for:
  - what
- id: minted
  storage: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000015'
  says: the token counter is at 21
  for:
  - what
- id: max
  call: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  fn: totalSupply()(uint256)
  is: '3666'
  says: the supply cap is 3,666
  for:
  - what
- id: who-sends
  source: '0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1'
  file: 'Tipz.sol'
  line: 100
  has: 'function mint(address _to, string[] memory _tokensURI, uint256 _timestamp, uint8 v, bytes32 r, bytes32 s) public payable {'
  says: 'mint does not test its sender: any account can send it with the signature'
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f8300a7d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tipz NFT mints only with a signature that recovers to a constant SignerAddress (KoalaMint launchpad
    source); no setter, no ERC-1271, not a proxy; sales open, 21 of 3,666 minted. Re-rated MEDIUM -> INFORMATIONAL
    PQ-17 (migration notice: the signer must move its account to code). Candidate: who holds the signer key and
    whether minting is still used. Reader correction before the refuter: action added (keep the signer''s account
    plain while minting is open), backed by the constant-signer check; the refuter agreed with the card as corrected.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires recovered signer == constant SignerAddress (Tipz.sol:23,107), no setter, only mint calls _mint; not paused, 21 minted; signer has no code"
  claims: "af4cd0131b70f30e5d73d20b4808c83ab12d22a7cae65486112dc27e92457559"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "f4780fa12f764a038bbb41b2c1ca5ed6f2028efc71b1c5e5396bbbf671c0e6e9"
related: []
---

## What happens

The Tipz NFT mints only with a signature from one signer address fixed in the code. If that account takes real code, the signature no longer recovers it and minting stops for good. Minters can't make the key vouch; an EIP-7702 delegation still works. Sales are open: 21 of 3,666 tokens are minted.

## Evidence

- [mint](https://etherscan.io/address/0xf8300a7d6d3831bb2d4c09aab6b31aebefe2ccc1#code) requires the recovered signer to equal the constant SignerAddress.

## Reviewer notes

### Mechanism

mint (Tipz.sol, lines 100-120) checks pause, price and supply, then signatureSignerMint (line 97) recovers the signer of the buyer, token URIs, timestamp and value with OpenZeppelin ECDSA.recover, which calls ecrecover (ECDSA.sol line 157). Line 107 requires the result to equal SignerAddress, a constant (line 23). The contract has no proxy and no setter for the signer; _mint is internal and mint is its only caller in Tipz. At the block the signer address has no code and nonce 0, sales are not paused, the price is 0 and 21 tokens are minted of a cap of 3,666. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an owner path that mints without a signature: the owner functions (revealCollection, setMaxSupply, setMinPrice, setPause, burn) mint nothing (Tipz.sol lines 43-85).
- Ruled out: an ERC-1271 path for a signer with code: the source has none.
- Ruled out: the signer already having code: it has none at the block.

### Questions

- Who holds the signer key 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775 (the source names a KoalaMint launchpad), and is minting still in use? The last mint needs logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
