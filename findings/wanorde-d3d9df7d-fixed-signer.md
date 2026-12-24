---
id: wanorde-d3d9df7d-fixed-signer
format: 2
title: Wanorde NFT minting stops if its fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  name: Wanorde
  code: verified
  code_url: https://etherscan.io/address/0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05#code
  copies: 2
  family: 72aea0e45ec9535eb613555d4747931a
  upgradeable: 'no'
  admin: '0xa50750ae4b64b0a64174ca345870f1a8a5c9a2ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code while mint signatures are wanted, or deploy a new contract
  with another signer.
evidence_level: source
checks:
- id: signer-const
  source: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  file: contracts/Wanorde.sol
  line: 72
  has: address constant private _signer = 0xd001479103D30338d93357Ef33BD69e56BB5B5fa;
  says: the signing key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  file: contracts/Wanorde.sol
  line: 249
  has: return msgHash.recover(signature) == signer;
  says: the recovered address is compared with the signer
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  file: contracts/Wanorde.sol
  line: 268
  has: require(validateSigner(msgHash, signature, _signer), "invalid sig");
  says: secureMint reverts unless the constant signer signed
  for:
  - evidence-1
  - what
- id: mint
  source: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  file: contracts/Wanorde.sol
  line: 276
  has: _safeMint(msg.sender, tokenId);
  says: secureMint then mints the token to the caller
  for:
  - what
- id: ecrecover
  source: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: max
  source: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  file: contracts/Wanorde.sol
  line: 69
  has: uint256 constant public _maxSupply = 100;
  says: at most 100 tokens
  for:
  - what
- id: supply
  call: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  fn: totalSupply()(uint256)
  is: '11'
  says: 11 tokens minted at the block
  for:
  - what
- id: signer-code
  code: '0xd001479103d30338d93357ef33bd69e56bb5b5fa'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - action
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0xd001479103d30338d93357ef33bd69e56bb5b5fa'
  is: 0
  says: the signing key has sent no transaction, so it is presumed live
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: who-sends
  source: '0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05'
  file: '/contracts/Wanorde.sol'
  line: 237
  has: 'keccak256(abi.encodePacked(address(this), msg.sender, tokenId, redeem)));'
  says: 'the signed data names the caller, so the user sends the call'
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
- who: r-d3d9df7d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wanorde (verified): secureMint, the only mint path, accepts only signatures recovered to a signer
    constant 0xd001...b5fa (no code, nonce 0), with no setter, pause or deadline; 11 of 100 minted. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wanorde (verified): secureMint, the only mint path, accepts only signatures recovered to a signer constant 0xd001...b5fa (no code, nonce 0), with no setter, pause or deadline; 11 of 100 minted. Re-..."
  claims: "423336c81eeaed96a1a1d5cd96c439ef20732f355f4789b27f9ce234844c2c4e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "422f7a7836abfd131b20025ff0da297c9e0a42db86797872986e50cb3e6ef140"
related: []
---

## What happens

This NFT mints a token only with an ECDSA signature from one signing key written into its code. 11 of 100 tokens are minted, so the signed mint is still open. If that key's account takes real code, minting stops for good and minters can't make it vouch; minted tokens still move.

## Evidence

- [secureMint](https://etherscan.io/address/0xd3d9df7d49800db66f98a5a3c5653c52cd33ad05#code) requires the recovered signer to equal a constant address, and no function changes it.
- The [signing key](https://etherscan.io/address/0xd001479103d30338d93357ef33bd69e56bb5b5fa) holds no code and has sent no transaction.

## Reviewer notes

### Mechanism

secureMint (Wanorde.sol, lines 259-277) hashes this contract, the caller, the token id and a redeem code as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA (ecrecover, ECDSA.sol line 157) in validateSigner (line 249), and requires it to equal the constant _signer (line 72). It then mints the token to the caller (line 276), the only mint call in the contract. Token ids run from 1 to 100 (line 69); totalSupply is 11 at the block. The contract is not a proxy and _signer is a compile-time constant, so neither the owner nor anyone else can replace the key. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validateSigner only compares the ECDSA-recovered address (line 249).
- Ruled out: an owner mint or a second mint path: _safeMint is called only in secureMint (line 276); owner functions set only URIs and royalties.
- Ruled out: path closed: 11 of 100 tokens are minted, so the signed mint can still be used.
- Ruled out: a fault with nobody migrating: the recovery forwards all gas through Solidity's ecrecover, no fixed gas amount.
- Ruled out: funds at stake: the contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
