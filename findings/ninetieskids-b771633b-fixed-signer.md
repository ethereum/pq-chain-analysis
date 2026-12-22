---
id: ninetieskids-b771633b-fixed-signer
format: 2
title: Minting stops for buyers if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer's account takes real code; nothing replaces the key and buyers cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  name: NinetiesKids
  code: verified
  code_url: https://etherscan.io/address/0xb771633b880da601df46eca513c6b7e6a377aba4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf8a7147dfd3a6cf6b07c744d57b5bdc908ebc431'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a new collection with a replaceable signer, before
  the signer migrates.
evidence_level: source
checks:
- id: signer-slot
  storage: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  slot: '0xc'
  is: '0x000000000000000000000000ff5e190e1362605a39dd7a235ba69f5f14fe1430'
  says: slot 12 holds the mint signer 0xff5e190e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-var
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  line: 2004
  has: address private _systemAddress;
  says: the mint signer is a private field with no getter
  for:
  - action
  - justification
- id: ctor
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  line: 2023
  has: _systemAddress = systemAddress;
  says: the constructor sets the mint signer once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  line: 2093
  has: return _systemAddress == hash.toEthSignedMessageHash().recover(signature);
  says: matchSigner recovers the signer with ECDSA and compares it to the stored key
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  line: 1758
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: throw
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  line: 1633
  has: 'revert("ECDSA: invalid signature");'
  says: 'a failed recovery reverts with ECDSA: invalid signature'
  for:
  - what
- id: mint
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  lines:
  - 2026
  - 2033
  has: require(matchSigner(hash, signature), "Mint must be done from 90skidsclub.xyz");
  says: publicMint is external payable and requires the recovered signer to match
  for:
  - evidence-1
  - what
  - whose
- id: mint-hash
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  lines:
  - 2038
  - 2041
  has: hashTransaction(msg.sender, amount, nonce) == hash,
  says: the signed hash binds the calling buyer, the amount and the nonce
  for:
  - justification
  - what
  - whose
- id: mint-to
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  line: 2046
  has: _safeMint(msg.sender, _tokenIdCounter.current());
  says: the minted token goes to the calling buyer
  for:
  - what
  - whose
- id: limited-mint
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  lines:
  - 2054
  - 2061
  has: require(matchSigner(hash, signature), "Mint must be done from 90skidsclub.xyz");
  says: publicLimitedEditionMint also requires the recovered signer to match
  for:
  - evidence-1
  - what
- id: limited-cap
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  line: 2065
  has: require(_currentLimitedEditionUriCounter.current() < maxLimitedSupply, "Max tokens distributed");
  says: the limited edition mint stops at its counter cap
  for:
  - what
- id: baseuri
  call: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: baseUri()(string)
  is: ipfs://bafybeih7y4zjuzsiordnx4uounab7fzvn5jnkefrrwkpxa4u62mi6yuy54/
  says: the base URI is set, so publicMint passes its URI check
  for:
  - evidence-2
  - what
- id: counter
  storage: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  slot: '0x12'
  is: 98
  says: the current public mint batch counter is 98
  for:
  - evidence-2
  - what
- id: maxburn
  call: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: getMaxBurnSupply()(uint256)
  is: 250
  says: the public mint cap is 250
  for:
  - evidence-2
  - what
- id: limited-uri
  call: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: limitedEditionTokenURI()(string)
  is: ipfs://bafybeifgwzf72kbbhaorunuxxbnhxrqtywnfbbi54apsnch6w4dcxufzjq/
  says: the limited edition URI is set
  for:
  - notes
- id: limited-counter
  storage: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  slot: '0x13'
  is: 25
  says: the limited edition counter is 25
  for:
  - evidence-2
  - what
- id: maxlimited
  call: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: getMaxLimitedSupply()(uint256)
  is: 25
  says: the limited edition cap is 25
  for:
  - evidence-2
  - what
- id: setlimited
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  lines:
  - 2125
  - 2127
  has: function setLimitedBurnSupply(uint256 max) external onlyOwner
  says: the owner can raise the limited edition cap
  for:
  - evidence-2
- id: seturi
  source: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  file: NinetiesKids.sol
  lines:
  - 2145
  - 2149
  has: function setLimitedEditionTokenURI(string memory uri) external onlyOwner
  says: the owner can reset the limited edition counter
  for:
  - evidence-2
- id: owner
  call: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: owner()(address)
  is: '0xf8a7147dfd3a6cf6b07c744d57b5bdc908ebc431'
  says: the owner at the block is 0xf8a7147d
  for:
  - evidence-2
- id: owner-code
  code: '0xf8a7147dfd3a6cf6b07c744d57b5bdc908ebc431'
  is: empty
  says: the owner is an ordinary account with no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xf8a7147dfd3a6cf6b07c744d57b5bdc908ebc431'
  is: 409
  says: the owner has sent 409 transactions
  for:
  - evidence-2
- id: signer-code
  code: '0xff5e190e1362605a39dd7a235ba69f5f14fe1430'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0xff5e190e1362605a39dd7a235ba69f5f14fe1430'
  is: 136
  says: the signer account has sent 136 transactions
  for:
  - evidence-3
