---
id: shonkytowndirtyfingers-01208426-fixed-signer
format: 2
title: ShonkyTown DirtyFingers mints stop if the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is a constant, so no function can replace
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x012084263ce946d150f53bfe0a4927f209295318'
  name: ShonkytownDirtyfingers
  code: verified
  code_url: https://etherscan.io/address/0x012084263ce946d150f53bfe0a4927f209295318#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb9e1725ac55960ffe98be24f1ca32028c2e8346'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code while minting is open; the contract cannot replace that
  key.
evidence_level: source
checks:
- id: constant
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ShonkytownDirtyfingers.sol
  line: 22
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the mint signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ShonkytownDirtyfingers.sol
  line: 71
  has: uint256 _timestamp, uint8 v, bytes32 r, bytes32 s) public payable {
  says: 'mint is public with no caller modifier: whoever mints submits the voucher'
  for:
  - evidence-1
  - what
- id: call
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ShonkytownDirtyfingers.sol
  line: 68
  has: return ECDSA.recover(
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
- id: compare
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ShonkytownDirtyfingers.sol
  line: 77
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: mint reverts unless the recovered signer is the constant key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlymint
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ShonkytownDirtyfingers.sol
  line: 82
  has: _mintAnElement(_to, _tokensURI[i]);
  says: tokens are created inside mint, after the signer check; this is the one call of the private minting function
  for:
  - what
- id: cap
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ShonkytownDirtyfingers.sol
  line: 73
  has: require(maxSupply >= _tokenIdTracker.current() + _tokensURI.length, "SoldOut");
  says: mint checks the token counter against the supply cap
  for:
  - what
- id: recover
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ECDSA.sol
  lines:
  - 172
  - 173
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  for:
  - justification
  - what
- id: throws
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ECDSA.sol
  line: 190
  has: _throwError(error);
  says: recover reverts on an invalid signature
  for:
  - what
- id: minted
  storage: '0x012084263ce946d150f53bfe0a4927f209295318'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000ab9'
  says: the token counter is 2,745
  for:
  - action
  - what
- id: supply
  storage: '0x012084263ce946d150f53bfe0a4927f209295318'
  slot: '0xa'
  is: '0x0000000000000000000000000000000000000000000000000000000000001388'
  says: the supply cap is 5,000
  for:
  - action
  - what
- id: setcap
  source: '0x012084263ce946d150f53bfe0a4927f209295318'
  file: ShonkytownDirtyfingers.sol
  line: 50
  has: function setMaxSupply(uint256 _maxSupply) public onlyOwner {
  says: the owner can change the supply cap
  for:
  - notes
- id: owner
  call: '0x012084263ce946d150f53bfe0a4927f209295318'
  fn: owner()(address)
  is: '0xfb9e1725ac55960ffe98be24f1ca32028c2e8346'
  says: the owner is set
  for:
  - notes
- id: ownercode
  code: '0xfb9e1725ac55960ffe98be24f1ca32028c2e8346'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: signercode
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: the signer's account has no code, so its vouchers recover today
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: 0
  says: the signer's account has sent no transactions
  for:
  - evidence-2
- id: no1271
  bytecode: '0x012084263ce946d150f53bfe0a4927f209295318'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01208426, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Shonkytown''s NFT mints only on vouchers of a constant signer; minters submit them and nothing
    replaces the key, so unfixed third-party (the owner''s ruling of 2026-12-19). PQ-17 INFORMATIONAL, liveness.
    The path is open: 2,745 of 5,000 are minted. The refuter agrees; no corrections.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Shonkytown's NFT mints only on vouchers of a constant signer; minters submit them and nothing replaces the key, so unfixed third-party (the owner"
  claims: "55e283676285049cfad061233c5fde61ac54869b9e7febb169cfcd81d9df7c5d"
related: []
---

## What happens

This NFT collection mints only with a voucher signed by one key fixed in its code. So far 2,745 of 5,000 tokens are minted. If the signer's account takes real code, minting stops: minters send the voucher and cannot make that account vouch for it. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x012084263ce946d150f53bfe0a4927f209295318#code) recovers the voucher's signer with ECDSA and requires it to equal a constant address; anyone can call it.
- [The signer's account](https://etherscan.io/address/0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775) has no code and has sent no transactions.

## Reviewer notes

### Mechanism

mint (ShonkytownDirtyfingers.sol 71-94) is public and payable with no caller check. Its guards, in order: a price of 0 per token (72), the supply cap (73), at least one token (74), the recovered signer equal to the constant SignerAddress (76-77), and a voucher timestamp no older than 300 seconds (79). signatureSignerMint (67-69) hashes the voucher and calls OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero (ECDSA.sol 171-174, 189-190). Under EIP-8151 a signer with real code recovers to nothing, so mint reverts. State at the block: _tokenIdTracker (slot 7) is 2,745 and maxSupply (slot 10) is 5,000; the owner, an account without code, can change the cap with setMaxSupply (50-52). There is no pause or sale flag, so the contract's own guards leave the path open; whether the signer still issues vouchers is not known. The key is a private constant (22) and the contract is not a proxy, so only a new deployment changes it. Amended text: the minter sends the voucher and loses the mint, and only the signer's own code can vouch, which the minter does not control: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: mint compares the ECDSA result only (lines 76-77) and the 1626ba7e selector is absent.
- Ruled out: a setter or an upgrade for the key: SignerAddress is a constant; the contract's owner functions are revealCollection, setMaxSupply and Ownable's, and none touches it; the address is not a proxy.
- Ruled out: a mint without a voucher: _mintAnElement is private and called only from mint (line 82); the contract has no owner mint.
- Ruled out: a closed path: 2,255 tokens are left under the cap, and the 300-second window belongs to each voucher, not to the sale.
- Ruled out: a key that is unset or already has code: the account has no code; nonce 0 fits a key that signs off chain and it is presumed live.
- Ruled out: a fixed gas amount: ECDSA uses Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a voucher another party acted on earlier (a rated finding): the voucher is checked in the same call that uses it, and a failed mint returns any payment.
- Ruled out: tokens already minted: transfers and approvals are ERC-721 calls that check no signature.
- Ruled out: what the address holds: the tool read ETH and priced tokens only, so the card makes no claim about holdings. Who holds the signing key is not shown by the source.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
