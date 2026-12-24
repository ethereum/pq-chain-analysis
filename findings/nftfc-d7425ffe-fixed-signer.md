---
id: nftfc-d7425ffe-fixed-signer
format: 2
title: NFT FC presale signer key is fixed and stops if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  name: NFTFC
  code: verified
  code_url: https://etherscan.io/address/0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2f77a4a08ca95661a9f89e9997520e39ebcefe91'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code, or sell through the public mint, before reopening the presale.
evidence_level: source
checks:
- id: signer
  source: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  file: contracts/NFTFC.sol
  line: 24
  has: address public constant SIGNER = 0x62559A0bc422E9Cc365FB0389CeF91B697893C55;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  file: contracts/NFTFC.sol
  line: 57
  has: return SIGNER == hash.recover(signature);
  says: the recovered address must equal SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: presig
  source: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  file: contracts/NFTFC.sol
  line: 128
  has: require(_matchSigner(hash, signature), "No direct mint");
  says: presaleMint requires the signer match
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: ecr
  source: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses ecrecover with all gas
  for:
  - what
- id: pubmint
  source: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  file: contracts/NFTFC.sol
  lines:
  - 97
  - 98
  has: require(saleLive, "Sale closed");
  says: the public mint checks only that the sale is live, no signature
  for:
  - action
  - what
- id: presale
  call: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  fn: presaleLive()(bool)
  is: 'false'
  says: presale closed at the block
  for:
  - what
- id: sale
  call: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  fn: saleLive()(bool)
  is: 'false'
  says: public sale closed at the block
  for:
  - what
- id: owner
  call: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  fn: owner()(address)
  is: '0x2f77a4a08ca95661a9f89e9997520e39ebcefe91'
  says: the owner, who can toggle the sales
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x2f77a4a08ca95661a9f89e9997520e39ebcefe91'
  min: 42
  says: the owner key has sent transactions
  for:
  - action
  - what
- id: sigcode
  code: '0x62559a0bc422e9cc365fb0389cef91b697893c55'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: who-sends
  source: '0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447'
  file: 'contracts/NFTFC.sol'
  line: 131
  has: '_hashTransaction(msg.sender, tokenQuantity, nonce) == hash,'
  says: 'the signed data names the caller, so the buyer sends the mint'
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
- who: r-d7425ffe, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTFC (verified): the presale mint accepts only vouchers from a signer fixed in the code (lines
    24, 57, 128; plain, live), no setter, no ERC-1271 path, recovery with all gas; the public mint needs no signature.
    Both sales are closed at the block and the live owner can reopen them (377 of 1,000 minted). Re-rated from MEDIUM
    to INFORMATIONAL PQ-17; holds 0 ETH. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (NFTFC.sol:128) requires hash.recover == constant SIGNER (line 24) with no setter; sales closed and owner-toggled, public mint (line 97) unsigned, all re-read"
  claims: "c5d54acd0d7d175ed5097bb9abd7e19976b59f55e1a63677ea5ce24be17bd3b2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "1e1ced1a56277a8dc818a733b8ec043bf2d4fcfc242f28cc3206cfdbc303c115"
related: []
---

## What happens

NFT FC's presale mint needs a voucher signed by one signer address fixed in the code; no function can replace it. If that account takes real code, presale mints revert. Both sales are closed; the owner can reopen them, and the public mint needs no signature. Minters can't make the key vouch.

## Evidence

- [presaleMint](https://etherscan.io/address/0xd7425ffe949dcc6bf9fe95f7b7a81a0cd21c9447#code) requires the recovered address to equal the constant SIGNER.

## Reviewer notes

### Mechanism

presaleMint (lines 114-141) requires _matchSigner, which compares hash.recover(signature) (OpenZeppelin ECDSA, plain ecrecover with all gas) with the constant SIGNER (line 24). No setter exists for SIGNER. toggleSale (owner) opens or closes presale and public sale; mint (lines 97-112) needs no signature. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas for the recovery: ECDSA.recover uses the ecrecover builtin (ECDSA.sol line 170).
- Ruled out: an ERC-1271 path: none in the contract.
- Ruled out: the signer already having code: none at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