- id: total
  call: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: totalSupply()(uint256)
  is: 587
  says: 587 tokens are minted at the block
  for:
  - notes
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb771633b880da601df46eca513c6b7e6a377aba4'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no-setter
  selector: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: setSigner(address)
  absent: true
  says: the deployed code has no setSigner function
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code has no ERC-1271 function
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
- id: public-mint-sel
  selector: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: publicMint(uint256,string,bytes32,bytes)
  says: the deployed code has publicMint
  for:
  - notes
- id: limited-mint-sel
  selector: '0xb771633b880da601df46eca513c6b7e6a377aba4'
  fn: publicLimitedEditionMint(uint256,string,bytes32,bytes)
  says: the deployed code has publicLimitedEditionMint
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b771633b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NinetiesKids (verified, not a proxy): the public mints recover a voucher with ECDSA and require it
    to equal the signer fixed at deployment (no setter or upgrade, no ERC-1271). PQ-17 fixed-signer, INFORMATIONAL,
    liveness, unfixed: third-party, whose users: buyers submit the voucher and cannot make the signer vouch. Public
    mint open at the block (batch counter 98 of 250) while the limited edition mint is at its cap of 25, which the
    live owner can raise or reset; signer 0xff5e...1430 is an EOA with nonce 136 and no code. Refuter agreed with
    no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds: the public mints need the fixed signer's ECDSA voucher, with no setter or upgrade; buyers submit the voucher and cannot make it vouch."
  claims: "2ff1a6ee7c3820e276d0efdb5cfc84d214b319dec2d9d731db4c27a697817d69"
related: []
---

## What happens

This collection mints to the caller on a voucher signed by one key fixed at deployment. If that key's account takes real code, recovery fails and both mints revert; buyers lose the mint and cannot make the signer vouch. The public mint is open at the block; the limited edition mint is at its cap.

## Evidence

- [NinetiesKids.sol](https://etherscan.io/address/0xb771633b880da601df46eca513c6b7e6a377aba4#code) sets the mint signer once in its constructor and requires each mint voucher to recover to it with ECDSA.
- [At the block](https://etherscan.io/address/0xb771633b880da601df46eca513c6b7e6a377aba4) the public mint is open (98 of 250 in its current batch), the limited edition mint is at its cap of 25, which the owner can raise, and no function replaces the signer.
- [The signer account](https://etherscan.io/address/0xff5e190e1362605a39dd7a235ba69f5f14fe1430) has no code at the block; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

NinetiesKids is a verified ERC-721 collection, not a proxy. The constructor sets _systemAddress (line 2023) once; the field is private (line 2004), the verified source reads it only in matchSigner (line 2093), and no function or upgrade writes it. publicMint (lines 2026-2052) and publicLimitedEditionMint (2054-2080) are external payable; each requires matchSigner(hash, signature) (2033, 2061), which compares _systemAddress with ECDSA.recover of hash.toEthSignedMessageHash() (2093; ECDSA.recover at 1694, ecrecover at 1758, revert on failure at 1633). The hash must equal hashTransaction(msg.sender, amount, nonce) (2039, 2067), which binds the caller, amount, nonce and this address (2102-2104), and the token is minted to msg.sender (2046, 2074). So the buyer sends the transaction that checks the signer's voucher. If the signer's account takes real code, ecrecover returns nothing, ECDSA.recover reverts and both mints revert for buyers; an EIP-7702 delegation still recovers. At the block slot 12 holds 0xff5e190e1362605a39dd7a235ba69f5f14fe1430 (an EOA with nonce 136 and no code); the current public mint batch is at 98 of its 250 cap with the base URI set, so publicMint is open; the limited edition counter is 25 at its cap of 25, and the owner (EOA 0xf8a7147d, nonce 409) can raise the cap or reset the counter. The other owner functions set URIs, caps, withdraw ETH and manage ownership (2082-2149); none writes _systemAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: matchSigner calls ECDSA.recover only (line 2093), and the deployed code has no isValidSignature selector.
- Ruled out: a way to replace the signer: _systemAddress is private (line 2004), written only in the constructor (line 2023); the contract is not a proxy and has no setSigner selector.
- Ruled out: a direct unsigned mint: both public mints require matchSigner (lines 2033, 2061); mint(address,string) is onlyOwner (line 2082).
- Ruled out: a closed path: the base URI is set and the public mint batch is at 98 of 250; the limited edition counter is at its cap of 25 and the live owner (EOA, nonce 409) can raise it or reset it; total supply is 587.
- Ruled out: the signer losing anything: the signer loses nothing; buyers submit the voucher and lose the mint, so unfixed is third-party.
- Ruled out: a fixed gas amount: the recovery is Solidity ECDSA.recover (line 1694) inside the buyer's call, not a capped precompile call.
- Ruled out: an EIP-7702 delegation: it still recovers under the change; only an account with real code stops recovering.
- Ruled out: copies and dependents: the dossier lists no other address running this code and none calling into it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
