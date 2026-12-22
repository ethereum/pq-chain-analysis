---
id: policybook-2ba356c9-signed-shortcut-lost
format: 2
title: Dormant PolicyBook permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Uninitialized, anyone can initialize it; then a holder whose account takes real code loses permit;
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  name: PolicyBook
  code: verified
  code_url: https://etherscan.io/address/0x2ba356c93ecc0f333b519c5db7514a65aed4de28#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that once initialized, permit stops for accounts that take real code; a direct approve call
  keeps working.
evidence_level: source
checks:
- id: code
  code: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  is: contract
  bytes: 23700
  says: the address runs 23,700 bytes of the verified PolicyBook code
  for:
  - evidence-1
  - what
- id: slot0
  storage: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  slot: '0x0'
  is: '0x0'
  says: the Initializable flag at slot 0 is false, so initialization never ran
  for:
  - evidence-1
  - justification
  - what
- id: empty-name
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: name()(string)
  is: ''
  says: the token has no name, so initialization never ran
  for:
  - what
- id: empty-symbol
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: symbol()(string)
  is: ''
  says: the token has no symbol, so initialization never ran
  for:
  - what
- id: zero-supply
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at this address
  for:
  - what
- id: zero-stbl
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: stblToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stablecoin address is unset, so dependencies were never configured
  for:
  - what
- id: zero-epoch
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: epochStartTime()(uint256)
  is: 0
  says: the epoch start time is zero, so initialization never ran
  for:
  - what
- id: zero-fabric
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: policyBookFabricAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the policy book fabric address is unset, so dependencies were never configured
  for:
  - what
