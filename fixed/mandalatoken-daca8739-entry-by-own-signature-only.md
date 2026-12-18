---
id: mandalatoken-daca8739-entry-by-own-signature-only
format: 2
title: Mandala NFTs cannot be minted for accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an address moves to real code before its mandala is minted; held tokens and burns
  are unaffected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985'
  name: MandalaToken
  code: verified
  code_url: https://etherscan.io/address/0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 24378
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Mint your address's mandala before moving that account to real code; the contract has no upgrade path.
evidence_level: source
checks:
- id: recover
  source: '0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985'
  file: src/MandalaToken.sol
  lines:
  - 118
  - 120
  has: _mint(uint256(signer), to);
  says: mint recovers the signer with ECDSA and uses it as the token id
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintonce
  source: '0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985'
  file: src/ERC721Base.sol
  line: 235
  has: require(data == 0, "ALREADY_MINTED");
  says: each id is minted at most once
  for:
  - action
  - justification
- id: burn
  source: '0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985'
  file: src/MandalaToken.sol
  lines:
  - 141
  - 146
  has: msg.sender.transfer(burnPrice);
  says: burn pays the token owner its reserve share with no signature
  for:
  - justification
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985'
  is: '13509000000000000000'
  says: the contract holds 13.509 ETH of reserve
  for:
  - what
  - whose
- id: supply
  call: '0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985'
  fn: totalSupply()(uint256)
  is: '237'
  says: 237 mandalas exist at the block
  for:
  - notes
- id: supplyold
  call: '0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985'
  fn: totalSupply()(uint256)
  is: '296'
  at: 18741680
  says: 296 existed at block 18,741,680
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-daca8739, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MandalaToken (verified, not upgradeable: owner slot 0xff..ff, no implementation): mint uses the
    address that ECDSA recovers from the signature as the token id (lines 118-120), and OpenZeppelin''s ECDSA reverts
    on an empty recovery, so an address whose account takes real code can no longer mint its own mandala; burns
    need no signature and pay the curve reserve. A migration notice (PQ-21), re-rated from the old LOW to INFORMATIONAL,
    whose users (13.509 ETH equals the reserve of the 237 tokens). It stays a candidate on its open question about
    dormancy; Blockscout lists the last Minted event at block 18,741,680 (a lead, not a check on the card: a node
    read of that range would be too wide). The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (src/MandalaToken.sol:118-120) mints the token whose id is the ECDSA-recovered signer; no other _mint path or ERC-1271 check; burn needs no signature; owner slot locked at 0xff..ff"
  claims: "2abd0c33a033b3019fed4829978c457d7671101d280d210e721538406cf8d814"
related: []
---

## What happens

A mandala's id is the address whose ECDSA signature mints it. An address whose account takes real code can no longer mint its mandala; an EIP-7702 delegation keeps working. Holders still burn minted tokens for their ETH share without a signature.

## Evidence

- [mint](https://etherscan.io/address/0xdaca87395f3b1bbc46f3fa187e996e03a5dcc985#code) recovers the signer of "Mandala" plus the recipient and mints the token whose id is that signer.

## Reviewer notes

### Mechanism

mint(to, signature) (MandalaToken.sol lines 112-138) takes the bonding-curve price, hashes "Mandala" with `to`, recovers the signer with ECDSA (line 119) and calls _mint(uint256(signer), to) (line 120). _mint (ERC721Base.sol lines 232-240) refuses an id already used, including a burnt one. No other function mints, and there is no ERC-1271 path. burn (lines 141-148) needs no signature: the token's owner gets the reserve share by transfer. The contract is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: mint is the only function that creates a token, and the id is always the recovered signer (line 120).
- Ruled out: path-closed: mint has no pause or end; currentPrice() reads 0.1195 ETH at the block, and supply was 296 at block 18,741,680 and 237 at the block (burns outnumber mints since).

### Questions

- Has any Minted event been emitted since block 18,741,680 (the last recovery in the public table)? If not, minting has been dormant since December 2023 and the card should say so.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
