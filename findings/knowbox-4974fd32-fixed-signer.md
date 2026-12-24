---
id: knowbox-4974fd32-fixed-signer
format: 2
title: KnowBox mints and opens boxes only with one signer key fixed in its code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, users lose the mint and the opening of a box and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d'
  name: KnowBox
  code: verified
  code_url: https://etherscan.io/address/0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d#code
  copies: 2
  family: 3bdebcec588b2e39ed928c4852356860
  upgradeable: 'no'
  admin: '0x624c882acfd6aed4acf2afdc346477b931ee0cbf'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account without real code, or deploy a new contract with a replaceable signer before moving
  it.
evidence_level: source
checks:
- id: signer
  source: '0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d'
  file: contracts/libs/SignatureChecker.sol
  line: 8
  has: address private constant signer = 0x9add88207AC0Db396d6050716BADB7eC6C96bA33;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d'
  file: contracts/libs/SignatureChecker.sol
  line: 24
  has: address signer_ = ecrecover(hash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - what
- id: mintsig
  source: '0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d'
  file: contracts/KnowBox.sol
  line: 50
  has: require(SignatureChecker.verifyMint(mintInfo, DOMAIN_SEPARATOR), "KnowBox:Validate Sign Error");
  says: minting requires the signer's signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: opensig
  source: '0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d'
  file: contracts/KnowBox.sol
  line: 70
  has: require(SignatureChecker.verifyOpen(openInfo, DOMAIN_SEPARATOR), "KnowBox:Validate Sign Error");
  says: opening a box requires the signer's signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: signereoa
  code: '0x9add88207ac0db396d6050716badb7ec6c96ba33'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - what
- id: nobox
  call: '0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  reverts_with: 'ERC721: invalid token ID'
  says: token 0, the first one minted, does not exist
  for:
  - what
- id: who-sends
  source: '0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d'
  file: 'contracts/KnowBox.sol'
  line: 49
  has: 'require(mintInfo.minter == msg.sender, "KnowBox:Validate minter Error");'
  says: 'the signed request names the caller, so the user sends it'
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
- who: r-4974fd32, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KnowBox (verified): minting and opening boxes need a signature from one signer address fixed
    in the code (no code, nonce 19), with no setter. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the
    signer must move its account to code; dormant: no box minted, a live owner could open sales). Refuter agreed;
    no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintBox/openBox (KnowBox.sol:50,70) require ecrecover == constant signer (SignatureChecker.sol:8,24); signer has no code; ids start at total=0 and token 0 does not exist"
  claims: "9dc0b5e1351f26ac3d36c0a184c551d0145029d7618b52b868d38a732e327775"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users need the key's signature and lose the mint and the opening of a box; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "4c3cf6d672cef7763bb1e929b07619d83b77fddcb516273631bdfef6ffe4e294"
related: []
---

## What happens

KnowBox mints a box and opens it only with a signature recovered with ECDSA that matches one signer address fixed in its code. If that signer's account takes real code, no box can be minted or opened. Users can't make the key vouch; an EIP-7702 delegation still works. No box has been minted yet.

## Evidence

- [mintBox and openBox](https://etherscan.io/address/0x4974fd321713d03c540cfb0c5e14c6d8cf5fc86d#code) require a signature from a signer constant in the code.

## Reviewer notes

### Mechanism

mintBox (line 50) and openBox (line 70) require SignatureChecker.verifyMint / verifyOpen, which hash the request with EIP-712, recover the signer with ecrecover and compare it with the constant signer 0x9add88207AC0Db396d6050716BADB7eC6C96bA33 (SignatureChecker lines 119, 135, 143, 148). The contract is not a proxy and has no setter for the signer; the owner can only set maxBalance, openDelay and the base URI once. At the block the signer is an account without code (nonce 19), the owner is live, and token 0 does not exist, so nothing was minted yet. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the signer: verifyMint and verifyOpen only compare the ecrecover result (lines 141-149).
- Ruled out: a way to replace the signer: it is a library constant and the contract has no delegatecall or upgrade function (tool facts).
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards the gas it needs.
- Ruled out: a direct path without a signature: mintBox and openBox are the only minting and opening functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
