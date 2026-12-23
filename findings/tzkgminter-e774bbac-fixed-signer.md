---
id: tzkgminter-e774bbac-fixed-signer
format: 2
title: Minter vouchers fail for buyers once the validator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the validator's account has no real code; this minter cannot take another validator.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  name: TZKGMinter
  code: verified
  code_url: https://etherscan.io/address/0xe774bbacaad2915f3db4d1bb798523c610a33532#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92bb540b18e0a8d3b30f23cbe12244025a3ebf64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the validator''s account free of real code: this minter cannot take another validator.'
evidence_level: source
checks:
- id: src-decl
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: TZKGMinter.sol
  line: 13
  has: address public validator;
  says: validator is a stored address
  for:
  - what
- id: src-set
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: TZKGMinter.sol
  line: 16
  has: validator = _validator;
  says: the constructor sets validator, the only line that writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-mint
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: TZKGMinter.sol
  lines:
  - 19
  - 25
  has: function mint(
  says: mint is public and takes the voucher from its caller
  for:
  - what
- id: src-recover
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: TZKGMinter.sol
  line: 29
  has: address signer = recover(
  says: mint recovers the signer of the voucher
  for:
  - what
- id: src-compare
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: TZKGMinter.sol
  line: 38
  has: 'require(signer == validator, "Minter: invalid signature");'
  says: mint accepts the voucher only when the recovered address is validator
  for:
  - evidence-1
  - what
- id: src-mint-to
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: TZKGMinter.sol
  line: 40
  has: IERC721Mintable(contractAddress).mint(_msgSender(), tokenId);
  says: mint calls the NFT contract to mint the token to the caller
  for:
  - what
- id: src-ecdsa
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: TZKGMinter.sol
  line: 53
  has: ECDSA.recover(
  says: the recovery is plain ECDSA
  for:
  - what
- id: src-owner-set
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: Ownable.sol
  line: 73
  has: _owner = newOwner;
  says: an ownership transfer writes only the owner
  for:
  - what
- id: ecdsa-zero
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: ECDSA.sol
  line: 174
  has: if (signer == address(0)) {
  says: a zero recovery counts as a failure
  for:
  - what
- id: ecdsa-throw
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: ECDSA.sol
  line: 104
  has: _throwError(error);
  says: the recover call reverts on that failure
  for:
  - what
- id: ecdsa-revert
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: the invalid-signature failure reverts
  for:
  - what
- id: ecrecover-gas
  source: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  file: ECDSA.sol
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with no gas amount of its own
  for:
  - what
- id: validator-now
  call: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  fn: validator()(address)
  is: '0x414e66007EdD6C4F2Fb47cE5E5E5CF5E6fF4c92A'
  says: the validator at the block
  for:
  - what
- id: no-setter
  selector: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  fn: setValidator(address)
  absent: true
  says: the code has no setValidator(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade
  selector: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo(address)
  for:
  - action
  - what
- id: no-proxy
  storage: '0xe774bbacaad2915f3db4d1bb798523c610a33532'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: signer-code
  code: '0x414e66007edd6c4f2fb47ce5e5e5cf5e6ff4c92a'
  is: empty
  says: the validator's account has no code at the block
  for:
  - evidence-2
  - justification
- id: signer-nonce
  nonce: '0x414e66007edd6c4f2fb47ce5e5e5cf5e6ff4c92a'
  is: 0
  says: the validator's account has sent no transaction at the block
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e774bbac, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TZKGMinter (verified, not a proxy): mint is public payable and requires a voucher signature recovering
    with ECDSA to validator, set only in the constructor (no setter, no upgrade, no ERC-1271); passing mints the
    NFT to the caller. Buyers submit the voucher and cannot make the key vouch, so unfixed: third-party, whose users,
    impact liveness. Validator account has no code and nonce 0 at the block; the minter''s own checks are the only
    ones read, and whether a given NFT contract lets it mint is not claimed. Refuter agreed with no objection.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: mint is public and requires an ECDSA voucher recovering to the fixed validator; buyers submit it and cannot make the key vouch."
  claims: "850f2b336339786c019821dd9f7b4bad996254b53abcfc4a591102661eb29420"
related: []
---

## What happens

Each mint needs a voucher the validator signed for its buyer, checked with plain ECDSA. Only the constructor sets the validator; no function replaces it, and the owner cannot change it. If the validator's account takes real code, buyers' vouchers fail; their mint calls nothing on that account.

## Evidence

- [The minter's code page](https://etherscan.io/address/0xe774bbacaad2915f3db4d1bb798523c610a33532#code): the validator is set in line 16 and checked in line 38.
- [The validator's account](https://etherscan.io/address/0x414e66007edd6c4f2fb47ce5e5e5cf5e6ff4c92a): no code and no transaction at the block, so its vouchers recover today.

## Reviewer notes

### Mechanism

mint (lines 19-41) requires a deadline in the future and that msg.value equals the price (lines 26-27), then recovers the signer of the voucher with recover (lines 43-66), which runs ECDSA.recover on the Ethereum-signed hash of the chain, the contract, the token, the caller, the price and the deadline (line 53). Line 38 requires the recovered address to equal validator. validator is a storage variable that only the constructor writes (line 16); withdraw (lines 96-98) moves ETH to the owner, and the inherited transferOwnership writes only the owner (Ownable line 73). ECDSA.recover reverts on a zero result (ECDSA lines 174 and 104, then line 27), so a validator with real code makes every mint revert. The ecrecover call passes all the gas it is given (ECDSA line 173), so no fixed gas amount is the cause, and warming the validator does not help a signer with real code. mint calls only the NFT contract (line 40), so the mint call cannot make the validator's account vouch. Unfixed, third-party: the buyer sends the voucher, pays the price and loses the mint; the validator does not send the transaction. Today the validator has no code and nonce 0, so its vouchers recover. The minter's own checks are the only ones read here: whether a given NFT contract lets this minter mint is not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Gas: the recovery passes all the gas it is given (ECDSA line 173), so no fixed gas amount is the cause; a warm signer with real code still recovers nothing.
- Ruled out: Vouch: mint calls only the NFT contract (line 40), so the mint call cannot make the validator's account vouch; what the account's own code would run is not known.
- Ruled out: Setters and upgrades: setValidator(address), upgradeTo(address) and the EIP-1967 implementation slot are absent or empty; the only write to validator is line 16.
- Ruled out: Owner: withdraw moves ETH only (line 97); transferOwnership writes the owner only (Ownable line 73).
- Ruled out: Signature scheme: ECDSA only, with no contract-signature branch (line 53).
- Ruled out: Copies: the dossier lists none and the row names one address; the minter's value is 0 by the tool's read.
- Ruled out: Not established: whether any NFT contract grants this minter the right to mint, and whether anyone still sells through it; the card says neither.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
