---
id: ip3token-01c3f4a1-signed-shortcut-lost
format: 2
title: IP3 holders whose accounts take real code lose signed transfers and permit
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code; direct transfer, burn and approve
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  name: IP3Token
  code: verified
  code_url: https://etherscan.io/address/0x78294727a54a3f66b459ae42625810401685f98a#code
  proxy_of: '0x78294727a54a3f66b459ae42625810401685f98a'
  copies: 4
  family: ee508fc10bfba408584a8f8134a4bc04
  upgradeable: 'yes'
  admin: '0x8edf0102fa2f736be40e0cc3c0770f22e4ac9bf6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that the signed functions stop once their account takes real code; direct transfer, burn and
  approve keep working.
evidence_level: source
checks:
- id: recover
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 41
  has: address signer = messageHash.recover(signature_);
  says: the signed transfer, burn and reserve recover the signer of the message with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 42
  has: 'require(signer == signer_, ''Ethless: invalid signature'');'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 31
  has: 'require(!_nonceUsed[signer_][nonce_][txnType_], ''Ethless: nonce already used'');'
  says: 'guard: a signed message needs a nonce its holder has not used for that kind of act'
  for:
  - what
- id: t-entry
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  lines:
  - 45
  - 63
  has: function transfer( address signer_, address to_, uint256 amount_, uint256 fee_, uint256 nonce_, bytes calldata
    signature_ ) external returns (bool succcess) {
  says: 'guard: none but the nonce and the balance between the signed transfer''s entry and its last state change'
  for:
  - what
- id: t-check
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 58
  has: _validateEthlessHash(signer_, structHash, signature_);
  says: the signed transfer checks the named holder's signature
  for:
  - evidence-1
  - what
- id: t-moves
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 61
  has: _transfer(signer_, to_, amount_);
  says: the signed transfer moves the named holder's own tokens
  for:
  - what
  - whose
- id: b-check
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 77
  has: _validateEthlessHash(signer_, structHash, signature_);
  says: the signed burn checks the named holder's signature
  for:
  - evidence-1
  - what
- id: b-burns
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 80
  has: _burn(signer_, amount_ - fee_);
  says: the signed burn burns the named holder's own tokens
  for:
  - what
  - whose
- id: r-check
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 110
  has: _validateEthlessHash(signer_, structHash, signature_);
  says: reserve checks the named holder's signature
  for:
  - evidence-1
  - what
- id: r-reserves
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/Ethless.sol
  line: 112
  has: _reserve(signer_, to_, executor_, amount_, fee_, nonce_, deadline_);
  says: the signed reserve is the one place that creates a reservation
  for:
  - evidence-2
  - what
- id: reserve-internal
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/ERC20Reservable.sol
  lines:
  - 35
  - 43
  has: function _reserve( address from_, address to_, address executor_, uint256 amount_, uint256 executionFee_,
    uint256 nonce_, uint256 deadline_ ) internal {
  says: 'the function that creates a reservation is internal: no direct call makes one'
  for:
  - evidence-2
  - what
- id: reserve-deadline
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/ERC20Reservable.sol
  line: 44
  has: 'require(deadline_ > block.number, ''ERC20Reservable: deadline must be in the future'');'
  says: 'guard: a reservation''s deadline, set in the signed message, must be a later block'
  for:
  - what
- id: execute-own
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/ERC20Reservable.sol
  line: 68
  has: reservation.executor == _msgSender() || from_ == _msgSender(),
  says: the holder can execute its own open reservation by a direct call
  for:
  - notes
- id: reclaim-own
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/libs/ERC20Reservable.sol
  line: 111
  has: _msgSender() == from_,
  says: after expiry the holder can reclaim its own reservation by a direct call
  for:
  - notes
- id: avail
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/IP3Token.sol
  line: 48
  has: 'require(from == address(0) || balanceOf(from) >= amount, ''IP3Token: Insufficient balance'');'
  says: 'guard: the holder''s unreserved balance must cover the amount moved or burnt'
  for:
  - what
- id: permit-deadline
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: 'guard: a permit''s deadline, set in the signed message, must not have passed'
  for:
  - what
- id: permit-recover
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-version
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 2
  has: // OpenZeppelin Contracts (last updated v4.7.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 4.7; no SignatureChecker is used
  for:
  - notes
- id: ecrecover
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile, which EIP-8151 changes
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 118
  - 120
  has: function transfer(address to, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
    _transfer(owner, to, amount);
  says: the direct transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: the direct approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-burn
  source: '0x78294727a54a3f66b459ae42625810401685f98a'
  file: contracts/IP3Token.sol
  lines:
  - 38
  - 40
  has: 'function burn(uint256 amount_) external { require(amount_ > 0, ''IP3Token: burn amount must be greater than
    0''); _burn(_msgSender(), amount_);'
  says: the direct burn burns the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000078294727a54a3f66b459ae42625810401685f98a'
  says: the proxy's EIP-1967 implementation slot points at the IP3Token code whose source is cited
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x78294727a54a3f66b459ae42625810401685f98a'
  has: 1626ba7e
  absent: true
  says: the code that runs holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x78294727a54a3f66b459ae42625810401685f98a'
  has: 20c13b0b
  absent: true
  says: the code that runs holds no legacy isValidSignature selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x78294727a54a3f66b459ae42625810401685f98a'
  has: 0b135d3f
  absent: true
  says: the code that runs does not hold the ERC-1271 selector in its shifted form either
  for:
  - what
- id: fn-signed-transfer
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: transfer(address,address,uint256,uint256,uint256,bytes)
  says: the code that runs has the signed transfer (0x0982d5b0)
  for:
  - what
- id: fn-signed-burn
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: burn(address,uint256,uint256,uint256,bytes)
  says: the code that runs has the signed burn (0x69cd5d3b)
  for:
  - what
- id: fn-reserve
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: reserve(address,address,address,uint256,uint256,uint256,uint256,bytes)
  says: the code that runs has the signed reserve (0x80c9dcf7)
  for:
  - what
- id: fn-permit
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has permit
  for:
  - what
- id: fn-transfer
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: transfer(address,uint256)
  says: the code that runs has the direct transfer
  for:
  - what
- id: fn-burn
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: burn(uint256)
  says: the code that runs has the direct burn
  for:
  - what
- id: fn-approve
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: approve(address,uint256)
  says: the code that runs has the direct approve
  for:
  - what
- id: no-pause
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: paused()
  absent: true
  says: the code that runs has no paused() function
  for:
  - what
- id: no-owner
  selector: '0x78294727a54a3f66b459ae42625810401685f98a'
  fn: owner()
  absent: true
  says: 'the code that runs has no owner() function: the token itself has no owner role'
  for:
  - what
- id: supply
  call: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  fn: totalSupply()(uint256)
  is: '300000000000000000000000000'
  says: 'the token has a supply at this address: holders exist who can sign, and the address is in use'
  for:
  - what
- id: symbol
  call: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  fn: symbol()(string)
  is: IP3
  says: the token's symbol is IP3
  for:
  - what
- id: name
  call: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  fn: name()(string)
  is: IP3
  says: 'the proxy was initialized: its token name is IP3'
  for:
  - notes
- id: admin-slot
  storage: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008edf0102fa2f736be40e0cc3c0770f22e4ac9bf6'
  says: the proxy's EIP-1967 admin slot holds the admin contract that can upgrade it
  for:
  - notes
- id: upgrade-fn
  source: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin, and nobody else, can replace the code the token runs
  for:
  - notes
- id: admin-owner
  call: '0x8edf0102fa2f736be40e0cc3c0770f22e4ac9bf6'
  fn: owner()(address)
  is: '0xbafcb499a3147dc72a1572b70abc59c74ffd7687'
  says: the owner of the proxy admin contract, the account that can have the token upgraded
  for:
  - notes
- id: used
  tx: '0x5e9f4c1369b6555e03b6b03c3e08592220fdfc03d148fddf48a4126e9ef05aa5'
  to: '0x01c3f4a1ebccbc37cd3d4763b540e880e60302c9'
  ok: true
  says: a call to this address succeeded; its input starts with permit's selector 0xd505accf and names its sender
    as owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01c3f4a1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy that runs the IP3 token (IP3Token at 0x78294727). Its signed transfer, burn and reserve
    and its permit recover the holder''s signature with OpenZeppelin 4.7 ECDSA and require the holder named in the
    call, with no ERC-1271 path; transfer, burn and approve do the same acts by a direct call. PQ-19, INFORMATIONAL
    (was LOW): a holder whose account takes real code loses the signed forms. Live at the block: no pause or switch;
    the supply is 300,000,000. The code changes only through the proxy admin''s owner. reserve has no direct call,
    which the card states; that second issue gets a row of its own (entry-by-own-signature-only). No team is named.
    No correction by the reader; the refuter agreed.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ethless.sol 41-42 and permit 71-72 require the named holder's ECDSA signature; transfer, approve and burn(uint256) are direct twins; no pause or switch; proxy slot and supply read."
  claims: "476a6296efd7fe5ae9ba5b9a8bfe68fef68dc0ebefa08ebf71977cad189964fe"
related: []
---

## What happens

IP3 holders can transfer, burn or approve by a direct call or by an ECDSA signature anyone can submit. A holder whose account takes real code loses the signed ways and new reservations, which are signed only; an EIP-7702 delegation keeps working. The signed path is open: the token has no pause.

## Evidence

- [The signed transfer, burn and reserve](https://etherscan.io/address/0x78294727a54a3f66b459ae42625810401685f98a#code) recover the signer with ECDSA and require the named holder; permit does the same.
- [transfer, burn and approve](https://etherscan.io/address/0x78294727a54a3f66b459ae42625810401685f98a#code) act for the caller and take no signature; a new reservation has no such direct call.

## Reviewer notes

### Mechanism

The proxy at this address runs IP3Token at 0x78294727a54a3f66b459ae42625810401685f98a (EIP-1967 slot). In Ethless.sol, transfer (lines 45-63), burn (65-82) and reserve (84-114) mark a nonce used (line 31), hash the act with the chain id and the token's address, and call _validateEthlessHash (lines 35-43): it recovers the signer with OpenZeppelin 4.7 ECDSA (line 41) and requires signer_ (line 42). Then signer_'s tokens are moved, burnt or reserved; the fee goes to the caller. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) recovers on line 71 and requires the owner on line 72. Neither path asks the holder's account. Direct twins: transfer and approve (ERC20Upgradeable.sol, lines 118 and 141) and burn(uint256) (IP3Token.sol, line 38). reserve has no twin: _reserve is internal and only the signed reserve calls it; a holder still executes its open reservation, or reclaims it after expiry, by a direct call (ERC20Reservable.sol, lines 68 and 111). Guards: the nonce per holder and kind of act, the permit and reservation deadlines, the holder's unreserved balance (IP3Token.sol, line 48). None is a switch: the signed functions are live at the block. Under EIP-8151 the recovery returns nothing for an account with real code, so its signed messages are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: no isValidSignature selector (final, legacy or shifted) is in the implementation's code, and no signed function has such a branch.
- Ruled out: a pause, a switch or an owner role that closes the signed functions: the source has none and the code has no paused() or owner(). An upgrade could change them: the proxy's admin is the contract 0x8edf0102fa2f736be40e0cc3c0770f22e4ac9bf6, whose owner() is 0xbafcb499a3147dc72a1572b70abc59c74ffd7687.
- Ruled out: an unused copy or a bare implementation: this address is the proxy holders call; totalSupply() here is 300,000,000 IP3 (18 decimals), and a permit call to it succeeded in block 18,805,965.
- Ruled out: every signed act having a direct twin: reserve has no direct call, so a holder whose account takes real code makes no new reservation. Nothing already reserved is locked: the holder executes or, after expiry, reclaims by a direct call. A possible entry-by-own-signature point the reader may give a row of its own.
- Ruled out: the 3 other addresses that run this proxy code: not read here; each is its own row.
- Ruled out: a replay: the study lists none for this code; the card rests on the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
