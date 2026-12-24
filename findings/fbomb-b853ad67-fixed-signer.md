---
id: fbomb-b853ad67-fixed-signer
format: 2
title: F-Bomb allowlist mints stop if its fixed verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  name: Fbomb
  code: verified
  code_url: https://etherscan.io/address/0xb853ad67032738ffbcac61a856ca7c44ae36d10f#code
  copies: 1
  admin: '0xa301d7a4b10c3327fced38d9e1592275e38cf915'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
unfixed: third-party
action: Keep the verifier key's account free of real code while signed mints matter; only a new deployment can change
  that key.
evidence_level: source
checks:
- id: recover
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  line: 126
  has: 'require(ECDSA.recover(messageHash, signature) == verifier, ''MINT: Invalid signature'');'
  says: the recovered signer must equal the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: digest
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  line: 125
  has: bytes32 messageHash = sha256(abi.encode(msg.sender, listType));
  says: the signed message names the buyer and the list
  for:
  - what
  - whose
- id: wl
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  line: 42
  has: validSignature(signature, 1)
  says: whitelistMint needs the verifier's signature
  for:
  - what
- id: ps
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  line: 57
  has: validSignature(signature, 2)
  says: presaleMint needs the verifier's signature
  for:
  - what
- id: decl
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  line: 21
  has: address verifier;
  says: the verifier is one stored address with no getter or setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setonce
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  lines:
  - 35
  - 38
  has: verifier = msg.sender;
  says: only the constructor sets the verifier, to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA 4.4.1 recovers with ecrecover only, with no ERC-1271 path
  for:
  - what
- id: throw
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 106
  has: _throwError(error);
  says: recover reverts when ecrecover returns nothing
  for:
  - what
- id: vslot
  storage: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  slot: '0xb'
  is: '0x000000000000000000000000ebba647b1bb5ce5b7451b17ae0557984fbeffea1'
  says: storage slot 11 holds the verifier
  for:
  - evidence-2
- id: vcode
  code: '0xebba647b1bb5ce5b7451b17ae0557984fbeffea1'
  is: empty
  says: the verifier's account has no code at the block, so it signs today
  for:
  - evidence-2
- id: owner
  call: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  fn: owner()(address)
  is: '0xa301d7a4b10c3327fced38d9e1592275e38cf915'
  says: the owner, who can change the mint windows, caps and sale limit but not the verifier
  for:
  - evidence-2
  - what
- id: wlstart
  call: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  fn: whitelistStart()(uint256)
  is: '1643651940'
  says: the allowlist mint opened on 2022-01-31
  for:
  - notes
- id: psstart
  call: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  fn: presaleStart()(uint256)
  is: '1643738340'
  says: the presale mint opened on 2022-02-01
  for:
  - notes
- id: wlmax
  call: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  fn: whitelistMaxMint()(uint256)
  is: '2'
  says: each allowlisted buyer may mint up to 2
  for:
  - notes
- id: psmax
  call: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  fn: presaleMaxMint()(uint256)
  is: '5'
  says: each presale buyer may mint up to 5
  for:
  - notes
- id: supply
  call: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  fn: totalSupply()(uint256)
  is: '5000'
  says: 5,000 tokens are minted
  for:
  - evidence-2
  - what
- id: maxsale
  call: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  fn: maxForSale()(uint256)
  is: '5000'
  says: the sale limit is 5,000, equal to the supply, so signed mints mint nothing
  for:
  - evidence-2
  - what
- id: setmax
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  lines:
  - 190
  - 192
  has: function setMaxForSale(uint256 forSale) external onlyOwner {
  says: the owner can raise the sale limit
  for:
  - evidence-2
  - what
- id: loop
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: contracts/Fbomb.sol
  line: 49
  has: if(_tokenIdTracker.current() < maxForSale) {
  says: a signed mint mints only while the supply is below the sale limit
  for:
  - evidence-2
- id: who-sends
  source: '0xb853ad67032738ffbcac61a856ca7c44ae36d10f'
  file: 'contracts/Fbomb.sol'
  line: 125
  has: 'bytes32 messageHash = sha256(abi.encode(msg.sender, listType));'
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
reviews:
- who: r-b853ad67, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: F-Bomb NFT: allowlist and presale mints trust one verifier key set only in the constructor with
    no setter, so the issue is fixed-signer (PQ-17, INFORMATIONAL), not rotate-signer-before-migrating. The path
    is dormant: 5,000 minted against a sale limit of 5,000, which the owner can raise with setMaxForSale. Corrections:
    presaleMaxMint reads 5 on the node, not the source''s 1; whose set to users, backed by the signed digest naming
    the buyer. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fbomb.sol:124-126 requires ECDSA.recover == verifier, set only at line 37; slot 11 and empty verifier code read; maxForSale 5000 = totalSupply 5000, reopenable via setMaxForSale (190)"
  claims: "441e81a96ae4ec584d821a4d7d3e2c704d5219bd5d70d8f3275a85eea08eea57"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "4d35fffd91c96e2e36947e514752563e9fa633f5b198c78849261b17470a7534"
related: []
---

## What happens

F-Bomb's allowlist and presale mints need an ECDSA signature from one verifier key, set at deployment; no function replaces it. They are dormant: the sale limit is reached, and the owner can raise it. If the key's account takes real code, both refuse everyone. Minters can't make the key vouch.

## Evidence

- [validSignature](https://etherscan.io/address/0xb853ad67032738ffbcac61a856ca7c44ae36d10f#code) requires the recovered signer to equal verifier, which only the constructor sets.
- The [verifier](https://etherscan.io/address/0xebba647b1bb5ce5b7451b17ae0557984fbeffea1) has no code; all 5,000 sale tokens are minted, so signed mints mint nothing until the owner raises the limit.

## Reviewer notes

### Mechanism

whitelistMint (lines 40-53) and presaleMint (55-68) run the modifier validSignature (124-128): it hashes sha256(abi.encode(msg.sender, listType)) and requires ECDSA.recover (OpenZeppelin 4.4.1, ecrecover at line 173, revert on a zero result) to equal verifier. verifier (line 21, storage slot 11, no getter) is written only by the constructor (line 37, the deployer); ownership transfers change the owner, not verifier, and the contract has no upgrade path. Guards on the path: whitelistStart and presaleStart (in the past at the block), per-sender caps whitelistMaxMint 2 and presaleMaxMint 5, and maxForSale against totalSupply inside the mint loop (a sold-out call takes payment and mints nothing). The owner (0xa301d7a4b10c3327fced38d9e1592275e38cf915) can move the windows, caps and sale limit (setters lines 154-190) but not the verifier. At the block maxForSale is 5,000 and totalSupply 5,000, so the signed path is dormant: a signed mint passes every require but mints nothing; the owner can reopen it with setMaxForSale. The study's table shows 570 recoveries of 0xebba647b1bb5ce5b7451b17ae0557984fbeffea1 in February 2022. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the sources have no isValidSignature, SignatureChecker or code test; ECDSA 4.4.1 only calls ecrecover (line 173).
- Ruled out: a function that replaces the key: verifier appears only on lines 21, 37 and 126; transferOwnership changes the owner only, so the stored-signer issue the row named does not fit.
- Ruled out: a direct twin of the signed mints: publicMint (70-82) mints without a signature but at another price, cap and window, and adminMint is the owner's; neither is the same act.
- Ruled out: a proxy or other copies: not a proxy, and the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
