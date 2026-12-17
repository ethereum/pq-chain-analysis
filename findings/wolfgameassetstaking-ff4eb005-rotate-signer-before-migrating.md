---
id: wolfgameassetstaking-ff4eb005-rotate-signer-before-migrating
format: 2
title: Staking signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff4eb0050958528be786c435eae567bc24c0974b'
  name: WolfGameAssetStaking
  project: wolf-game
  code: verified
  code_url: https://etherscan.io/address/0xe208d7276c505bca1dcab5ab64cb8bd23e293208#code
  proxy_of: '0xe208d7276c505bca1dcab5ab64cb8bd23e293208'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8b50b3b19c3d8f66293339f7cfe473c76174612b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xff4eb0050958528be786c435eae567bc24c0974b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e208d7276c505bca1dcab5ab64cb8bd23e293208'
  says: the proxy runs the WolfGameAssetStaking implementation through its EIP-1967 slot
  for:
  - evidence-1
- id: ecdsa
  source: '0xe208d7276c505bca1dcab5ab64cb8bd23e293208'
  file: contracts/WolfGameAssetStaking.sol
  lines:
  - 198
  - 199
  has: if (ECDSA.recover(_hashTypedData(_message), _signature) != signer) revert InvalidSignature();
  says: unstake's signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xe208d7276c505bca1dcab5ab64cb8bd23e293208'
  file: contracts/WolfGameAssetStaking.sol
  lines:
  - 168
  - 172
  has: IERC721Burnable(_asset).transferFrom( address(this), _owner, _tokenId );
  says: unstake transfers each listed token from the contract to the named owner
  for:
  - what
- id: empty-revert
  source: '0xe208d7276c505bca1dcab5ab64cb8bd23e293208'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 70
  - 74
  has: if returndatasize() { break }
  says: Solady recover reverts when the precompile returns no data
  for:
  - what
- id: setsigner
  source: '0xe208d7276c505bca1dcab5ab64cb8bd23e293208'
  file: contracts/WolfGameAssetStaking.sol
  lines:
  - 281
  - 282
  has: function setSigner(address _signer) external onlyOwner { signer = _signer;
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xff4eb0050958528be786c435eae567bc24c0974b'
  fn: signer()(address)
  is: '0x511d45c9bc9b1e5417878c16fe9afb5bcd83b13f'
  says: the signer key stored at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x511d45c9bc9b1e5417878c16fe9afb5bcd83b13f'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0xff4eb0050958528be786c435eae567bc24c0974b'
  fn: owner()(address)
  is: '0x8b50b3b19c3d8f66293339f7cfe473c76174612b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x8b50b3b19c3d8f66293339f7cfe473c76174612b'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x8b50b3b19c3d8f66293339f7cfe473c76174612b'
  is: 177
  says: the owner has sent 177 transactions
  for:
  - notes
- id: setsigner-owner
  call: '0xff4eb0050958528be786c435eae567bc24c0974b'
  fn: setSigner(address)()
  args:
  - '0x511d45c9bc9b1e5417878c16fe9afb5bcd83b13f'
  from: '0x8b50b3b19c3d8f66293339f7cfe473c76174612b'
  is: []
  says: a setSigner call from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-other
  call: '0xff4eb0050958528be786c435eae567bc24c0974b'
  fn: setSigner(address)()
  args:
  - '0x511d45c9bc9b1e5417878c16fe9afb5bcd83b13f'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x82b42900'
  says: setSigner from any other account reverts Unauthorized
  for:
  - evidence-2
- id: held-1
  call: '0x99b0ef30b1281edfd2608fb12d82c2413a73e6be'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff4eb0050958528be786c435eae567bc24c0974b'
  is: 1
  says: the contract holds one NFT of this collection
  for:
  - what
- id: held-2
  call: '0xcb4cdd013eeabe176afccb887d855496e3b8ea82'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff4eb0050958528be786c435eae567bc24c0974b'
  is: 1
  says: the contract holds one NFT of this collection
  for:
  - what
- id: held-3
  call: '0xe781de805dac5eea6f2b36d08d5c8b32cab20648'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff4eb0050958528be786c435eae567bc24c0974b'
  is: 1
  says: the contract holds one NFT of this collection
  for:
  - what
- id: team
  source: '0xe208d7276c505bca1dcab5ab64cb8bd23e293208'
  file: contracts/WolfGameAssetStaking.sol
  line: 33
  has: string private constant EIP712_DOMAIN_NAME = "WolfGameStaking";
  says: the verified source names its signing domain WolfGameStaking
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ff4eb005, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: WolfGameAssetStaking proxy unstake needs the stored signer''s ECDSA signature;
    the live owner can setSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "2577124d7e4fbbf9b2277106e209362d0ad0a8a8e6ec3310b5cdec47b53e5db4"
related: []
---

## What happens

Unstaking returns NFTs this contract holds when its stored signer key approves with an ECDSA signature; it holds one NFT each of three collections. If that key's account takes real code, unstaking fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [unstake](https://etherscan.io/address/0xe208d7276c505bca1dcab5ab64cb8bd23e293208#code) recovers the signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0xe208d7276c505bca1dcab5ab64cb8bd23e293208#code) lets the owner, an account without code, replace the signer key.

## Reviewer notes

### Mechanism

The proxy delegates to WolfGameAssetStaking. unstake (lines 145-177) checks that asset and token arrays have the same length, then _validateSignature (lines 179-202) recovers an EIP-712 digest with Solady ECDSA.recover and reverts InvalidSignature unless the result equals the stored signer, then rejects a used nonce and an expired signature; it then transfers each listed token from the contract to the named owner. There is no pause flag and no role check on this path. Solady recover forwards all gas and reverts when the precompile returns no data (line 74), so under EIP-8151 a signer whose account has real code gets InvalidSignature. burnFromContract (lines 229-262) checks the same signer. setSigner (lines 281-285) is onlyOwner; the owner is an account without code and has sent 177 transactions. The owner can also upgrade the implementation (_authorizeUpgrade, lines 297-299). The signer account has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature compares only the ECDSA result with the stored signer (line 198).
- Ruled out: a direct path without a signature: unstake has no owner or holder alternative; only an owner upgrade could release held NFTs another way.
- Ruled out: stake does not depend on the signer; at the block the three collections whose NFTs the contract holds are no longer configured for staking, and two other configured collections send staked NFTs to the burn address, not to this contract.
- Ruled out: a rated issue: the recovery forwards all gas (no fixed gas amount), and nothing fails under EIP-8151 unless the signer moves to real code.
- Ruled out: unused proxy: the proxy is initialized with an owner and a signer and holds NFTs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