- id: zero-injector
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: injector()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the injector is unset, so setInjector and setDependencies are open to anyone
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: init-fn
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/PolicyBook.sol
  line: 170
  has: function __PolicyBook_init(
  says: the initializer is an external function of the contract
  for:
  - what
- id: init-open-src
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/PolicyBook.sol
  line: 175
  has: external override initializer {
  says: the initializer has only the initializer modifier and no access control
  for:
  - action
  - evidence-1
  - justification
  - what
- id: init-sets
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/PolicyBook.sol
  lines:
  - 176
  - 186
  has: __ERC20_init(_description, fullSymbol);
  says: the initializer sets the token name and symbol and the insurance and epoch fields
  for:
  - what
- id: init-open
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: __PolicyBook_init(address,uint8,string,string)()
  args:
  - '0x111111111117dc0aa78b770fa6a738034120c302'
  - 0
  - X
  - X
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  reverts: false
  says: an arbitrary sender can still call the initializer at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deps-open
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/abstract/AbstractDependant.sol
  lines:
  - 11
  - 24
  has: require(_injector == address(0) || _injector == msg.sender
  says: setInjector and setDependencies are open while the injector is zero
  for:
  - notes
- id: permit-fn
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 53
  has: function permit(
  says: permit is the signed allowance path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-recover
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 79
  has: address signer = recover(hash, v, r, s);
  says: permit recovers the signer from the signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-match
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 80
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-approve
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 83
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance once the signature matches
  for:
  - what
- id: recover-sv
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  lines:
  - 105
  - 109
  has: require(v == 27 || v == 28
  says: recover checks the signature s value and v before calling ecrecover
  for:
  - what
- id: permit-ecrecover
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 112
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls ecrecover with the digest and signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-zero
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: contracts/tokens/erc20permit-upgradeable/ERC20PermitUpgradeable.sol
  line: 113
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns the zero address is rejected
  for:
  - what
- id: approve-fn
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 140
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-src
  source: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 141
  has: _approve(_msgSender(), spender, amount);
  says: approve writes the allowance of the calling account
  for:
  - evidence-3
  - what
- id: approve-call
  call: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1
  from: '0x000000000000000000000000000000000000dead'
  is: true
  says: an approve call from any address returns true
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-selector
  selector: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - notes
- id: approve-selector
  selector: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2ba356c93ecc0f333b519c5db7514a65aed4de28'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2ba356c9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PolicyBook at 0x2ba356c93ecc0f333b519c5db7514a65aed4de28: uninitialized at the block (Initializable
    slot 0 zero, name/symbol empty, totalSupply and dependency addresses zero, no ETH); __PolicyBook_init is public
    and only guarded by the initializer modifier, so it succeeds from any sender. permit recovers the holder with
    ECDSA/ecrecover and requires signer == owner (ERC20PermitUpgradeable.sol lines 79-83, 112-113); approve sets
    the caller''s own allowance directly (ERC20Upgradeable.sol lines 140-141). No ERC-1271 selector exists and the
    recovery has no fixed gas. A holder whose account takes real code loses permit, while an EIP-7702 delegation
    keeps working and direct approve still works. LOW -> INFORMATIONAL PQ-19, liveness. The contract is not a proxy.
    The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: the contract is uninitialized with a public initializer, permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, and no ERC-1271 selector exists."
  claims: "6be87323a66a140fef0633a1a1359a53c9c9b668375aa25971928ea48ee26f51"
related: []
---

## What happens

Dormant PolicyBook: its initializer is public and still succeeds, so anyone can set it up; name and symbol are empty, supply and linked addresses zero. Once set up, permit recovers the holder with ECDSA and requires equality; a holder whose account takes real code loses permit; approve still works.

## Evidence

- [The contract](https://etherscan.io/address/0x2ba356c93ecc0f333b519c5db7514a65aed4de28#code) is uninitialized: slot 0 is zero and its initializer is public and still succeeds.
- [permit](https://etherscan.io/address/0x2ba356c93ecc0f333b519c5db7514a65aed4de28#code) recovers the holder with ECDSA and requires it to equal the holder; an EIP-7702 delegation still recovers, and neither ERC-1271 selector is in the code.
- [approve](https://etherscan.io/address/0x2ba356c93ecc0f333b519c5db7514a65aed4de28#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

PolicyBook is an ERC20 with ERC20PermitUpgradeable. At block 26,438,999 this address is uninitialized: Initializable's slot 0 is zero, name and symbol are empty, and totalSupply, epochStartTime, stblToken, policyBookFabricAddress and the injector are zero. __PolicyBook_init (contracts/PolicyBook.sol lines 170-187) is external with only the initializer modifier, and an arbitrary sender's call succeeds at the block, so the contract is dormant, not closed. ERC20PermitUpgradeable.permit (lines 53-84) builds the EIP-712 digest, calls recover (line 79), which checks s and v and calls ecrecover (line 112) and rejects address(0) (line 113), then requires signer == owner (line 80), increments the nonce and calls _approve(owner, spender, value) (line 83). approve (ERC20Upgradeable.sol lines 140-143) calls _approve(_msgSender(), spender, amount) directly. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so permit fails for that holder; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code, and ecrecover appears once in the verified source, in the permit recover helper. The study's runs table records no proxy, clone, delegatecaller, EIP-7702 account or direct copy running this code (family copies 1), and the address holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with real code: permit never calls the holder, and neither isValidSignature selector is in the runtime code.
- Ruled out: Another signed function: ecrecover appears once in the verified source, in the permit recover helper at ERC20PermitUpgradeable.sol line 112; recover is internal and called only by permit.
- Ruled out: A fixed gas amount below 6,100: permit uses the ecrecover builtin and forwards all gas.
- Ruled out: A closed path: the contract is uninitialized and __PolicyBook_init is public and still succeeds at the block, so anyone can set it up; the notice is dormant, not closed.
- Ruled out: A proxy, clone, delegatecaller or copy carrying the notice: the study's runs table records 0 proxies, 0 direct copies, 0 delegatecallers and 0 EIP-7702 accounts running this code, and family copies is 1.
- Ruled out: A different root issue: the recovered address is compared with the holder argument, not a stored or fixed signer, and a direct approve stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
