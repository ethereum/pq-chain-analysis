---
id: apeacebananaholder-7c996c34-fixed-signer
format: 2
title: Apeace Banana Holder mint stops if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c996c3446e90b0c0f46ab5470d7f955e2941d27'
  name: ApeaceBananaHolder
  code: verified
  code_url: https://etherscan.io/address/0x7c996c3446e90b0c0f46ab5470d7f955e2941d27#code
  copies: 22
  family: 69c378a4d436fa8df1963d30163b9d90
  upgradeable: 'no'
  admin: '0x5b6e371abb24525800d579ed8e6a4217dd77fa55'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer account free of real code while mints are wanted, or deploy a new collection with a
  replaceable signer.
evidence_level: source
checks:
- id: const
  source: '0x7c996c3446e90b0c0f46ab5470d7f955e2941d27'
  file: ApeaceBananaHolder.sol
  line: 23
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x7c996c3446e90b0c0f46ab5470d7f955e2941d27'
  file: ApeaceBananaHolder.sol
  line: 107
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: mint requires the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: minted
  storage: '0x7c996c3446e90b0c0f46ab5470d7f955e2941d27'
  slot: '0x7'
  is: '0x000000000000000000000000000000000000000000000000000000000000000a'
  says: 10 tokens are minted
  for:
  - what
- id: max
  call: '0x7c996c3446e90b0c0f46ab5470d7f955e2941d27'
  fn: totalSupply()(uint256)
  is: '100'
  says: the cap is 100
  for:
  - what
- id: pause
  call: '0x7c996c3446e90b0c0f46ab5470d7f955e2941d27'
  fn: getPause()(bool)
  is: 'false'
  says: sales are not paused
  for:
  - what
- id: signer-eoa
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signer has no code today
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c996c3446e90b0c0f46ab5470d7f955e2941d27'
  is: '0'
  says: the contract holds no ETH
  for:
  - whose
- id: "who-sends"
  source: "0x7c996c3446e90b0c0f46ab5470d7f955e2941d27"
  file: "ApeaceBananaHolder.sol"
  line: 100
  has: "function mint(address _to, string[] memory _tokensURI, uint256 _timestamp, uint8 v, bytes32 r, bytes32 s) public payable {"
  says: "mint does not test its sender: any account can send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB56a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified NFT: mint(), the only path to _mint, needs a signature from a constant SignerAddress
    with no setter; the sale is live (10 of 100) and unpaused; proceeds are forwarded at mint, so nothing is held:
    a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "7424c24695983ef985a4e0135b97172ae7bf2f0ec90c7cef4e122ccfc27ce417"
related: []
---

## What happens

mint is the only way to mint, and it needs an ECDSA signature by a signer fixed in the code; 10 of 100 tokens are minted and sales are open. Once that signer takes real code, no token can be minted. Minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x7c996c3446e90b0c0f46ab5470d7f955e2941d27#code) requires the recovered address to equal the constant SignerAddress.

## Reviewer notes

### Mechanism

mint (ApeaceBananaHolder.sol 100-120) checks pause, price and supply, recovers a signature over the buyer, token URIs, timestamp and value (line 97), and requires it to equal the constant SignerAddress (lines 23, 107). Proceeds are sent out at mint time. No other function mints; the owner functions set price, cap, pause and URI only. The token counter (slot 7) is 10 and maxSupply (slot 10) 100. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path: the recovered address is only compared with the constant (line 107).
- Ruled out: locked funds: the contract holds 0 ETH; proceeds leave at mint time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
