---
id: womland-fd83de40-rotate-signer-before-migrating
format: 2
title: 'WomLand: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed presale is off and supply is full. If the owner reopens it, a signer with code breaks it; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  name: WomLand
  code: verified
  code_url: https://etherscan.io/address/0xfd83de405618a5c3ff9939779c17ff680240d0a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcd3a1a00b031ca23b91a54b6dea0e69bcdc13df4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: WomLand.sol
  line: 2143
  has: address recoveredAddress = ethSignedMessageHash.recover(signature);
  says: verifyCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: WomLand.sol
  line: 2144
  has: require(recoveredAddress == signerAddress, "Bad signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: WomLand.sol
  line: 2112
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  fn: signerAddress()(address)
  is: '0x4e99031f4c39cd1ae173bc32e397de77ac6d6395'
  says: The signer it keeps in storage is 0x4e99031f4c39cd1ae173bc32e397de77ac6d6395 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4e99031f4c39cd1ae173bc32e397de77ac6d6395'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: public-branch
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: 'WomLand.sol'
  line: 2068
  has: 'if (!publicMint) {'
  says: 'mint checks the signature only while publicMint is false'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: public-on
  call: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  fn: 'publicMint()(bool)'
  is: 'true'
  says: 'publicMint is true at the block, so mint takes the unsigned branch'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-check
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: 'WomLand.sol'
  line: 2066
  has: 'require(supply + quantity <= maxSupply, "Max NFT limit exceeded");'
  says: 'every mint must fit within maxSupply'
  for:
  - what
  - evidence-1
  - notes
- id: supply-now
  call: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  fn: 'totalSupply()(uint256)'
  is: 1000
  says: '1000 tokens exist at the block'
  for:
  - what
  - evidence-3
  - notes
- id: supply-max
  call: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  fn: 'maxSupply()(uint256)'
  is: 1000
  says: 'maxSupply is 1000 at the block'
  for:
  - what
  - evidence-3
  - notes
- id: public-setter
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: 'WomLand.sol'
  lines:
  - 2120
  - 2121
  has: 'function setPublicMint(bool _state) public onlyOwner { publicMint = _state;'
  says: 'The owner can turn publicMint off'
  for:
  - what
  - evidence-2
  - notes
- id: burn
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: 'WomLand.sol'
  lines:
  - 2100
  - 2101
  has: 'function burn(uint256 tokenId) public onlyOwner { super._burn(tokenId);'
  says: 'The owner can burn a token'
  for:
  - what
  - evidence-2
  - notes
- id: burn-supply
  source: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  file: 'WomLand.sol'
  line: 866
  has: 'return _currentIndex - _burnCounter - _startTokenId();'
  says: 'totalSupply drops by each burned token'
  for:
  - what
  - notes
- id: owner
  call: '0xfd83de405618a5c3ff9939779c17ff680240d0a8'
  fn: 'owner()(address)'
  is: '0xcd3a1a00b031ca23b91a54b6dea0e69bcdc13df4'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0xcd3a1a00b031ca23b91a54b6dea0e69bcdc13df4'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0xcd3a1a00b031ca23b91a54b6dea0e69bcdc13df4'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint on and supply full; owner EOA can setPublicMint(false) and burn to free supply, reopening the signed branch; setSignerAddress replaces signer"
  claims: "20a1e73a139b8a2aac492f9a742ff00a2944c0c9f2ce35ebfa0e55235f5d1c51"
related: []
---

## What happens

WomLand's signed presale is dormant: publicMint is on and all 1000 tokens exist. The owner can turn publicMint off and burn tokens to free supply; then presale mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xfd83de405618a5c3ff9939779c17ff680240d0a8#code) checks the signature only while publicMint is false, and every mint must fit within maxSupply.
- [setPublicMint and burn](https://etherscan.io/address/0xfd83de405618a5c3ff9939779c17ff680240d0a8#code) turn the public mint off and free supply; only the owner can call them, and setSignerAddress replaces the signer.
- publicMint is on and 1000 of 1000 tokens exist; the owner is [0xcd3a…3df4](https://etherscan.io/address/0xcd3a1a00b031ca23b91a54b6dea0e69bcdc13df4), an account without code.

## Reviewer notes

### Mechanism

verifyCoupon (WomLand.sol, line 2132) recovers a signer on line 2143 and tests it on line 2144 against the signer it keeps in storage (signerAddress() returns 0x4e99031f4c39cd1ae173bc32e397de77ac6d6395). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (WomLand.sol, line 2112) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicMint is true (mint, line 2068, signs only while it is false) and totalSupply equals maxSupply, 1000 (line 2066). The owner, an account without code that has sent transactions, can call setPublicMint (line 2120) and burn (line 2100), which lowers totalSupply; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states publicMint on with all 1000 tokens minted, and the owner's setPublicMint and burn that reopen the presale; migration notice and rating stand.
