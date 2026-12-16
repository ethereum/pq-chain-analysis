---
id: mappingtoken-2a2faf37-rotate-signer-before-migrating
format: 2
title: Dormant MappingToken signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant now; once live, a signer whose account takes real code stops counting, and its key can be
  replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  name: MappingToken
  code: verified
  code_url: https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask each signer for a new key and have the factory's authority grant it quota before that signer's account
  takes real code.
evidence_level: source
checks:
- id: code
  code: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  is: contract
  bytes: 12601
  says: the address holds 12,601 bytes of contract code at the block
  for:
  - what
- id: factory-zero
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: factory()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'factory() reads zero at the block: the initializer never ran'
  for:
  - evidence-2
  - what
- id: cap-zero
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: cap()(uint256)
  is: 0
  says: cap() reads zero at the block
  for:
  - evidence-2
  - what
- id: name-empty
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: name()(string)
  is: ''
  says: name() is empty at the block
  for:
  - evidence-2
  - what
- id: symbol-empty
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: symbol()(string)
  is: ''
  says: symbol() is empty at the block
  for:
  - evidence-2
  - what
- id: domain-zero
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DOMAIN_SEPARATOR() is zero at the block
  for:
  - evidence-2
  - what
- id: supply-zero
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: totalSupply()(uint256)
  is: 0
  says: 'totalSupply() is zero: no token was minted at this address'
  for:
  - evidence-2
  - what
- id: init-flag-zero
  storage: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  slot: 51
  is: 0
  says: storage slot 51, the initializer flag, is zero at this address
  for:
  - evidence-2
  - what
- id: init-flag-ref
  storage: '0x3b73c1b2ea59835cbfcadade5462b6ab630d9890'
  slot: 51
  is: 1
  says: a MappingToken proxy of the same factory has slot 51 set to 1
  for:
  - evidence-2
- id: init-decl
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 486
  - 491
  has: bool private initialized;
  says: the initializer flag is declared in the base contract
  for:
  - evidence-2
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  is: 0
  says: the address holds 0 wei at the block
  for:
  - what
- id: receive-reverts
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: receive(uint256,address,uint256,uint256,(address,uint8,bytes32,bytes32)[])
  args:
  - 1
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 0
  - []
  reverts: true
  says: 'a receive call reverts at the block: with no factory the fee lookup fails'
  for:
  - what
- id: init-modifier
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 496
  - 502
  has: require(initializing || isConstructor() || !initialized, "Contract instance has already been initialized");
  says: the initializer guard passes when initialized is false and the address has code
  for:
  - evidence-2
  - what
- id: init-open
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: __MappingToken_init_unchained(address,uint256,address,address)()
  args:
  - '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: any caller can run the public initializer at the block and set factory, chain id, token and deployer
  for:
  - evidence-2
  - justification
  - what
- id: init-full-open
  call: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  fn: __MappingToken_init(address,uint256,address,address,string,string,uint8,uint256)()
  args:
  - '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  - Test
  - TST
  - 18
  - 1000000
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: any caller can run the full initializer at the block and set factory, cap, name and symbol
  for:
  - evidence-2
  - what
