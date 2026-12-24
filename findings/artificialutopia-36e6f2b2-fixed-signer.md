---
id: artificialutopia-36e6f2b2-fixed-signer
format: 2
title: Artificial Utopia minting ends if its fixed signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  name: ArtificialUtopia
  code: verified
  code_url: https://etherscan.io/address/0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab8da4a15424e0a51b31317f3a69f76f1c4033c1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the mint signing key off real code (an EIP-7702 delegation still works); once it takes real code, minting
  stops for good.
evidence_level: source
checks:
- id: signer
  source: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  file: ArtificialUtopia.sol
  line: 38
  has: address constant private _signerAddress = 0xa32DA85E11BE36De76C3D7901C102A9Ba4f98DBD;
  says: the signing key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  file: ArtificialUtopia.sol
  lines:
  - 107
  - 109
  has: return _signerAddress == ECDSA.recover(hash, signature);
  says: a mint signature counts only if ECDSA recovers the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: salemint-sig
  source: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  file: ArtificialUtopia.sol
  lines:
  - 74
  - 81
  has: require(_isTrustedSigner(hash, signature), "Direct minting is disallowed");
  says: saleMint requires the signer's signature in the public stage
  for:
  - evidence-2
  - what
- id: claimmint-sig
  source: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  file: ArtificialUtopia.sol
  lines:
  - 56
  - 63
  has: require(_isTrustedSigner(hash, signature), "Direct minting is disallowed");
  says: claimMint requires the signer's signature in the claim stage
  for:
  - what
- id: salemint-to
  source: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  file: ArtificialUtopia.sol
  line: 85
  has: _safeMint(msg.sender, quantity);
  says: saleMint mints the tokens to the buyer who calls it
  for:
  - whose
- id: stage-code
  source: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  file: ArtificialUtopia.sol
  lines:
  - 129
  - 131
  has: if(block.timestamp >= PUBLIC_SALE_START_TIME)
  says: the public stage applies at every time after its start, with no end
  for:
  - evidence-2
  - what
- id: stage
  call: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  fn: getSaleStage()(uint8)
  is: 2
  says: the sale is in its public stage at the block
  for:
  - evidence-2
  - what
- id: supply
  call: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  fn: totalSupply()(uint256)
  is: 363
  says: 363 tokens are minted at the block
  for:
  - what
- id: size
  call: '0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2'
  fn: COLLECTION_SIZE()(uint16)
  is: 1000
  says: the collection is capped at 1,000 tokens
  for:
  - what
- id: signer-code
  code: '0xa32da85e11be36de76c3d7901c102a9ba4f98dbd'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - justification
- id: "who-sends"
  source: "0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2"
  file: "ArtificialUtopia.sol"
  line: 60
  has: "require(numberMinted(msg.sender) + quantity <= maxTokens, \"Exceeding claiming limit for this account\");"
  says: "claimMint acts for its sender: the user sends it with the signature"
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
- who: r-36e6f2b2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArtificialUtopia (verified): claimMint and saleMint need a signature recovered and matched against
    a signer fixed in the code (0xa32D...8DBD, no code, nonce 0), with no setter and no ERC-1271; the public stage
    has no end and 363 of 1,000 are minted. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice): minting
    stops only if the key holder moves its own account to real code. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ArtificialUtopia (verified): claimMint and saleMint need a signature recovered and matched against a signer fixed in the code (0xa32D...8DBD, no code, nonce 0), with no setter and no ERC-1271; the ..."
  claims: "6b4e4af23d8ad6c61b5114f5a59105246200456ad97a937b1923f1fa1b30db45"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "7d45bef7d09f4847548c466cecfeaeb0968f3b5e5037d1ce8caa38051e2fd2d7"
related: []
---

## What happens

Artificial Utopia mints its NFTs only on a signature from one key written into the code; 363 of 1,000 are minted and the public sale has no end. If that key's account takes real code, nobody can mint again and minters cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_isTrustedSigner](https://etherscan.io/address/0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2#code) compares the recovered address with the constant _signerAddress; no function changes it.
- [saleMint](https://etherscan.io/address/0x36e6f2b227b7608f4e0e0e0dbc142e75247098d2#code) requires that signature in the public stage, which getSaleStage returns for every time after its start.

## Reviewer notes

### Mechanism

claimMint (lines 53-68) and saleMint (lines 71-86) build a hash from the buyer, chain id, stage, limit, quantity and nonce, then require _isTrustedSigner (line 107-109), which compares ECDSA.recover(hash, signature) with the constant _signerAddress 0xa32DA85E11BE36De76C3D7901C102A9Ba4f98DBD (line 38). getSaleStage (lines 129-137) returns PUBLIC for any timestamp at or after PUBLIC_SALE_START_TIME, so saleMint stays open; it reads 2 (PUBLIC) at the block, with totalSupply 363 of COLLECTION_SIZE 1000. saleMint is not payable, so mints are free and the contract holds nothing. The contract has no other path that calls _safeMint or _mint and no function to change the signer; the owner (an account without code) can only set the base URI, withdraw ETH and use Ownable. Under EIP-8151, if the signer's account holds real code, ecrecover returns nothing and ECDSA.recover reverts, so both mint functions revert. Amended text: minters send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a signer with code: _isTrustedSigner only compares ECDSA.recover with the constant (line 108).
- Ruled out: a direct mint without a signature: the only external functions that mint are claimMint and saleMint; the owner has no mint function.
- Ruled out: the signer already being a contract: it has no code at the block (and nonce 0, so it never sent a transaction; a key that never sent one is presumed live).
- Ruled out: a closed path: getSaleStage returns PUBLIC for all times after 1670353200, and 637 tokens remain, so the signed path is open.
- Ruled out: a gas fault: ECDSA.recover uses Solidity's ecrecover, which forwards all gas, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
