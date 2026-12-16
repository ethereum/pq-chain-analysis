---
id: lrdclaim-9046f564-rotate-signer-before-migrating
format: 2
title: LRDClaim stops accepting its verifier key once that signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the verifier account takes real code; the owner can replace the stored key with changeVerifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9046f564a747dd562492944d5500d64556d9537b'
  name: LRDClaim
  code: verified
  code_url: https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code
  copies: 2
  family: 3ae8d634be8c6a84014b38a5ce4306d5
  upgradeable: 'no'
  admin: '0x7f5d1e62c5fbbebf384de9cda9204e3c60761046'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier key with changeVerifier before the verifier account takes real code; an EIP-7702 delegation
  still works.
evidence_level: source
checks:
- id: stored
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 987
  has: VerifierParams storage params = verifierParams[_verifierKey];
  says: exchangeLrd loads the stored verifier record for the given verifier id
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 996
  has: address recover = ecrecover(hash, _v, _r, _s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 998
  has: 'require(recover == params.verifier, "Lrd: Verification failed about exchangeLrd");'
  says: the recovered address must equal the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: amount
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 985
  has: 'require(_amount > 0, "Lrd: Amount to exchange should be greater than 0");'
  says: the exchange amount must be positive
  for:
  - what
- id: balancecheck
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 1003
  has: 'require(_token.balanceOf(bank) >= _amount, "Lrd: There is not enough balance to export");'
  says: the bank wallet must hold enough LRD for the exchange
  for:
  - what
- id: banktransfer
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  lines:
  - 1002
  - 1004
  has: _token.safeTransferFrom(bank, msg.sender, _amount);
  says: the contract sends LRD from the bank wallet to the caller
  for:
  - what
- id: change
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 1063
  has: function changeVerifier(uint256 _verifierKey, address _verifier, bool _statu, uint256 _cdTime, uint256 _maxWithdrawNum,
    uint256 _totalWithdrawAmount) external onlyOwner
  says: changeVerifier is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setverifier
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 1069
  has: params.verifier = _verifier;
  says: changeVerifier writes the new verifier address into the stored record
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 1091
  has: function addVerifier(address _verifier, uint256 _cdTime, uint256 _maxWithdrawNum, uint256 _totalWithdrawAmount)
    external onlyOwner
  says: addVerifier is owner-only
  for:
  - evidence-2
- id: addset
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 1098
  has: params.verifier = _verifier;
  says: addVerifier writes the new verifier address into a new stored record
  for:
  - evidence-2
- id: changebank
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 1108
  has: function changeBank(address _bank) external onlyOwner
  says: changeBank lets the owner point the contract at another bank wallet
  for:
  - what
- id: onlyowner
  source: '0x9046f564a747dd562492944d5500d64556d9537b'
  file: LRDClaim.sol
  line: 145
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: the onlyOwner guard requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9046f564a747dd562492944d5500d64556d9537b'
  fn: owner()(address)
  is: '0x7f5d1e62c5fbbebf384de9cda9204e3c60761046'
  says: the owner at the block is 0x7f5d1e62c5fbbebf384de9cda9204e3c60761046
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x7f5d1e62c5fbbebf384de9cda9204e3c60761046'
  is: contract
  says: the owner is a contract
  for:
  - action
  - justification
  - what
- id: ownersafe
  call: '0x7f5d1e62c5fbbebf384de9cda9204e3c60761046'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner contract is a Gnosis Safe version 1.3.0
  for:
  - action
  - justification
  - what
- id: ownerthreshold
  call: '0x7f5d1e62c5fbbebf384de9cda9204e3c60761046'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe requires 3 confirmations
  for:
  - action
  - justification
  - what
- id: verifier
  call: '0x9046f564a747dd562492944d5500d64556d9537b'
  fn: verifierParams(uint256)(address,bool,uint256,uint256,uint256)
  args:
  - 1
  is:
  - '0x68d239c712b88a862168c561ee144a870f72135d'
  - true
  - 86400
  - 1000000
  - 1000000000000000000000000
  says: verifier id 1 holds 0x68d239c712b88a862168c561ee144a870f72135d and is active
  for:
  - action
  - evidence-3
  - what
- id: verifiercode
  code: '0x68d239c712b88a862168c561ee144a870f72135d'
  is: empty
  says: the stored verifier account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: bank
  call: '0x9046f564a747dd562492944d5500d64556d9537b'
  fn: bank()(address)
  is: '0x486cc3d84a2da9747ee2914666c3981927b963c6'
  says: the bank wallet at the block is 0x486cc3d84a2da9747ee2914666c3981927b963c6
  for:
  - evidence-3
  - what
- id: lrd
  call: '0x9046f564a747dd562492944d5500d64556d9537b'
  fn: lrd()(address)
  is: '0xa83e93de372654fb9278bd018a0ac2b4e69f157f'
  says: the LRD token contract is 0xa83e93de372654fb9278bd018a0ac2b4e69f157f
  for:
  - evidence-3
  - what
- id: lrdbal
  call: '0xa83e93de372654fb9278bd018a0ac2b4e69f157f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x486cc3d84a2da9747ee2914666c3981927b963c6'
  is: 0
  says: the bank wallet holds 0 LRD at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xa83e93de372654fb9278bd018a0ac2b4e69f157f'
  fn: symbol()(string)
  is: LRD
  says: the token's symbol is LRD
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9046f564a747dd562492944d5500d64556d9537b'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: code
  code: '0x9046f564a747dd562492944d5500d64556d9537b'
  is: contract
  bytes: 10915
  says: the address is a plain contract of 10,915 bytes, not a delegation
  for:
  - notes
- id: eip1967
  storage: '0x9046f564a747dd562492944d5500d64556d9537b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero; the address is not a proxy
  for:
  - notes
- id: no1271
  selector: '0x9046f564a747dd562492944d5500d64556d9537b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: no1271legacy
  selector: '0x9046f564a747dd562492944d5500d64556d9537b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the contract has no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: gasall
  bytecode: '0x9046f564a747dd562492944d5500d64556d9537b'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call forwards all remaining gas with GAS STATICCALL
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9046f564-1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LRDClaim 0x9046f564: exchangeLrd (LRDClaim.sol 984-1010) recovers with ecrecover (996) and requires
    recover == params.verifier (998), a stored key the owner replaces via changeVerifier (1063-1069) and adds via
    addVerifier (1091-1098), both onlyOwner (145); owner() at the block is 0x7f5d1e62c5fbbebf384de9cda9204e3c60761046,
    a Gnosis Safe 1.3.0 with threshold 3 (live). PQ-17 INFORMATIONAL migration notice: the verifier key holder rotates
    before its account takes real code; an EIP-7702 delegation still works. At the block the bank wallet holds 0
    LRD and the contract 0 ETH, so exchanges revert at the balance check (1003); the owner can change the bank (1108),
    so the path is dormant, not closed. No ERC-1271 selector; ecrecover forwards all gas; stored verifier 0x68d239c712b88a862168c561ee144a870f72135d
    has no code. Refuter agreed; card check accepted. No corrections.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: exchangeLrd recovers with ecrecover (LRDClaim.sol 996) and requires the recovery to equal params.verifier (998), a stored key that changeVerifier (1063-1069) and addVerifier (1091-1098) replace, both onlyOwner behind a live Safe 1.3.0 owner (threshold 3). The stored verifier has no code at the block; the bank holds 0 LRD so the path is dormant and the owner can change the bank; no ERC-1271 selector exists. Pattern PQ-17 and migration-notice INFORMATIONAL fit; no other finding for this address."
  claims: "d0a1a428e44c05320005359b383e6235a76c95cc389be9cf8de8a717e096f1f9"
related: []
---

## What happens

LRDClaim releases LRD from its bank wallet on a signature by its stored verifier key. When the verifier account takes real code, ecrecover returns nothing and exchanges revert until the owner replaces the key. At this block the bank holds no LRD, so exchanges fail; the owner can change the bank.

## Evidence

- The [verified source](https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code) recovers the signer with ecrecover and requires it to equal the verifier stored for that id.
- [changeVerifier](https://etherscan.io/address/0x9046f564a747dd562492944d5500d64556d9537b#code) and addVerifier are owner-only and replace or add a stored verifier key.
- At the block the stored verifier [0x68d2…](https://etherscan.io/address/0x68d239c712b88a862168c561ee144a870f72135d) has no code and the bank wallet holds 0 LRD.

## Reviewer notes

### Mechanism

exchangeLrd (LRDClaim.sol lines 984-1010) loads params = verifierParams[_verifierKey] (987), requires params.statu (988), hashes _verifierKey, _amount, msg.sender, address(this), block.chainid and nonce[msg.sender] with the Ethereum signed-message prefix (993-995), recovers with ecrecover(hash, _v, _r, _s) (996) and requires recover == params.verifier (998). It then sends LRD from bank to msg.sender with safeTransferFrom (1002-1004). The constructor sets key 1's verifier; changeVerifier, onlyOwner (1063-1075, assignment at 1069), replaces it and addVerifier, onlyOwner (1091-1105), adds a key; onlyOwner requires owner() == msg.sender (145). At block 26,438,999 owner() is 0x7f5d1e62c5fbbebf384de9cda9204e3c60761046, a Gnosis Safe 1.3.0 with threshold 3; verifierParams(1) is (0x68d239c712b88a862168c561ee144a870f72135d, true, 86400, 1000000, 1e24) and that verifier has no code. bank() is 0x486cc3d84a2da9747ee2914666c3981927b963c6, lrd() is 0xa83e93de372654fb9278bd018a0ac2b4e69f157f (symbol LRD), lrd.balanceOf(bank) is 0 and the contract's ETH balance is 0, so exchangeLrd reverts at its balance check (1003); the owner can point bank elsewhere with changeBank, onlyOwner (1108).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: exchangeLrd compares only the ecrecover result (lines 996-998), and the contract has neither isValidSignature selector (no1271, no1271legacy).
- Ruled out: a fixed gas amount or sender gas failure: the ecrecover call forwards all remaining gas (gasall), and the dossier lists no replay for this address.
- Ruled out: a signature re-checked later by another party: the signature is presented in the same call that verifies it, and the caller receives the LRD.
- Ruled out: a user's own exit: the recovered signer is the stored verifier, not the caller; the caller only supplies the signature.
- Ruled out: a path closed for good: the bank wallet holds no LRD and the contract holds no ETH at the block (eth, lrdbal), so exchanges fail now, but the owner can change the bank (changebank) and replace or add a verifier key (change, add, owner); dormant, not closed.
- Ruled out: a dead owner: owner() is a contract (ownercode), a Safe 1.3.0 (ownersafe) with threshold 3 (ownerthreshold), so it can execute transactions.
- Ruled out: an implementation or proxy never used on its own: the address is a plain contract of 10,915 bytes (code), the EIP-1967 implementation slot is zero (eip1967), constructor state is set (verifier), and owner() is nonzero (owner).
- Ruled out: the stored verifier already has code: the verifier account has empty code at the block (verifiercode).
- Ruled out: other copies: the header counts 2 addresses running this code; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
