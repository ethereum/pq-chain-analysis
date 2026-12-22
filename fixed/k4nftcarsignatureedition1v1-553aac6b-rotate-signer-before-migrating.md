---
id: k4nftcarsignatureedition1v1-553aac6b-rotate-signer-before-migrating
format: 2
title: Mint signatures stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x553aac6bfdacbc46e08fecc5989ec20a04f3a185'
  name: K4NftCarSignatureEdition1V1
  code: verified
  code_url: https://etherscan.io/address/0xca8ecdcd7c16251c9d09031799fc3c5d6504273a#code
  proxy_of: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  copies: 2
  family: 4ecadfec52d66bb183ba44eedf8742f1
  upgradeable: 'yes'
  admin: '0xfc17aea41af55984366b26f606a04750dafe0bf1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key before the owner's account moves to real code.
evidence_level: source
checks:
- id: cname
  source: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  file: contracts/K4Rally_Edition1_V1.sol
  line: 15
  has: contract K4NftCarSignatureEdition1V1 is
  says: the contract's declaration
  for:
  - name
- id: implslot
  storage: '0x553aac6bfdacbc46e08fecc5989ec20a04f3a185'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  says: the address runs the implementation's code
  for:
  - proxy_of
  - upgradeable
- id: adminslot
  storage: '0x553aac6bfdacbc46e08fecc5989ec20a04f3a185'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000fc17aea41af55984366b26f606a04750dafe0bf1'
  says: the proxy admin slot
  for:
  - admin
  - upgradeable
- id: ethmint
  source: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  file: contracts/K4Rally_Edition1_V1.sol
  lines:
  - 66
  - 71
  has: recoverSigner(hash, signature) == owner()
  says: the ether mint requires the sale flag and a signature recovering to the owner
  for:
  - evidence-1
  - what
- id: tokmint
  source: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  file: contracts/K4Rally_Edition1_V1.sol
  lines:
  - 108
  - 111
  has: recoverSigner(hash, signature) == owner()
  says: the token mint requires the same
  for:
  - what
- id: rec
  source: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  file: contracts/K4Rally_Edition1_V1.sol
  lines:
  - 147
  - 156
  has: ECDSAUpgradeable.recover(messageDigest, signature)
  says: the whole signature helper recovers with ECDSA
  for:
  - justification
  - what
- id: xfer
  source: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 74
  - 76
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: only the owner can transfer ownership
  for:
  - action
  - justification
- id: own
  source: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 48
  - 50
  has: function owner() public view virtual returns (address)
  says: owner() returns the stored owner
  for:
  - justification
- id: owner
  call: '0x553aac6bfdacbc46e08fecc5989ec20a04f3a185'
  fn: owner()(address)
  is: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  says: the owner today
  for:
  - action
  - what
- id: ownercode
  code: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  is: empty
  says: the owner account holds no code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
  min: 3667
  says: the owner account has sent transactions
  for:
  - what
- id: sale
  call: '0x553aac6bfdacbc46e08fecc5989ec20a04f3a185'
  fn: isSaleActive()(bool)
  is: true
  says: the sale flag reads true
  for:
  - what
- id: supply
  call: '0x553aac6bfdacbc46e08fecc5989ec20a04f3a185'
  fn: nftTotalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: ethfn
  source: '0xca8ecdcd7c16251c9d09031799fc3c5d6504273a'
  file: contracts/K4Rally_Edition1_V1.sol
  line: 59
  has: function safeMintUsingEther(
  says: the ether mint function's declaration
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x553aac6b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: names safeMintUsingEther (and what-1 implies safeMintUsingToken) but no check has
    contains the function name; add a source check on the declaration (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: both mint functions need a signature that recovers to owner(); the refuter''s
    one wording objection (a function named on the card with no check on its declaration) was fixed by the author
    after that answer, so no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both mints require recoverSigner(...)==owner() (K4Rally_Edition1_V1.sol:66-71,108-111); helper is ECDSA only (147-156); owner EOA read, transferOwnership onlyOwner; sale/supply values read."
  claims: "5b980fde97e808b00521e0a73703bcb7d05e98ce5cacc5411b0d9229065d666f"
related: []
---

## What happens

Minting with ether or tokens needs a signature that recovers to the contract's owner with ECDSA. The owner is an ordinary account today; if it moves to real code its signatures stop working. The sale flag reads true and total supply reads 0.

## Evidence

- [safeMintUsingEther](https://etherscan.io/address/0xca8ecdcd7c16251c9d09031799fc3c5d6504273a#code) requires the sale flag and a signature recovering to the owner.

## Reviewer notes

### Mechanism

ethmint and tokmint require the recovered address to equal owner(); rec shows the recovery; xfer shows the owner-only setter; owner, ownercode and ownernonce read the owner now.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The sale flag (sale) and total supply (supply) are read values only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
