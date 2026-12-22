---
id: squirrels-5ab39198-fixed-signer
format: 2
title: Squirrels presale mints stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; buyers send the vouchers and cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  name: Squirrels
  code: verified
  code_url: https://etherscan.io/address/0x5ab3919884531dc742422351dbf9ae19b2b49822#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00ac0012984e9230711101456061511b3c5cb4f4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new presale contract with another signer key before this signer's account takes real code.
evidence_level: source
checks:
- id: constant
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  line: 73
  has: address public constant signer = 0x800f9038bBED306e394ee93d5893D6B6cAbee312;
  says: the signer is a constant address declared in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  lines:
  - 95
  - 99
  has: address recovered = ecrecover(prefixedProof, _v, _r, _s); require(recovered == signer, 'Not signed by signer');
  says: the modifier recovers the signer with ecrecover and requires the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: callerhash
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  lines:
  - 104
  - 106
  has: bytes memory packed = abi.encodePacked(msg.sender); bytes32 hashResult = keccak256(packed); return hashResult;
  says: the signed hash is the keccak256 of the caller's address
  for:
  - evidence-1
  - justification
  - what
- id: hashbound
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  line: 95
  has: require(hashBytes == calculateSenderHash(), 'Invalid hash');
  says: the signed hash is the caller's address, so the buyer who holds the voucher sends the mint
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  line: 130
  has: ) public payable onlyValidAccess(hashBytes, _v, _r, _s) {
  says: presaleMint checks the signature through onlyValidAccess
  for:
  - evidence-1
  - what
- id: mintto
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  line: 147
  has: _safeMint(msg.sender, mintIndex);
  says: a passing presale mint sends the NFT to the caller
  for:
  - what
- id: presalebody
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  lines:
  - 124
  - 152
  has: require(presaleActive, 'Presale has not been started or is over');
  says: presaleMint checks presaleActive, the caps and the price, then mints to the caller
  for:
  - notes
- id: presaleoff
  call: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  fn: presaleActive()(bool)
  is: false
  says: the presale is off at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  fn: owner()(address)
  is: '0x00ac0012984e9230711101456061511b3c5cb4f4'
  says: the owner at the block is 0x00ac0012984e9230711101456061511b3c5cb4f4
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x00ac0012984e9230711101456061511b3c5cb4f4'
  is: 45
  says: the owner has sent 45 transactions, so it is a live account
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x00ac0012984e9230711101456061511b3c5cb4f4'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - what
- id: toggle
  source: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  file: contracts/Squirrels.sol
  lines:
  - 175
  - 178
  has: function togglePresale() public onlyOwner {
  says: togglePresale, onlyOwner, flips the presale on or off
  for:
  - evidence-2
  - what
- id: signer
  call: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  fn: signer()(address)
  is: '0x800f9038bbed306e394ee93d5893d6b6cabee312'
  says: the signer address the contract checks at the block
  for:
  - what
- id: signercode
  code: '0x800f9038bbed306e394ee93d5893d6b6cabee312'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0x800f9038bbed306e394ee93d5893d6b6cabee312'
  is: 0
  says: the signer has sent no transaction at the block
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - evidence-3
- id: presaleminted
  call: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  fn: presaleMintedTotal()(uint256)
  is: 51
  says: 51 presale mints have been paid before the block
  for:
  - evidence-3
- id: no1271
  selector: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: noproxy
  storage: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - action
- id: noupgrade
  selector: '0x5ab3919884531dc742422351dbf9ae19b2b49822'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'EIP-8151: real code makes recovery empty; a delegation recovers; only the account vouches'
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ab39198, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Squirrels (verified, not a proxy): presaleMint recovers the signature with ecrecover and requires
    the constant signer key 0x800f9038bBED306e394ee93d5893D6B6cAbee312 (no setter, no upgrade path); the signed
    hash is keccak256(msg.sender), so buyers send the mint and the signer cannot vouch: PQ-17 INFORMATIONAL migration
    notice, impact liveness, unfixed no-vouch under the lead''s interim on #209. At the block the presale is off
    and the live owner (nonce 45) can turn it on with togglePresale; the signer has no code and nonce 0; the contract
    holds 0 ETH and 51 presale mints have been paid; whose empty. Fix: deploy a new presale contract with another
    signer key before the signer''s account takes real code. Refuter r-5ab39198 agreed; no correction.'
- who: "reader-194"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 card holds: presaleMint's modifier compares ecrecover over keccak256(msg.sender) with the constant signer; buyer sends the call so no-vouch holds; presale off, owner live; signer has no code."
  claims: "7f5527694860104351cd98f1366a29dfa752750dc8b9ea7c4de82c29bfbed0e8"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Buyers submit the presale signature and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "42e8610967cdf758c18938917c362d9d21d68c24b5777eb17e95ffaf77784f05"
related: []
---

## What happens

Presale mints need a signature from a key fixed in code over the buyer's address. If the signer's account takes real code, presale mints fail: buyers lose the mint, the signer does not lose; EIP-7702 works. Buyers send the mint, so the signer cannot vouch. The presale is off; the owner can reopen.

## Evidence

- [presaleMint](https://etherscan.io/address/0x5ab3919884531dc742422351dbf9ae19b2b49822#code) recovers the signature with ecrecover and requires the constant signer key; the signed hash is the caller's address.
- [The signer](https://etherscan.io/address/0x800f9038bBED306e394ee93d5893D6B6cAbee312) has no code and has sent no transaction at the block; the presale is off and the owner can turn it on.
- [The contract](https://etherscan.io/address/0x5ab3919884531dc742422351dbf9ae19b2b49822) holds 0 ETH at the block; 51 presale mints have been paid.

## Reviewer notes

### Mechanism

presaleMint (Squirrels.sol lines 124-152) carries the onlyValidAccess modifier (lines 89-101). The modifier requires hashBytes to equal calculateSenderHash(), the keccak256 of msg.sender (lines 95, 103-107), recovers an address from ecrecover over the Ethereum signed message hash of hashBytes (lines 96-98), and requires it to equal signer (line 99), the constant signer at line 73 (0x800f9038bBED306e394ee93d5893D6B6cAbee312). The constant has no writer; the EIP-1967 implementation slot is empty and the code has no upgrade function. presaleMint then checks presaleActive (line 131), the caps and the price, and mints to msg.sender (line 147). Because the signed hash is keccak256(msg.sender), the buyer whose address is signed is the one who submits the mint; the signer cannot submit a buyer's voucher, and the transaction does not run the signer's code, so the signer cannot write the EIP-8151 vouch slot for it. Under EIP-8151, once the signer's account holds real code, ecrecover returns empty output (address(0) in Solidity), the comparison fails and every presale mint reverts; an EIP-7702 delegation still recovers. At the block presaleActive is false, totalSupply is 146, presaleMintedTotal is 51 and the contract holds 0 ETH; togglePresale (lines 175-178) is onlyOwner and owner 0x00aC0012984e9230711101456061511B3c5cb4F4 has sent 45 transactions and holds no code, so the presale can be switched back on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the contract has no isValidSignature selector and the modifier only calls ecrecover (lines 95-99).
- Ruled out: a way to replace the signer: it is a constant (line 73); the EIP-1967 implementation slot is empty and the code has no upgrade function.
- Ruled out: a break with nobody migrating: the recovery uses Solidity's ecrecover built-in, which forwards all gas; no fixed gas amount is set.
- Ruled out: a signature another party already holds and acted on: the signature is checked in the same presaleMint call that mints (lines 124-152).
- Ruled out: the presale path closed for good: it is off at the block, but togglePresale (lines 175-178) is onlyOwner and the owner has sent 45 transactions and has no code.
- Ruled out: the signer's own account sending presaleMint: the hash must equal keccak256(msg.sender) (line 95), so the signer can only mint with a signature over its own address, for itself; a buyer's voucher names the buyer, only the buyer can submit it, and the buyer cannot make the signer's account vouch.
- Ruled out: coverage by the amended text: the buyer sends the call with the signer's voucher and cannot make it vouch; buyers lose the mint, the signer does not lose; unfixed third-party (#3442, #3437; #4368).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
