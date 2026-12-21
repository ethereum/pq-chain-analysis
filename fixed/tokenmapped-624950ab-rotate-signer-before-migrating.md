---
id: tokenmapped-624950ab-rotate-signer-before-migrating
format: 2
title: Dormant TokenMapped signers must rotate keys before moving to real code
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
  address: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  name: TokenMapped
  code: verified
  code_url: https://etherscan.io/address/0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1#code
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
  code: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  is: contract
  bytes: 8885
  says: the address holds 8,885 bytes of contract code at the block
  for:
  - evidence-3
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  is: 0
  says: the address holds 0 wei at the block
  for:
  - evidence-3
  - what
- id: receive-reverts
  call: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  fn: receive(uint256,address,uint256,uint256,(address,uint8,bytes32,bytes32)[])
  args:
  - 1
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 0
  - []
  reverts: true
  says: 'a receive call reverts at the block: the fee lookup fails'
  for:
  - evidence-3
  - justification
  - what
- id: receive-fn
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2449
  - 2453
  has: function receive(uint256 fromChainId, address to, uint256 nonce, uint256 volume, Signature[] memory signatures)
    virtual external payable { _chargeFee(); require(received[fromChainId][to][nonce] == 0, 'withdrawn already');
    uint N = signatures.length; require(N >= Factory(factory).getConfig(_minSignatures_), 'too few signatures');
  says: receive charges a fee, checks the nonce and requires at least the factory's minimum signatures
  for:
  - what
- id: receive-recovery
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2459
  - 2461
  has: address signatory = ecrecover(digest, signatures[i].v, signatures[i].r, signatures[i].s); require(signatory
    != address(0), "invalid signature"); require(signatory == signatures[i].signatory, "unauthorized");
  says: receive recovers each signer with ecrecover and rejects a null or mismatched recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: quota-use
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  line: 2462
  has: _decreaseAuthQuota(signatures[i].signatory, volume);
  says: receive subtracts the volume from the named signer's stored quota
  for:
  - evidence-1
  - justification
  - what
- id: quota-sub
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2423
  - 2425
  has: quota = _authQuotas[signatory].sub(decrement);
  says: the quota subtraction reverts when the signer's stored quota is too low
  for:
  - justification
  - what
- id: quota-map
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  line: 2355
  has: mapping (address => uint) internal _authQuotas;
  says: signer quotas are stored in the contract's authQuotas mapping
  for:
  - what
- id: rotate
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2402
  - 2406
  has: function increaseAuthQuota(address signatory, uint increment) virtual public updateAutoQuota(signatory) onlyFactory
    returns (uint quota) { quota = _authQuotas[signatory].add(increment); _authQuotas[signatory] = quota;
  says: the factory can add quota to a new signer key in the stored mapping
  for:
  - action
  - justification
  - what
- id: rotate-factory
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2853
  - 2855
  has: function increaseAuthQuota(address mappingTokenMapped, address signatory, uint increment) virtual external
    onlyAuthorty returns (uint quota) { quota = MappingBase(mappingTokenMapped).increaseAuthQuota(signatory, increment);
  says: the factory's authority can grant a new signer key quota on a mapping token
  for:
  - action
  - justification
  - what
- id: auth-mod
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2828
  - 2831
  has: modifier onlyAuthorty { require(authorties[_msgSender()], 'only authorty'); _; }
  says: the factory limits quota changes to its authorities
  for:
  - action
  - justification
  - what
- id: gov-read
  call: '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  fn: governor()(address)
  is: '0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c'
  says: the factory's governor at the block is 0xc96eCC8456CD0e5B20c1c40989aDad9c1809DA9c
  for:
  - evidence-2
  - what
- id: gov-code
  code: '0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c'
  is: empty
  says: the factory's governor is an account without code at the block
  for:
  - evidence-2
  - what
- id: gov-nonce
  nonce: '0xc96ecc8456cd0e5b20c1c40989adad9c1809da9c'
  is: 387
  says: the factory's governor has sent transactions (nonce 387 at the block)
  for:
  - evidence-2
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
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2040
  - 2043
  has: modifier governance() { require(msg.sender == governor); _; }
  says: only the factory's governor can call its governance functions
  for:
  - evidence-2
  - what
- id: gov-setter
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  lines:
  - 2802
  - 2806
  has: function upgradeProductImplementationsTo_(address _implTokenMapped, address _implMappableToken, address _implMappingToken)
    public governance { productImplementations[_TokenMapped_] = _implTokenMapped; productImplementations[_MappableToken_]
    = _implMappableToken; productImplementations[_MappingToken_] = _implMappingToken; }
  says: the factory's governor can set the TokenMapped implementation to any address
  for:
  - evidence-2
  - what
- id: key
  source: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  file: ChainSwap/contracts/Factory_.sol
  line: 2316
  has: bytes32 internal constant _TokenMapped_ = 'TokenMapped';
  says: the implementation slot read is the TokenMapped key
  for:
  - evidence-2
  - what
- id: impl-now
  call: '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  fn: productImplementations(bytes32)(address)
  args:
  - '0x546f6b656e4d6170706564000000000000000000000000000000000000000000'
  is: '0x82c4Ace0C2338Ad4F9a72Ba961Bc0a0b7F082753'
  says: at the block the factory returns 0x82c4Ace0C2338Ad4F9a72Ba961Bc0a0b7F082753 as its TokenMapped implementation,
    not this address
  for:
  - evidence-2
  - what
- id: impl-was
  call: '0xbf515ff38d55737c56d62e8b6a8eea322ec38aa5'
  at: 12753200
  fn: productImplementations(bytes32)(address)
  args:
  - '0x546f6b656e4d6170706564000000000000000000000000000000000000000000'
  is: '0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1'
  says: at block 12,753,200 the factory returned this address as its TokenMapped implementation
  for:
  - evidence-2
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
- who: r-624950ab, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TokenMapped 0x624950ab: receive recovers signers with ECDSA and matches them against the named signer
    and stored quota; not used on its own, the factory now returns another TokenMapped implementation and its governor
    can point it back here with upgradeProductImplementationsTo_. INFORMATIONAL PQ-17 migration notice. Correction:
    removed the setup-state wording; refuter agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receive ecrecovers each signatory and requires it to equal the named signer with stored quota (Factory_.sol:2459-2462); the factory's governor can restore this implementation (2802-2806)."
  claims: "e926efd8b4bf9e64260e4b1de86b444a797b3b5a3769798fefb5279edc049169"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receive ecrecovers each signatory and requires it to equal the named signer with stored quota (Factory_.sol:2459-2462); the factory's governor can restore this implementation (2802-2806)."
  claims: "e926efd8b4bf9e64260e4b1de86b444a797b3b5a3769798fefb5279edc049169"
related: []
---

## What happens

Dormant TokenMapped implementation, not used on its own: it holds no ETH and receive reverts. The factory's governor can point its implementation back here with upgradeProductImplementationsTo_. When live, receive takes ECDSA signatures; a signer with real code stops counting (7702 still works).

## Evidence

- [receive](https://etherscan.io/address/0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1#code) recovers each signer with ECDSA and requires the recovered address to equal the named signer.
- [The factory](https://etherscan.io/address/0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1#code) now returns another TokenMapped implementation (0x82c4Ace0), and its governor can set the implementation back to this address with upgradeProductImplementationsTo_.
- [The address](https://etherscan.io/address/0x624950ab9090d24d58bd4d27e0d2ca4f3d3bf7d1) holds no ETH and receive reverts at the block; it is not used on its own.

## Reviewer notes

### Mechanism

At the block the address holds 8,885 bytes of TokenMapped code, 0 wei, and receive() reverts. The factory 0xBF515ff38D55737C56D62E8B6a8eea322Ec38Aa5 returned this address as productImplementations('TokenMapped') at block 12,753,200 and returns 0x82c4Ace0C2338Ad4F9a72Ba961Bc0a0b7F082753 now. The factory's governor 0xc96eCC8456CD0e5B20c1c40989aDad9c1809DA9c (no code, nonce 387) passes governance (2040-2043) and can call upgradeProductImplementationsTo_ (2802-2806) to set productImplementations[_TokenMapped_] back to this address. Once live, receive() (2449-2468) recovers each signatory with ecrecover (2459), rejects a null or mismatched recovery (2460-2461) and subtracts the volume from _authQuotas (2462, 2423-2425). Under EIP-8151 an account with real code recovers to the null address and fails; an EIP-7702 delegation still recovers. The factory's authority can grant a new signer key quota via increaseAuthQuota (factory 2853-2856; token 2402-2406), so a signer rotates first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers: receive() has none; it compares the ecrecover result directly (lines 2459-2461).
- Ruled out: closed for good: no; the factory's live governor can set the implementation back here.
- Ruled out: in use at this address: no; it holds 0 wei, receive() reverts, and the row's dossier lists no copy or dependent of this code.
- Ruled out: the factory's current implementation is 0x82c4Ace0C2338Ad4F9a72Ba961Bc0a0b7F082753 at this block, so this address is not what the factory uses now; it was the TokenMapped implementation at block 12,753,200.
- Ruled out: the governor is dead: no; it has no code but has sent transactions (nonce 387) and is an authority on the factory.
- Ruled out: the old row note's 'checked against the factory's signatories': receive() has no signatories-array lookup; it compares each recovered address with the named signer and subtracts its stored quota (lines 2459-2462).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
