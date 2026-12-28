---
id: storybits-dbce32eb-fixed-signer
format: 2
title: StoryBits mints stop if the fixed mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  name: StoryBits
  code: verified
  code_url: https://etherscan.io/address/0xdbce32eb91fdf3c63163799826b5f087d61b4456#code
  copies: 1
  upgradeable: 'no'
  admin: '0x409062a018e3355f158f0d13df222e161df92d79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code, or deploy a new contract with another signer before it
  moves.
evidence_level: source
checks:
- id: recover
  source: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  file: StoryBits.sol
  line: 1256
  has: address signer = ecrecover(hash, v, r, s);
  says: safeMint recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  file: StoryBits.sol
  line: 1257
  has: require(signer == 0x005199627E4aea0Ba8c85c2D182fE8852bcFEdEF);
  says: the signer must equal a constant address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: server
  source: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  file: StoryBits.sol
  line: 1247
  has: Server signs timestampMsg
  says: the team's server holds the signing key
  for:
  - action
  - what
- id: price
  source: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  file: StoryBits.sol
  line: 1230
  has: uint256 public constant price = 10000000000000000;
  says: each token costs 0.01 ETH
  for:
  - what
- id: active
  call: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  fn: saleIsActive()(bool)
  is: 'true'
  says: the sale is open at the block
  for:
  - what
- id: minted
  call: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  fn: tokensMinted()(uint256)
  is: '20'
  says: 20 tokens are minted
  for:
  - what
- id: max
  call: '0xdbce32eb91fdf3c63163799826b5f087d61b4456'
  fn: maxNfts()(uint256)
  is: '50000'
  says: the cap is 50,000
  for:
  - what
- id: signer7702
  code: '0x005199627e4aea0ba8c85c2d182fe8852bcfedef'
  is: delegation
  target: '0xafab751f0257cff58785c4fb3d819ec4a8da9410'
  says: the signer's account holds an EIP-7702 delegation, not real code
  for:
  - what
- id: "who-sends"
  source: "0xdbce32eb91fdf3c63163799826b5f087d61b4456"
  file: "StoryBits.sol"
  line: 1262
  has: "_safeMint(msg.sender, tokensMinted);"
  says: "safeMint acts for its sender: buyers send it with the signature"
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
- who: r-dbce32eb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StoryBits (verified): safeMint, the only mint, checks a constant signer with ecrecover (all gas,
    no setter, no ERC-1271); signatures expire after 600 seconds; the sale is open (20 of 50,000). The signer holds
    an EIP-7702 delegation, which still recovers. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds 0 ETH, the
    owner withdraws without a signature. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint (StoryBits.sol:1249-1265), the only mint path, requires ecrecover to return a constant signer (1257); no setter exists; node confirms sale active, 20/50000, signer 7702-delegated"
  claims: "0306671c322eaccf9f539af90515ff9f8b3701888b6bfaae6a442c36fa1dd116"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "53130d7e7c974239b8b851204d6eeefab12e3988a83a4d9ddc57ac5202775866"
related: []
---

## What happens

StoryBits sells word NFTs for 0.01 ETH each; every mint needs a timestamp signed by one server key in the code. The sale is open, with 20 of 50,000 minted. If the key's account takes real code, minting stops for good and buyers can't make it vouch; its EIP-7702 delegation keeps working.

## Evidence

- [safeMint](https://repo.sourcify.dev/contracts/full_match/1/0xdbce32eb91fdf3c63163799826b5f087d61b4456/) recovers the signer with ecrecover and requires it to equal a constant address.

## Reviewer notes

### Mechanism

safeMint (StoryBits.sol 1249-1265) requires saleIsActive, the supply cap and 0.01 ETH per token, then recovers the signer of keccak256(timestampMsg) with ecrecover (line 1256) and requires it to equal the constant 0x005199627E4aea0Ba8c85c2D182fE8852bcFEdEF (line 1257). No function sets the signer. ecrecover is called through Solidity's built-in, which forwards all remaining gas. At the block the sale is active, 20 of 50,000 tokens are minted, and the signer holds an EIP-7702 delegation (nonce 4). Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the built-in ecrecover forwards all gas (line 1256), so this is not a fixed-gas issue.
- Ruled out: a setter for the signer: the contract's functions (lines 1238-1318) are withdraw, flipSaleState, safeMint and tokenURI; none changes it.
- Ruled out: locked funds: the contract holds 0 ETH at the block, and withdraw is owner-only and needs no signature (lines 1238-1241).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
