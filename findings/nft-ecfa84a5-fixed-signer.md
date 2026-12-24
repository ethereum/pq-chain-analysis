---
id: nft-ecfa84a5-fixed-signer
format: 2
title: NFT signed mint stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  name: NFT
  code: verified
  code_url: https://etherscan.io/address/0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x15bdeb0cd277a8001627215362f1e695fb0ea610'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Open minting with setPublicMintTime or setWhitelist if the signer key's account ever moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  file: NFT.sol
  line: 1205
  has: require(ecrecover(digest, v, r, s) == cSigner, "Invalid signer");
  says: publicMint accepts only a signature that recovers to cSigner
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  file: NFT.sol
  line: 1188
  has: address public immutable cSigner;
  says: the signer is an immutable, fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  file: NFT.sol
  line: 1193
  has: cSigner = 0x32715879DD1fFBFa99F0A54F802E163FBA4fDE29;
  says: the constructor sets the signer to a constant address
  for:
  - evidence-1
- id: signer
  call: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  fn: cSigner()(address)
  is: '0x32715879DD1fFBFa99F0A54F802E163FBA4fDE29'
  says: the signer at the block
  for:
  - what
- id: signerempty
  code: '0x32715879dd1ffbfa99f0a54f802e163fba4fde29'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: supply
  call: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token minted
  for:
  - what
- id: max
  call: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  fn: MAX_SUPPLY()(uint256)
  is: '10086'
  says: the cap
  for:
  - what
- id: flag
  call: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  fn: publicMintflag()(bool)
  is: 'false'
  says: the open mint is off
  for:
  - what
- id: mintpath
  source: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  file: NFT.sol
  lines:
  - 1230
  - 1232
  has: require(publicMintflag == true, "public mint has not begun");
  says: mint needs no signature once the flag is on
  for:
  - evidence-2
- id: setflag
  source: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  file: NFT.sol
  lines:
  - 1242
  - 1244
  has: function setPublicMintTime(bool flag) public onlyOwner {
  says: the owner sets the open-mint flag
  for:
  - action
  - evidence-2
  - justification
- id: setwl
  source: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  file: NFT.sol
  lines:
  - 1246
  - 1249
  has: _whitelistClaimed[user] = num;
  says: the owner grants whiteMint allowances
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  fn: owner()(address)
  is: '0x15bdEb0Cd277a8001627215362F1E695fb0EA610'
  says: the owner is a live address, not zero
  for:
  - action
  - evidence-2
  - justification
- id: who-sends
  source: '0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2'
  file: 'NFT.sol'
  line: 1204
  has: 'bytes32 digest = sha256(abi.encodePacked(msg.sender, num.toString()));'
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
- who: r-ecfa84a5, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT (verified): publicMint accepts only signatures from cSigner, fixed in the code, no setter.
    Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL; the live owner can open minting without a signature
    (setPublicMintTime, setWhitelist), publicMint takes no payment; 1 of 10,086 minted, 0 ETH. whose empty. Refuter
    agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled by checks: publicMint requires ecrecover==immutable cSigner (NFT.sol:1205), signer code empty, supply 1/10086, flag off, owner-only setPublicMintTime/setWhitelist live"
  claims: "91ce9e69eedd8dd4eed20e40cfcdf167d28a825557a10dc463f58b1436aa9861"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "79c3905b3f0c9d8c91a58a1160e98e6fd226063a77a7b97a0d7485a6c6741988"
related: []
---

## What happens

This NFT lets a buyer mint once with publicMint when one signer key, fixed in its code, signs the buyer and amount. If that key's account takes real code, publicMint refuses everyone. One token of 10,086 is minted and the open mint is off. Minters can't make the key vouch.

## Evidence

- [publicMint](https://etherscan.io/address/0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2#code) requires the recovered address to equal cSigner, an immutable set in the constructor.
- [setPublicMintTime and setWhitelist](https://etherscan.io/address/0xecfa84a59c064bd20c24187bdc469d6baa3ad5a2#code) let the owner open minting without a signature.

## Reviewer notes

### Mechanism

publicMint (lines 1201-1214) hashes msg.sender and num with sha256, requires ecrecover of (v, r, s) to equal cSigner, marks the caller claimed and mints num tokens. cSigner is immutable (line 1188), set to 0x32715879dd1ffbfa99f0a54f802e163fba4fde29 in the constructor (line 1193); no function writes it. That signer address has no code and nonce 0 at the block. The owner (an EOA, nonce 7) can call setPublicMintTime (line 1242) to enable mint (lines 1230-1240) for anyone, or setWhitelist (line 1246) to allow whiteMint for named users. totalSupply is 1 of MAX_SUPPLY 10086 and publicMintflag is false at the block. The contract holds no ETH. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: publicMint compares ecrecover's result with cSigner only (line 1205).
- Ruled out: a setter for cSigner: it is immutable, and no function writes it (line 1188).
- Ruled out: path closed: supply is 1 of 10086 and publicMint has no flag or window, so the signed path is open at the block.
- Ruled out: a rated issue: no fixed gas amount; ecrecover is called with all gas by Solidity, and nothing here rechecks a signature someone else acted on.
- Ruled out: funds locked: the contract holds 0 ETH, and withdraw is the owner's own call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