- id: init-fn
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2703
  - 2708
  has: 'function __MappingToken_init_unchained(address factory_, uint mainChainId_, address token_, address deployer_)
    public initializer { factory = factory_; mainChainId = mainChainId_; token = token_; deployer = (token_ == address(0))
    ? deployer_ : address(0); _DOMAIN_SEPARATOR = keccak256(abi.encode(DOMAIN_TYPEHASH, keccak256(bytes(name())),
    _chainId(), address(this)));'
  says: the public unchained initializer writes factory, token, deployer and the domain separator
  for:
  - evidence-2
  - what
- id: cap-init
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 1302
  - 1303
  has: 'require(cap > 0, "ERC20Capped: cap is 0"); _cap = cap;'
  says: the cap is set only by the initializer, which requires a nonzero value
  for:
  - evidence-2
  - what
- id: receive-recovery
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2458
  - 2460
  has: address signatory = ecrecover(digest, signatures[i].v, signatures[i].r, signatures[i].s); require(signatory
    != address(0), "invalid signature"); require(signatory == signatures[i].signatory, "unauthorized");
  says: receive recovers each signer with ecrecover and rejects a zero or mismatched recovery
  for:
  - evidence-1
  - justification
  - what
- id: quota-use
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  line: 2461
  has: _decreaseAuthQuota(signatures[i].signatory, volume);
  says: receive subtracts the volume from the named signer's stored quota
  for:
  - what
- id: quota-sub
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2423
  - 2425
  has: quota = _authQuotas[signatory].sub(decrement);
  says: the quota subtraction reverts when the signer's stored quota is too low
  for:
  - justification
  - what
- id: quota-map
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  line: 2355
  has: mapping (address => uint) internal _authQuotas;
  says: signer quotas are stored in the contract's authQuotas mapping
  for:
  - what
- id: rotate
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2402
  - 2404
  has: function increaseAuthQuota(address signatory, uint increment) virtual public updateAutoQuota(signatory) onlyFactory
    returns (uint quota) { quota = _authQuotas[signatory].add(increment); _authQuotas[signatory] = quota;
  says: the factory can add quota to a new signer key in the stored mapping
  for:
  - action
  - justification
  - what
- id: rotate-factory
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2852
  - 2854
  has: function increaseAuthQuota(address mappingTokenMapped, address signatory, uint increment) virtual external
    onlyAuthorty returns (uint quota) { quota = MappingBase(mappingTokenMapped).increaseAuthQuota(signatory, increment);
  says: the factory's authority can grant a new signer key quota on a mapping token
  for:
  - action
  - justification
  - what
- id: auth-mod
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2827
  - 2830
  has: modifier onlyAuthorty { require(authorties[_msgSender()], 'only authorty'); _; }
  says: the factory limits quota changes to its authorities
  for:
  - action
- id: gov-read
  call: '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  fn: governor()(address)
  is: '0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c'
  says: the factory's governor at the block is 0xc96eCC8456CD0e5B20c1c40989aDad9c1809DA9c
  for:
  - action
  - evidence-3
  - what
- id: gov-code
  code: '0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c'
  is: empty
  says: the factory's governor is an account without code at the block
  for:
  - evidence-3
  - what
- id: gov-nonce
  nonce: '0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c'
  is: 387
  says: the factory's governor has sent transactions (nonce 387 at the block)
  for:
  - action
  - evidence-3
  - what
- id: gov-auth
  call: '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  fn: authorties(address)(bool)
  args:
  - '0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c'
  is: true
  says: the factory's governor is one of its quota authorities
  for:
  - action
- id: gov-mod
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2040
  - 2043
  has: modifier governance() { require(msg.sender == governor); _; }
  says: only the factory's governor can call its governance functions
  for:
  - evidence-3
  - what
- id: gov-setter
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  lines:
  - 2801
  - 2805
  has: function upgradeProductImplementationsTo_(address _implTokenMapped, address _implMappableToken, address _implMappingToken)
    public governance { productImplementations[_TokenMapped_] = _implTokenMapped; productImplementations[_MappableToken_]
    = _implMappableToken; productImplementations[_MappingToken_] = _implMappingToken; }
  says: the factory's governor can set the MappingToken implementation to any address
  for:
  - evidence-3
  - what
- id: key
  source: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  file: MappingToken.sol
  line: 2318
  has: bytes32 internal constant _MappingToken_ = 'MappingToken';
  says: the implementation slot read is the MappingToken key
  for:
  - evidence-3
  - what
- id: impl-now
  call: '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  fn: productImplementations(bytes32)(address)
  args:
  - '0x4d617070696e67546f6b656e0000000000000000000000000000000000000000'
  is: '0x68ccbfd2ec1f1d6438b3976c605d91f03a3d204c'
  says: at the block the factory returns 0x68CcBFd2 as its MappingToken implementation, not this address
  for:
  - evidence-3
  - what
- id: impl-was
  call: '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  at: 12370000
  fn: productImplementations(bytes32)(address)
  args:
  - '0x4d617070696e67546f6b656e0000000000000000000000000000000000000000'
  is: '0x2a2faf37da59c2f45001a37f4a0f32eead375e9f'
  says: at block 12,370,000 the factory returned this address as its MappingToken implementation
  for:
  - evidence-3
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
- who: r-2a2faf37, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This MappingToken implementation is a dormant PQ-17 notice: its initializer is open at the block
    and the factory''s live governor can point the product implementation back at it, and once live its receive
    path recovers signers with ecrecover and checks their stored quota. The study filed the row LOW; a migration
    notice is INFORMATIONAL, and the refuter agreed on every part, including that the card states the dormancy and
    the reopening paths so the unused-implementation attempt does not refute it. No correction to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: receive recovers with ECDSA and checks the named signer, the initializer is open and the factory's governor can point back here, so the notice is dormant."
  claims: "16bda47387562fc2817cd647a22ea024352812d761efe80a7e05d9e85e5f8597"
related: []
---

## What happens

Dormant MappingToken implementation: uninitialized, no ETH, receive reverts. Anyone can initialize it; the factory's governor can point its implementation back here. When live, receive takes ECDSA signatures; a signer with real code stops counting (an EIP-7702 delegation works), so rotate first.

## Evidence

- [receive](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) recovers each signer with ECDSA and requires the recovered address to equal the named signer.
- [The initializer](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) is still open at the block: its guard passes and any caller can set the factory, cap, name and domain separator.
- [The factory](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) now returns another MappingToken implementation, and its live governor can set the implementation back to this address.

## Reviewer notes

### Mechanism

At the block the address holds 12,601 bytes of MappingToken code with no state: factory(), cap(), totalSupply() and DOMAIN_SEPARATOR() are zero, name() and symbol() are empty, slot 51 (the initialized flag) is zero, it holds 0 wei and receive() reverts. The factory 0xBF515ff38D55737C56D62E8B6a8eea322Ec38Aa5 returned this address as productImplementations('MappingToken') at block 12,370,000 and returns 0x68CcBFd2Ec1F1d6438B3976c605d91F03a3d204c now. It is not closed: __MappingToken_init (2695) and __MappingToken_init_unchained (2703) use the initializer modifier (496-502); isConstructor() is false and initialized is false, so both succeed from any caller and set factory, cap, name, symbol and DOMAIN_SEPARATOR. The factory's governor 0xc96eCC8456CD0e5B20c1c40989aDad9c1809DA9c (no code, nonce 387) passes governance (2040-2043) and can call upgradeProductImplementationsTo_ (2801-2805) to set productImplementations[_MappingToken_] back to this address. Once live, receive() (2448-2466) recovers each signatory with ecrecover (2458), rejects a zero or mismatched recovery (2459-2460) and subtracts the volume from _authQuotas (2461, 2423-2425). Under EIP-8151 an account with real code recovers to zero and fails; an EIP-7702 delegation still recovers. The factory's authority can grant a new signer key quota via increaseAuthQuota (factory 2852-2854; token 2402-2404), so a signer rotates first. permit() (2626-2637) checks the owner's signature and has approve(); not this row.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers: receive() has none; it compares the ecrecover result directly (lines 2458-2460).
- Ruled out: closed for good: no; the initializer flag is zero and both initializers succeed from an arbitrary caller at the block, and the factory's live governor can set the implementation back here.
- Ruled out: in use at this address: no token exists here (totalSupply 0, empty name and symbol, 0 wei, receive reverts); the study's tables list no proxy or copy running this code at the block.
- Ruled out: permit(): it checks the owner's own signature against the named owner and a direct approve() exists; it is a signed shortcut, not this row's signer path.
- Ruled out: the factory's current implementation is 0x68CcBFd2Ec1F1d6438B3976c605d91F03a3d204c at this block, so this address is not what the factory uses now.
- Ruled out: the governor is dead: no; it has no code but has sent transactions (nonce 387) and is an authority on the factory.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
