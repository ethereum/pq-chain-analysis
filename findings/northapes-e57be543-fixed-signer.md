---
id: northapes-e57be543-fixed-signer
format: 2
title: 'North Apes: the mint signer is fixed in the code and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe57be543777aa70d75052c4ab7e8563f05eeec40'
  name: NorthApes
  code: verified
  code_url: https://etherscan.io/address/0xe57be543777aa70d75052c4ab7e8563f05eeec40#code
  copies: 1
  admin: '0x069c853983de5b78f103710d88681a7ca161f5d0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code (an EIP-7702 delegation keeps working) while minting is
  still wanted.
evidence_level: source
checks:
- id: recover
  source: '0xe57be543777aa70d75052c4ab7e8563f05eeec40'
  file: contracts/NorthApes.sol
  line: 83
  has: .recover(signature) == SIGNER
  says: mint recovers the signature with ECDSA and compares it with SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0xe57be543777aa70d75052c4ab7e8563f05eeec40'
  file: contracts/NorthApes.sol
  line: 20
  has: address private constant SIGNER = 0xAAa8a66095004f07287fec7e7A2e220F142a24A1;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cap
  source: '0xe57be543777aa70d75052c4ab7e8563f05eeec40'
  file: contracts/NorthApes.sol
  line: 17
  has: uint256 private constant MAX_SUPPLY = 5555;
  says: the supply cap
  for:
  - what
- id: supply
  call: '0xe57be543777aa70d75052c4ab7e8563f05eeec40'
  fn: totalSupply()(uint256)
  is: '652'
  says: 652 tokens minted at the block
  for:
  - what
- id: no-1271
  bytecode: '0xe57be543777aa70d75052c4ab7e8563f05eeec40'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: signer-code
  code: '0xaaa8a66095004f07287fec7e7a2e220f142a24a1'
  is: empty
  says: the signer has no code today
  for:
  - action
- id: who-sends
  source: '0xe57be543777aa70d75052c4ab7e8563f05eeec40'
  file: 'contracts/NorthApes.sol'
  line: 82
  has: 'address sender = _msgSender();'
  says: 'mint acts for its sender, who brings the signature'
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
- who: r-e57be543, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NorthApes: minting needs a signer written in the code; the mint is open (652 of 5,555) and was
    called in the 90 days; holds nothing: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "353e37a6ec32cd1b7f1b41700856c6931f7968f414e29531876778bf6e585e76"
related: []
---

## What happens

North Apes mints a token only with a signature recovered with ECDSA to a signer written into the code. If that signer's account takes real code, no mint passes; minted tokens stay transferable. 652 of 5,555 are minted, so the mint is still open. Minters can't make the key vouch.

## Evidence

- [mint](https://etherscan.io/address/0xe57be543777aa70d75052c4ab7e8563f05eeec40#code) requires the recovered address to equal the constant SIGNER.

## Reviewer notes

### Mechanism

mint (NorthApes.sol lines 81-99) hashes chainid, contract, sender and the whitelist flag, recovers the signature with OpenZeppelin ECDSA and requires it to equal SIGNER, a constant (line 20). No function sets the signer and the code has no ERC-1271 path. The owner has no mint function of its own (setTreasury is its only setter). Sold-out check uses MAX_SUPPLY 5555; totalSupply is 652 at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the bytecode holds no 1626ba7e selector.
- Ruled out: a closed mint: no time or flag check in mint, and supply 652 is under the cap.
- Ruled out: an owner mint path: none in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
