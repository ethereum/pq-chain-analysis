---
id: sushifarmtoken-9914ef2b-rotate-signer-before-migrating
format: 2
title: SushiFarmToken uninitialized; rotate admin keys before accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Uninitialized; once set up, an admin account with real code is refused until the owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  name: SushiFarmToken
  code: verified
  code_url: https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call initialize, then replace any admin key with setAdminPermission before that key's account takes real
  code.
evidence_level: source
checks:
- id: code
  code: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  is: contract
  bytes: 12827
  says: the address holds 12,827 bytes of contract code
  for:
  - notes
- id: not-proxy
  storage: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is zero: this address is not a proxy'
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo selector
  for:
  - upgradeable
- id: init-slot
  storage: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  slot: '0x0'
  is: 0
  says: 'the initializer flag in slot 0 is zero: the contract was never initialized'
  for:
  - evidence-3
  - justification
  - what
- id: init-decl
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  line: 21
  has: bool private initialized;
  says: Initializable keeps its initialized flag in storage
  for:
  - what
- id: init-guard
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  lines:
  - 31
  - 32
  has: require(initializing || isConstructor() || !initialized, "Contract instance has already been initialized");
  says: the initializer modifier runs once and sets the flag
  for:
  - evidence-3
  - what
- id: init-fn
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  line: 942
  has: function initialize(address payable newOwner) public initializer {
  says: the token is set up through a public initializer
  for:
  - action
  - what
- id: init-admin
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  line: 947
  has: admins[0x4d3ff3D6C79a3ad20314B0cf86A32D15277AAb85] = true;
  says: the initializer sets one hard-coded admin
  for:
  - what
- id: init-open
  call: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  fn: initialize(address)()
  args:
  - '0x0000000000000000000000000000000000000009'
  from: '0x0000000000000000000000000000000000000009'
  is: []
  says: 'initialize(address) succeeds from an arbitrary caller at the block: the initializer is open'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-zero
  call: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'owner() is the zero address: no owner is set'
  for:
  - evidence-3
  - justification
  - what
- id: owner-init
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  lines:
  - 572
  - 574
  has: function initialize(address payable newOwner) public initializer { owner = newOwner; }
  says: the initializer sets the owner
  for:
  - what
- id: only-owner
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  lines:
  - 561
  - 564
  has: modifier onlyOwner { require(msg.sender == owner, "Permission denied"); _; }
  says: onlyOwner requires the caller to be the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: total-supply
  call: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is zero at the block
  for:
  - evidence-3
  - what
- id: name-empty
  call: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  fn: name()(string)
  is: ''
  says: 'name() is empty: the token was never initialized'
  for:
  - what
- id: admin-known
  call: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  fn: admins(address)(bool)
  args:
  - '0x4d3ff3D6C79a3ad20314B0cf86A32D15277AAb85'
  is: false
  says: the admin the initializer would set is not an admin at the block
  for:
  - what
- id: admins-decl
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  line: 589
  has: mapping(address => bool) public admins;
  says: admins is a stored mapping of trusted signers
  for:
  - evidence-2
  - what
- id: set-admin
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  lines:
  - 606
  - 608
  has: function setAdminPermission(address _admin, bool _status) public onlyOwner { admins[_admin] = _status; }
  says: setAdminPermission replaces an admin key and is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-admin-arr
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  lines:
  - 610
  - 614
  has: function setAdminPermission(address[] memory _admins, bool _status) public onlyOwner { for (uint i = 0; i
    < _admins.length; i++) { admins[_admins[i]] = _status; } }
  says: the batch overload also replaces admin keys and is restricted to the owner
  for:
  - evidence-2
  - what
- id: buy-decl
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  line: 953
  has: function buy(uint price, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public {
  says: buy is the public purchase function
  for:
  - what
- id: buy-ecdsa
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  line: 959
  has: address src = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), v, r, s);
  says: buy recovers the quote signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: admin-gate
  source: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  file: SushiFarmToken.sol
  line: 960
  has: require(admins[src] == true, "Access denied");
  says: buy accepts the signature only when the recovered address is in admins
  for:
  - evidence-1
  - justification
  - what
- id: buy-reverts
  call: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  fn: buy(uint256,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - 1
  - 1
  - 9999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: Access denied
  says: a buy with an unknown signature reverts Access denied at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: sushi-zero
  call: '0x6b3595068778dd592e39a122f4f5a5cf09c90fe2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  is: 0
  says: the address holds no SUSHI at the block
  for:
  - notes
- id: usdt-zero
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9914ef2bf261301aaef4dd807c21174c60118abc'
  is: 0
  says: the address holds no USDT at the block
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9914ef2b-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SushiFarmToken 0x9914ef2b: standalone (EIP-1967 slot zero, no upgrade selector; the DELEGATECALL
    byte is CBOR metadata). buy (SushiFarmToken.sol 953-966) hashes sha256(abi.encodePacked(address(this), msg.sender,
    price, amount, deadline)) with the eth_sign prefix, recovers with ecrecover (959) and requires admins[src] (960);
    admins is written only by setAdminPermission (606-614, onlyOwner) and the initializer (947). Initializable flag
    in slot 0 reads 0, owner() zero, totalSupply 0, name empty; initialize(address) succeeds from an arbitrary caller;
    setAdminPermission from a non-owner reverts. No ERC-1271 selector. Dormant, not closed: PQ-17 migration notice
    INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: buy (SushiFarmToken.sol 953-966) hashes sha256(abi.encodePacked(address(this), msg.sender, price, amount, deadline)) with the eth_sign prefix, recovers with ecrecover (959) and requires admins[src] (960); admins is written only by setAdminPermission (606-614, onlyOwner) and the initializer (947); the Initializable flag in slot 0 reads 0, owner() is zero, totalSupply() is 0, name is empty, and initialize(address) succeeds from an arbitrary caller; setAdminPermission from a non-owner reverts. Standalone: EIP-1967 slot zero, no upgrade selector (DELEGATECALL byte is CBOR metadata). No ERC-1271 selector. PQ-17 migration notice INFORMATIONAL fits (dormant, not closed); no other finding for this address."
  claims: "a8e86118b44ac6d9fcb5ec9f17dce8cceb6a6a46f8470d818115f97b9fc6b775"
related: []
---

## What happens

SushiFarmToken's buy takes ECDSA-signed quotes from any key in its admins set. It is uninitialized: owner and admins are unset, supply is zero, and anyone can initialize it. An admin with real code stops recovering, so its quotes fail until the owner replaces it; an EIP-7702 delegation still works.

## Evidence

- [buy](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code) recovers the signer with ECDSA and requires admins[recovered] to be true.
- [setAdminPermission](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#code) is onlyOwner and sets or clears any admin key.
- At the block [the contract](https://etherscan.io/address/0x9914ef2bf261301aaef4dd807c21174c60118abc#readContract) has no owner, zero supply and an unset initializer; initialize succeeds from any caller.

## Reviewer notes

### Mechanism

SushiFarmToken is a standalone contract at this address: the EIP-1967 implementation slot is zero and the runtime code has no upgrade selector (the sole DELEGATECALL byte is inside the CBOR metadata). buy (SushiFarmToken.sol lines 953-966) hashes sha256(abi.encodePacked(address(this), msg.sender, price, amount, deadline)), wraps it with the eth_sign prefix, recovers the signer with ecrecover (line 959) and requires admins[src] == true (line 960). admins is a public mapping (line 589) written only by setAdminPermission (lines 606-614, onlyOwner) and by the token initializer (line 947, which also sets owner through AdminableUpgradable.initialize at line 602 and OwnableUpgradable.initialize at lines 572-574). The Initializable flag (line 21; guard lines 31-32) is slot 0 and reads 0 at block 26,438,999: initialize was never called, so owner() is zero, totalSupply() is 0, name() is empty and admins is empty (the hard-coded admin is false). initialize(address) succeeds from an arbitrary caller at the block and would set that caller as owner and the hard-coded admin true. Under EIP-8151 ecrecover returns empty output when the recovered account has real code (an EIP-7702 delegation still recovers), so src is address(0), admins[0] is false and buy reverts Access denied until the owner sets a new admin with setAdminPermission. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: buy compares ecrecover's result directly with admins (line 960), and the runtime code holds neither ERC-1271 selector.
- Ruled out: A closed path: owner and admins are unset and slot 0 is 0, but initialize(address) succeeds from an arbitrary caller at the block, so anyone can become owner and set an admin. Dormant, not closed.
- Ruled out: A signature checked later: the quote is checked in the same buy call that transfers the tokens (lines 953-966), not at a later step.
- Ruled out: A signed shortcut for the user: the recovered address is compared with the admins mapping, not the caller or a named user (line 960).
- Ruled out: A fixed gas amount: ecrecover is called directly (line 959), forwarding all gas.
- Ruled out: A break on activation day or a sender gas limit: the dossier records no recoveries or replays for this code, and the code fixes no gas.
- Ruled out: A proxy, implementation or retired copy: the EIP-1967 slot is zero, there is no upgrade selector, the code is not a clone, and the study's inventory lists no proxy or copy running it.
- Ruled out: Wrong code: every function selector of the verified source is present in the runtime code.
- Ruled out: The old row note described a multisig confirmation flow; this code has no confirmation record or owner threshold: buy checks admins[src] once.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
