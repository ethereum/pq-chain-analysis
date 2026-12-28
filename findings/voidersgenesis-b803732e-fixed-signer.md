---
id: voidersgenesis-b803732e-fixed-signer
format: 2
title: Voiders Genesis presale stops if its fixed whitelist key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  name: VoidersGenesis
  code: verified
  code_url: https://etherscan.io/address/0xb803732e69b5f1e10344514df9fb51d01d920e17#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7871c92a3ae64ce419a6acaa062af3e5693d0298'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Reopen the presale only while the whitelist checker key has no real code; ownerMintForSell needs no signature.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  file: contracts/VoidersGenesis.sol
  lines:
  - 67
  - 73
  has: .recover(signature) == whitelistChecker,
  says: presaleMint recovers the buyer's signature with ECDSA and requires the whitelist checker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  file: contracts/VoidersGenesis.sol
  line: 20
  has: address public immutable whitelistChecker;
  says: the whitelist checker is an immutable, fixed in the code
  for:
  - evidence-1
  - justification
  - what
- id: checker
  call: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  fn: whitelistChecker()(address)
  is: '0x91e286f402dfdf70eef593b493552ace6e8186b8'
  says: the whitelist checker key at the block
  for:
  - what
- id: checkercode
  code: '0x91e286f402dfdf70eef593b493552ace6e8186b8'
  is: empty
  says: the whitelist checker has no code at the block
  for:
  - what
- id: endtime
  call: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  fn: presaleEndTime()(uint128)
  is: '1668967200'
  says: the presale window ended on 2022-11-20
  for:
  - what
- id: supply
  call: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  fn: totalSupply()(uint256)
  is: '53'
  says: 53 tokens exist at the block
  for:
  - what
- id: ctormint
  source: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  file: contracts/VoidersGenesis.sol
  line: 54
  has: _mintTo(_management, 53);
  says: the constructor mints 53 tokens to management, so no presale mint succeeded
  for:
  - what
- id: reopen
  source: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  file: contracts/VoidersGenesis.sol
  lines:
  - 91
  - 98
  has: function changePresaleTime(uint128 _newStartTime, uint128 _newEndTime) external onlyOwner {
  says: the owner can set a new presale window in the future
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  fn: owner()(address)
  is: '0x7871c92a3ae64ce419a6acaa062af3e5693d0298'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: ownerlive
  nonce: '0x7871c92a3ae64ce419a6acaa062af3e5693d0298'
  min: 1
  says: the owner is an account that has sent transactions
  for:
  - what
- id: ownermint
  source: '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  file: contracts/VoidersGenesis.sol
  lines:
  - 156
  - 163
  has: function ownerMintForSell() external onlyOwner {
  says: the owner mints the remaining supply after the presale without a signature
  for:
  - action
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb803732e69b5f1e10344514df9fb51d01d920e17'
  is: '0'
  says: the contract holds no ETH
  for:
  - justification
- id: "who-sends"
  source: "0xb803732e69b5f1e10344514df9fb51d01d920e17"
  file: "contracts/VoidersGenesis.sol"
  line: 85
  has: "_mintTo(msg.sender, 1);"
  says: "presaleMint acts for its sender: presale buyers send it with the signature"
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
- who: r-b803732e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: presale mints need the immutable whitelist key; nothing is locked, the contract
    holds no ETH.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint requires recover(signature) == immutable whitelistChecker (lines 67-73, 20); window ended 2022-11-20, changePresaleTime is onlyOwner, owner live"
  claims: "76e03c882b7147146d02558dec6c41a146e210f92bb204fb3be1524f3bc85175"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; presale mint pays 0.25 ETH in the same call, the contract holds 0 ETH, the owner can reopen the window or mint unsigned; buyers cannot make the key vouch."
  claims: "d20ad863dde84489e6c65c613dcde49b23e4fad41bc31c33d8d49f4cc25b0207"
related: []
---

## What happens

This NFT sells presale mints only to buyers signed for by one whitelist key, fixed in the code. The presale closed in November 2022 with only the 53 founding tokens minted; the owner can reopen it. If that key's account takes real code, presale mints fail. Presale buyers cannot make it vouch.

## Evidence

- [presaleMint](https://etherscan.io/address/0xb803732e69b5f1e10344514df9fb51d01d920e17#code) recovers the signature and requires it to equal the immutable whitelistChecker.
- [changePresaleTime](https://etherscan.io/address/0xb803732e69b5f1e10344514df9fb51d01d920e17#code) lets the owner set a new presale window.

## Reviewer notes

### Mechanism

presaleMint (VoidersGenesis.sol, lines 67-86) hashes msg.sender, recovers the signature with OpenZeppelin ECDSA (ecrecover with all gas) and requires the result to equal whitelistChecker, an immutable set in the constructor (lines 20, 51) with no setter. It then requires the presale window, one mint per address and 0.25 ETH. The window ended 2022-11-20 (presaleEndTime 1668967200); totalSupply is 53, the constructor mint, so no presale mint has succeeded. changePresaleTime (lines 91-98, onlyOwner) sets a new future window; the owner is an EOA with nonce 4. ownerMintForSell (lines 156-163) mints the rest to the owner after the presale with no signature, and ownerWithdrawETH sends the balance (0 ETH) to the owner. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: presaleMint has none (lines 67-73).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: path closed for good: supply is 53 of 888 and the owner (EOA, nonce 4) can reopen the window, so the path can open again.
- Ruled out: locked funds: the contract holds 0 ETH and the owner paths (ownerMintForSell, ownerWithdrawETH) need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
