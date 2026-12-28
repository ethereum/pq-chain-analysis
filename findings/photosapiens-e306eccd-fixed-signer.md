---
id: photosapiens-e306eccd-fixed-signer
format: 2
title: PhotoSapiens-Genesis mints need two signer keys fixed in the code
status: confirmed
severity: INFORMATIONAL
justification: 'If either key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  name: PhotoSapiens
  code: verified
  code_url: https://etherscan.io/address/0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd#code
  copies: 1
  admin: '0x05cbf75bd4749a7d5c44e2d58421c3c7dd96577c'
value:
  usd: 361
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep both signer accounts without real code (an EIP-7702 delegation keeps working) while minting continues.
evidence_level: source
checks:
- id: backend
  source: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  file: PhotoSapiens.sol
  line: 1412
  has: require(signer == _backendSignerAddress, "signature does not match");
  says: every mint needs the backend signer's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  file: PhotoSapiens.sol
  line: 1407
  has: == _whitelistSignerAddress, "not whitelisted");
  says: in the whitelist window the whitelist signer must sign
  for:
  - evidence-1
  - what
- id: imm
  source: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  file: PhotoSapiens.sol
  lines:
  - 1373
  - 1374
  has: address private immutable _backendSignerAddress;
  says: both signers are immutables
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  file: PhotoSapiens.sol
  lines:
  - 1390
  - 1391
  has: _backendSignerAddress = backendSignerAddress;
  says: set only in the constructor
  for:
  - justification
  - what
- id: wltime
  source: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  file: PhotoSapiens.sol
  line: 1453
  has: function setWhitelistTime(uint32 newWhitelistTime) external onlyAdmin {
  says: the admin can change the whitelist window
  for:
  - what
- id: bc-1
  bytecode: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  has: 7f00000000000000000000000038a86d721459d35109c0cad45e2fa0f227d2f632
  says: signer 0x38a8...f632 is an immutable in the runtime
  for:
  - action
- id: bc-2
  bytecode: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  has: 7f00000000000000000000000034463b15108b651188277b9d0a6cda6f71d8fd11
  says: signer 0x3446...fd11 is an immutable in the runtime
  for:
  - action
- id: c-1
  code: '0x38a86d721459d35109c0cad45e2fa0f227d2f632'
  is: empty
  says: no code
  for:
  - action
  - what
- id: c-2
  code: '0x34463b15108b651188277b9d0a6cda6f71d8fd11'
  is: empty
  says: no code
  for:
  - action
  - what
- id: supply
  call: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  fn: totalSupply()(uint256)
  is: '249'
  says: 249 minted
  for:
  - what
- id: cap
  source: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  file: PhotoSapiens.sol
  line: 1401
  has: require(totalSupply() < 10000, "supply cap exceeded");
  says: cap 10,000
  for:
  - what
- id: xfer-src
  source: '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  file: PhotoSapiens.sol
  lines:
  - 1463
  - 1466
  has: address payable receiver = payable(_treasuryAddress);
  says: the ETH from mints goes to the team's treasury
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd'
  is: '200000000000000000'
  says: the contract holds 0.2 ETH
  for:
  - whose
- id: "who-sends"
  source: "0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd"
  file: "PhotoSapiens.sol"
  line: 1394
  has: "function mint("
  says: "mint doesn't limit who sends it: any account can bring the signature"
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
- who: r-e306eccd, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PhotoSapiens-Genesis: every mint needs a backend signer fixed in the constructor, plus a fixed
    whitelist signer while the admin''s whitelist window is open; no setter, no ERC-1271: liveness. The admin''s
    transferBalance pays a Safe by a 2,300-gas transfer (an access-list transaction still works today; not an EIP-8151
    effect). Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both signers shown as runtime immutables by bytecode checks and codeless; mint only, the ETH goes to the treasury; INFORMATIONAL and unfixed third-party hold; all checks ok"
  claims: "e174c1d976fdab73fe4cee8cfa30e0c7e0f47aee4834d7cda5b7342a01737a81"
related: []
---

## What happens

Each PhotoSapiens-Genesis mint needs an ECDSA signature of a backend signer, and in the whitelist window one of a whitelist signer; both are fixed. If either signer account takes real code, its mint route stops. Minters cannot make it vouch; a 7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0xe306eccdc0fbdaabdd95742d44ac55c4f527dabd#code) requires ecrecover to return the immutable signer addresses.

## Reviewer notes

### Mechanism

mint (1395-1414) recovers tokenSignature with ecrecover and requires the immutable _backendSignerAddress (1411-1412); while block.timestamp is within the whitelist window it also requires the immutable _whitelistSignerAddress (1404-1407). Both are set only in the constructor (1390-1391). The admin can reset the window with setWhitelistTime (1453). Both signer addresses appear as immutables in the runtime bytecode and have no code at the block. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 route for signers with code: mint uses ecrecover only.
- Ruled out: funds locked by EIP-8151: transferBalance needs no signature; a simulated transferBalance from the admin 0x3483...ccfc already reverts at the block (treasury 0xab45...fce7 is a contract paid by 2,300-gas transfer), which is not an EIP-8151 effect.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
