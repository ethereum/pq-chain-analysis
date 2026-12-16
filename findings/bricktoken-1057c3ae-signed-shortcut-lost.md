---
id: bricktoken-1057c3ae-signed-shortcut-lost
format: 2
title: BrickToken holders whose accounts take real code lose permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  name: BrickToken
  code: verified
  code_url: https://etherscan.io/address/0x1057c3ae99810208ef519e0ff817b316fa1da83e#code
  copies: 4
  family: c2c76ea05532a43249cc5ea628b5ed3f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: code
  code: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  is: contract
  bytes: 10809
  says: this address runs 10,809 bytes of its own token code
  for:
  - notes
- id: proxy-slot
  storage: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: this address is not a proxy'
  for:
  - notes
- id: no-upgrade
  selector: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: init-slot
  storage: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  slot: 0
  is: 0
  says: 'storage slot 0 is zero: the initializer flag is unset'
  for:
  - evidence-3
  - what
- id: name
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: name()(string)
  is: ''
  says: 'the token name is empty: the initializer never ran'
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: symbol()(string)
  is: ''
  says: 'the token symbol is empty: the initializer never ran'
  for:
  - evidence-3
  - what
- id: decimals
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: decimals()(uint8)
  is: 0
  says: 'decimals is zero: the initializer never ran'
  for:
  - notes
- id: supply
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: init-fn
  selector: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: initialize(string,string,uint8,uint256)
  says: the public initializer function is in the code
  for:
  - evidence-3
  - what
- id: init-open
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: contracts/BrickToken.sol
  lines:
  - 23
  - 28
  has: public initializer {
  says: initialize is public and guarded only by the one-time initializer modifier
  for:
  - evidence-3
  - what
- id: init-body
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: contracts/BrickToken.sol
  lines:
  - 23
  - 41
  has: function initialize( string memory name, string memory symbol, uint8 __decimals, uint256 amount ) public
    initializer { __Context_init_unchained(); __ERC20_init_unchained(name, symbol); __ERC20Burnable_init_unchained();
    __Pausable_init_unchained(); __ERC165_init_unchained(); __AccessControl_init_unchained(); __ERC20Votes_init_unchained();
    _setupRole(DEFAULT_ADMIN_ROLE, msg.sender); _setupRole(PAUSER_ROLE, msg.sender); _mint(msg.sender, amount);
    _decimals = __decimals; }
  says: the whole initializer body calls no EIP-712 or permit init and mints to the caller
  for:
  - notes
- id: init-mint
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: contracts/BrickToken.sol
  line: 39
  has: _mint(msg.sender, amount);
  says: initialize mints the requested amount to the caller
  for:
  - notes
- id: init-mod
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  lines:
  - 31
  - 38
  has: 'require(_initializing || !_initialized, "Initializable: contract is already initialized");'
  says: the initializer modifier allows the first call while the flag is unset
  for:
  - what
- id: init-call
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  data: '0x253279ad000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000004546573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000035453540000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: 'initialize succeeds from an arbitrary address at the block: anyone can still set it up'
  for:
  - evidence-3
  - what
- id: permit-sel
  selector: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: deleg-sel
  selector: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the delegateBySig function
  for:
  - evidence-2
  - what
- id: approve-sel
  selector: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-1
  - what
- id: delegate-sel
  selector: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: delegate(address)
  says: the code has a direct delegate function
  for:
  - action
  - evidence-2
  - what
- id: permit-hash
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 58
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline));
  says: permit hashes the permit struct with the stored type hash and the holder's nonce
  for:
  - notes
- id: permit-recover
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: on a match permit sets the holder's allowance
  for:
  - what
- id: deleg-recover
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 155
  - 160
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: deleg-nonce
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 161
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig requires the signer's next nonce
  for:
  - notes
- id: deleg-use
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 162
  has: return _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 137
  - 140
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 139
  - 141
  has: return _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegation with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-ecrecover
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly
  for:
  - justification
  - what
