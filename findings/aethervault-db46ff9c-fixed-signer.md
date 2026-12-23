---
id: aethervault-db46ff9c-fixed-signer
format: 2
title: Signed euro token mints stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the key is fixed, and the users who submit its
  approvals lose.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  name: AetherVault
  code: verified
  code_url: https://etherscan.io/address/0xdb46ff9c091c201ee9d31e415290c032e86238dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00934bc37956354288d0d1622086c7f0e7152e97'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract whose signer can be replaced and direct users to it before the signer's account takes
  real code.
evidence_level: source
checks:
- id: mint
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 32
  has: function mintWithBankProof(string calldata bankRef, uint256 amount, bytes calldata sig) external {
  says: users call this with a signed bank reference; it is not reserved for the operator
  for:
  - evidence-3
  - justification
  - what
- id: mint-proof
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 33
  has: _verifyProof(bankRef, amount, sig);
  says: the mint runs the signature check first
  for:
  - evidence-3
  - what
- id: mint-to
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 34
  has: _mint(msg.sender, amount);
  says: the mint follows the signature check
  for:
  - evidence-3
- id: loan
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 38
  has: function requestLoan(string calldata bankRef, uint256 collateral, uint256 loanAmount, bytes calldata sig)
    external {
  says: users call this with a signed bank reference; it is not reserved for the operator
  for:
  - what
- id: loan-proof
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 39
  has: _verifyProof(bankRef, collateral, sig);
  says: the loan request runs the same signature check first
  for:
  - what
- id: collateral
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 40
  has: transferFrom(msg.sender, address(this), collateral);
  says: the collateral the contract handles comes from the user who calls
  for:
  - whose
- id: unused
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 46
  has: require(!processedReferences[bankRef], "Reference already used");
  says: besides the signature, the check refuses only a bank reference already used
  for:
  - what
- id: recover
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 51
  has: address signer = ECDSA.recover(messageHash.toEthSignedMessageHash(), sig);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 53
  has: require(signer == oracleAddress, "Invalid Oracle signature");
  says: the call reverts unless the recovered address is the oracle address
  for:
  - evidence-1
  - justification
  - what
- id: library
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and no fixed gas amount
  for:
  - notes
- id: fixed
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 13
  has: address public immutable oracleAddress;
  says: the trusted address is immutable
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: bon.sol
  line: 29
  has: oracleAddress = _oracle;
  says: the trusted address is set in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-owner
  source: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 84
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand over ownership, which does not change the oracle address
  for:
  - notes
- id: key
  call: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  fn: oracleAddress()(address)
  is: '0x00934bc37956354288d0d1622086c7f0e7152e97'
  says: the trusted signer at the block
  for:
  - action
  - what
- id: owner
  call: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  fn: owner()(address)
  is: '0x00934bc37956354288d0d1622086c7f0e7152e97'
  says: the owner is the same account as the trusted signer
  for:
  - action
- id: signer-code
  code: '0x00934bc37956354288d0d1622086c7f0e7152e97'
  is: empty
  says: the signer's account has no code at the block, so its signatures still recover
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x00934bc37956354288d0d1622086c7f0e7152e97'
  is: 284
  says: the signer's account has sent 284 transactions
  for:
  - notes
- id: supply
  call: '0xdb46ff9c091c201ee9d31e415290c032e86238dc'
  fn: totalSupply()(uint256)
  is: 0
  says: no AEUR exists at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-db46ff9c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed"
  claims: "140d6ef0abfc4360252891af1e545b1c14dd5351887727588dbad21e278ad4d1"
related: []
---

## What happens

Users mint AEUR or record a loan by submitting a bank reference signed by one key fixed in the code. If that key's account takes real code, both calls revert, and users cannot make the account vouch for its signature. Both calls are open today, but no AEUR exists.

## Evidence

- [_verifyProof](https://etherscan.io/address/0xdb46ff9c091c201ee9d31e415290c032e86238dc#code) recovers the signer with ECDSA and reverts unless it is the oracle address.
- [oracleAddress](https://etherscan.io/address/0xdb46ff9c091c201ee9d31e415290c032e86238dc#code) is immutable and set in the constructor, so no function can replace it.
- [mintWithBankProof](https://etherscan.io/address/0xdb46ff9c091c201ee9d31e415290c032e86238dc#code) is called by users with the signature; it checks it, then mints.

## Reviewer notes

### Mechanism

mintWithBankProof (lines 32-36) and requestLoan (lines 38-43) are called by users and are not reserved for the operator. Each calls _verifyProof (lines 45-56), which rejects a used bank reference, recovers the signer with ECDSA.recover, and requires it to equal oracleAddress. That address is immutable (line 13) and set in the constructor (line 29). The contract is not a proxy and has no upgrade path. If the oracle's account takes real code, the recovery returns the zero address, the ECDSA library reverts, and both functions stop; an EIP-7702 delegation keeps working. The submitting user loses the mint or loan record and cannot make the oracle's account vouch, so the amended text does not cover it. At the block the oracle is the same account as the owner, has no code and has sent 284 transactions. The path is open: the contract has no pause, cap or deadline. No AEUR exists at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a code-size branch for a signer with code: _verifyProof has none (lines 45-56).
- Ruled out: a function that replaces the signer: oracleAddress is immutable, and the owner's functions only transfer or renounce ownership.
- Ruled out: a mint without a signature: the contract calls _mint only in mintWithBankProof (line 34), after the signature check; its constructor mints nothing.
- Ruled out: a closed path: neither function has a pause, a cap or a deadline, and the signer's account has no code at the block.
- Ruled out: coverage because the operator sends the call: users send these calls themselves; neither function is reserved for the operator.
- Ruled out: a signature relied on at one step and checked later (a rated finding): the check and the mint or loan record happen in the same call.
- Ruled out: a fixed gas amount for the recovery: the library calls ecrecover the ordinary way, without a gas figure.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
