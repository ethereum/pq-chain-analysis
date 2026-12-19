---
id: coolpets-f3d13419-rotate-signer-before-migrating
format: 2
title: Test Cool Pets public mint refuses its signer once it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  name: CoolPets
  code: verified
  code_url: https://etherscan.io/address/0xf3d13419a03e794dd536d1d8fd6575de5781c31f#code
  copies: 2
  family: a3cef04cbed2ef587683afbe8e3b1ec7
  upgradeable: 'no'
  admin: '0xbc9ac18ea3b24fdff0a63bd7cb9dfd5469c199da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSystemAddress before the owner's account, which is also the signer, moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  file: contracts/ethereum/pets/CoolPets.sol
  line: 318
  has: return signedHash.recover(signature) == _systemAddress;
  says: the mint signature is recovered with ECDSA and compared with the stored system address
  for:
  - evidence-1
  - justification
  - what
- id: publicadopt
  source: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  file: contracts/ethereum/pets/CoolPets.sol
  line: 107
  has: 'require(_isValidSignature(keccak256(abi.encodePacked(msg.sender, salt)), signature), "CP: Invalid signature");'
  says: publicAdopt requires that signature before it mints
  for:
  - what
- id: statusgate
  source: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  file: contracts/ethereum/pets/CoolPets.sol
  line: 98
  has: 'require(_publicMintStatus == EPublicMintStatus.OPEN, "CP: Minting closed");'
  says: publicAdopt runs only while the public mint status is OPEN
  for:
  - what
- id: statusset
  source: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  file: contracts/ethereum/pets/CoolPets.sol
  lines:
  - 225
  - 228
  has: function setPublicMintStatus(uint256 status) external onlyOwner {
  says: the owner sets the public mint status
  for:
  - what
- id: status
  call: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  fn: _publicMintStatus()(uint8)
  is: 1
  says: the public mint status is RESERVED_MINT, not OPEN
  for:
  - what
- id: setter
  source: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  file: contracts/ethereum/pets/CoolPets.sol
  lines:
  - 281
  - 282
  has: function setSystemAddress(address systemAddress) external onlyOwner {
  says: only the owner replaces the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  fn: _systemAddress()(address)
  is: '0xbc9ac18ea3b24fdff0a63bd7cb9dfd5469c199da'
  says: the stored signer is the owner's account
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  fn: owner()(address)
  is: '0xbc9ac18ea3b24fdff0a63bd7cb9dfd5469c199da'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xbc9ac18ea3b24fdff0a63bd7cb9dfd5469c199da'
  is: empty
  says: the owner and signer account has no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xbc9ac18ea3b24fdff0a63bd7cb9dfd5469c199da'
  is: 33
  says: the owner and signer account has sent 33 transactions
  for:
  - evidence-2
- id: name
  call: '0xf3d13419a03e794dd536d1d8fd6575de5781c31f'
  fn: name()(string)
  is: Test Cool Pets
  says: the token is named Test Cool Pets
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3d13419, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Test Cool Pets: mint signer is the owner EOA, ECDSA only, owner can rotate via setSystemAddress;
    PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint signature checked by ECDSA against the stored system address only, no ERC-1271; signer is the owner, a code-less account with 33 txs, who can call setSystemAddress. Mint closed but reopenable, stated as such. PQ-17 INFORMATIONAL fits."
  claims: "dc56e4e7790a30f879a7623f99c92822faa2952ea2778c92b7c35b1c10b61760"
related: []
---

## What happens

This Test Cool Pets NFT sells public mints only with an ECDSA signature from one stored signer, its owner. If that account moves to real code, public mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working. At the block the public mint is closed; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0xf3d13419a03e794dd536d1d8fd6575de5781c31f#code) checks the mint signature with ECDSA against the stored system address, which only the owner can change.
- The [owner](https://etherscan.io/address/0xbc9ac18ea3b24fdff0a63bd7cb9dfd5469c199da) is an account without code that has sent 33 transactions, and is also the signer.

## Reviewer notes

### Mechanism

publicAdopt (lines 95-116) requires _publicMintStatus == OPEN, the price and one mint per sender, then requires _isValidSignature(keccak256(sender, salt)). _isValidSignature (lines 315-319) requires a non-zero _systemAddress, recovers the eth-signed hash with OpenZeppelin ECDSA (the ecrecover builtin, all gas forwarded) and compares it with _systemAddress. setSystemAddress (lines 281-283) is onlyOwner. At block 26,438,999 _systemAddress and owner() are the same account, 0xbc9a...99da, which has no code and nonce 33; _publicMintStatus is 1 (RESERVED_MINT), so publicAdopt is closed, and setPublicMintStatus (onlyOwner, lines 225-229) can set it to OPEN (3). Since the signer is the owner, the owner can still call setSystemAddress after moving to real code, as long as the new code can make calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _isValidSignature has none (lines 315-319).
- Ruled out: a proxy or an uninitialized implementation: not a proxy, and its state is set (owner, signer, _currentPetId 10019).
- Ruled out: a closed-for-good path: the public mint is closed (status 1) but the live owner can reopen it with setPublicMintStatus; _currentPetId 10019 is below MAX_PET_ID 19999.
- Ruled out: a failure with nobody migrating: ECDSA.recover uses the ecrecover builtin with all gas; no fixed gas amount.
- Ruled out: other mint paths: allowListAdopt (Merkle proof, needs status ALLOW_LIST) and adoptNPets (holders of the Test Cool Cats contract, no signature) do not check this signer; they serve other buyers, so they are not a direct path for public buyers.
- Ruled out: activity: the dossier's own-use lead shows no call to this address in the 90 days to the block; the row's 1,286 transactions are not this address's and are not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