- id: ecdsa-zero
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 173
  has: if (signer == address(0)) {
  says: an empty recovery answer is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the recovery with this reason
  for:
  - what
- id: ecdsa-revert
  source: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 182
  - 190
  has: _throwError(error);
  says: recover reverts when the recovery fails
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: domain
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x9c054ff9a17d4e3b46afa538ea54bbb73776c6371a5be370d509c49114705862'
  says: the domain separator is the hash of the type with zero name and version hashes
  for:
  - notes
- id: permit-valid
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001cd26d78d6fae1943fab2ae56f5a19ac2425b49d1a16c85aced96c197e0267d2eb17e3be1f4b259a86ce1ee35c8148a3a590a460e05b1ed94d4ef861191d4845ed'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a permit signed by a fresh key over the contract's own digest succeeds at the block
  for:
  - notes
- id: permit-mismatch
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001cd26d78d6fae1943fab2ae56f5a19ac2425b49d1a16c85aced96c197e0267d2eb17e3be1f4b259a86ce1ee35c8148a3a590a460e05b1ed94d4ef861191d4845ed'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature naming another holder reverts with the invalid-signature reason
  for:
  - notes
- id: permit-standard
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001bfff4e4f4351f010aea7540bdd0e67941b165ef300195a9557ada4de02f8b799644afdb085758d4126036aba5c0646f4d72c7c4b0aedda14926d2d395e212ac28'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a standard EIP-2612 digest with name empty and version 1 reverts
  for:
  - notes
- id: deleg-valid
  call: '0x1057c3ae99810208ef519e0ff817b316fa1da83e'
  data: '0xc3cda52000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000001b4a16586b745ffae2c9c9443973264b3a26bd00ac2d637859f10e14bfbc75aebe23a7d8e4edf612ad20306f04ac7faea4316c7db96bdeaf90e2b6cf3dc50a04b4'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a delegateBySig signed by a fresh key over the contract's own digest succeeds at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1057c3ae, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: BrickToken permit and delegateBySig recover with ECDSA (no ERC-1271
    path) beside direct approve and delegate; contract never initialized and initialize is open, but it holds nothing,
    has no supply, no users and no proxy, so settled as a notice and says nothing of the open initializer'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: permit and delegateBySig recover with ECDSA and compare to the holder with no ERC-1271 path, approve and delegate are direct, the contract is uninitialized with an open initialize, and all 39 checks pass."
  claims: "10f5ec5d0cf83a0cfec06bcc4cf3cb088e9c6f6c0fb9c547501d14f2d8951d79"
related: []
---

## What happens

The token's permit and delegateBySig recover a holder's ECDSA signature; approve and delegate act directly. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working. It was never initialized: no name, symbol or supply, and anyone can call initialize.

## Evidence

- [permit](https://etherscan.io/address/0x1057c3ae99810208ef519e0ff817b316fa1da83e#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the allowance directly.
- [delegateBySig](https://etherscan.io/address/0x1057c3ae99810208ef519e0ff817b316fa1da83e#code) recovers the signer with ECDSA and delegates that signer's votes; delegate acts directly.
- The [contract](https://etherscan.io/address/0x1057c3ae99810208ef519e0ff817b316fa1da83e#code) was never initialized: name, symbol and supply are empty, and anyone can call initialize.

## Reviewer notes

### Mechanism

BrickToken is an OpenZeppelin upgradeable ERC-20 with votes and permit, not a proxy. permit (draft-ERC20PermitUpgradeable.sol 47-66) hashes with the holder's nonce (line 58), recovers the signer with ECDSAUpgradeable.recover (line 62), requires signer == owner (line 63) and calls _approve (line 65). delegateBySig (ERC20VotesUpgradeable.sol 146-163) recovers the signer with ECDSAUpgradeable.recover (lines 155-160), checks its nonce (line 161) and calls _delegate(signer, delegatee) (line 162). approve (ERC20Upgradeable.sol 137-140) and delegate (ERC20VotesUpgradeable.sol 139-141) act for _msgSender(). tryRecover calls ecrecover (ECDSAUpgradeable.sol line 170) and treats zero as InvalidSignature (line 171); recover reverts (lines 182-190). Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert for that holder; an EIP-7702 delegation still recovers. At block 26,438,999 it is uninitialized: slot 0 is zero, name, symbol, decimals and totalSupply are empty or zero; initialize (BrickToken.sol 23-41) is public and succeeds from an arbitrary address, minting to the caller. The initializer calls lines 29-35's unchained initializers and no EIP-712 or permit init, so the permit type hash and name and version hashes stay zero: DOMAIN_SEPARATOR() is 0x9c054ff9a17d4e3b46afa538ea54bbb73776c6371a5be370d509c49114705862, a type-hash-0 permit succeeds and a standard EIP-2612 digest reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit and delegateBySig call no account.
- Ruled out: a fixed gas amount: recover calls the ecrecover builtin with no gas argument, so all remaining gas is forwarded.
- Ruled out: a signature checked later after another party relied on it: both recover and use the signature in the same call.
- Ruled out: a closed path: a fresh key's permit and delegateBySig over the contract's own digest succeed at the block; a standard EIP-2612 digest reverts.
- Ruled out: a missing direct path: approve and delegate are in the code and act for the caller with no signature.
- Ruled out: a locked initializer: slot 0 is zero and initialize succeeds from an arbitrary address, so the contract can still be set up here.
- Ruled out: proxies, clones or delegations: the EIP-1967 slot is zero, upgradeTo is absent, and the runner table lists none for this code.
- Ruled out: other copies: the runner table counts three other direct deployments; this card is about this address alone.
- Ruled out: another signed function: permit and delegateBySig are the only functions that recover a signature in the verified source.
- Ruled out: a zero recovery matching a zero owner: _approve rejects a zero owner (ERC20Upgradeable.sol line 315).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
