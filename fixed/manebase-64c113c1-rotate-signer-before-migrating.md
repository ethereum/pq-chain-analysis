---
id: manebase-64c113c1-rotate-signer-before-migrating
format: 2
title: PixelSODA presale mints fail once the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the voucher key's account takes real code; the factory owner replaces the key with a
  plain call.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  name: ManeBase
  project: manestudio
  label: PixelSODA (ManeBase)
  code: verified
  code_url: https://etherscan.io/address/0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750#code
  copies: 1
  admin: '0xa5137500e1bedbcb99881b76d4daadd54f9088cf'
value:
  usd: 6
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the presale voucher signing key with setSignaturePublic before that key's account takes real code.
evidence_level: source
checks:
- id: code-token
  code: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  is: contract
  bytes: 14819
  says: the address holds 14,819 bytes of runtime code at the block
  for:
  - notes
- id: presale-branch
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  lines:
  - 244
  - 262
  has: requireMintSign(minter, mint_price, count, sign_deadline, r, s, v)
  says: the verified source puts the voucher check inside the presale branch of mint
  for:
  - what
- id: presale-guard
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  line: 244
  has: block.timestamp >= presaleStartTime && block.timestamp < presaleEndTime
  says: the voucher check runs only while the block time is inside the presale window
  for:
  - what
- id: ecrecover
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  line: 411
  has: address hash_address = ecrecover(prefixHash, v, r, s);
  says: the voucher check recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signer-compare
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  line: 413
  has: require(hash_address == ManeFactory(factory).signerAddress(), "MB:sign");
  says: the recovered address must equal the signer stored on the launch factory
  for:
  - evidence-1
  - justification
  - what
- id: factory-call
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: factory()(address)
  is: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  says: the token's factory is the launch factory 0x82bd…e188
  for:
  - evidence-1
  - what
- id: factory-set
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  line: 135
  has: factory = msg.sender;
  says: the token records the factory that deployed it
  for:
  - notes
- id: signer-key
  call: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  fn: signerAddress()(address)
  is: '0x10240994e25e3f36b8a84a752e2fe4f21ab01231'
  says: the launch factory's stored voucher signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x10240994e25e3f36b8a84a752e2fe4f21ab01231'
  is: empty
  says: the signer key's account holds no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x10240994e25e3f36b8a84a752e2fe4f21ab01231'
  is: 0
  says: the signer key has never sent a transaction; it signs vouchers off chain
  for:
  - notes
- id: rotate-setter
  source: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  file: contracts/manebase.sol
  lines:
  - 577
  - 578
  has: function setSignaturePublic(address newAddress) public onlyOwner
  says: the factory's owner replaces the signer key with a plain call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-owner-call
  call: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  fn: setSignaturePublic(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x6e894abffec27dca24df069bfbb0a78e665ea424'
  is: 0x
  says: a call from the factory's owner to setSignaturePublic succeeds
  for:
  - action
  - evidence-2
  - what
- id: rotate-stranger
  call: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  fn: setSignaturePublic(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the factory's owner can replace the signer key
  for:
  - action
  - evidence-2
- id: factory-owner
  call: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  fn: owner()(address)
  is: '0x6e894abffec27dca24df069bfbb0a78e665ea424'
  says: the launch factory's owner, the account that can replace the key
  for:
  - action
  - evidence-2
  - what
- id: factory-owner-code
  code: '0x6e894abffec27dca24df069bfbb0a78e665ea424'
  is: empty
  says: the factory's owner is an externally owned account
  for:
  - action
  - what
- id: factory-owner-nonce
  nonce: '0x6e894abffec27dca24df069bfbb0a78e665ea424'
  min: 1
  says: the factory's owner has sent transactions
  for:
  - action
  - what
- id: key-origin
  source: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  file: contracts/manebase.sol
  lines:
  - 567
  - 569
  has: signerAddress = tx.origin;
  says: the factory set its signer to its deployer's address at construction
  for:
  - action
- id: server-side
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  line: 235
  has: These parameters are server-side signature data
  says: the voucher parameters are the team's server-side signing data
  for:
  - action
- id: presale-end
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: presaleEndTime()(uint256)
  is: 1677888000
  says: the presale window's stored end, 2023-03-04 UTC, long past at the block
  for:
  - evidence-3
  - what
- id: slot-end
  storage: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  slot: 19
  is: 1677888000
  says: the presale window's end sits at storage slot 19, which the override checks move
  for:
  - notes
- id: mint-ok
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: mint(address,uint256,uint256,uint256,bytes32,bytes32,uint8)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  is: 0x
  says: 'a public-sale mint call succeeds without a voucher: open, price 0, not paused, not sold out'
  for:
  - evidence-3
  - what
- id: mint-branch
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: mint(address,uint256,uint256,uint256,bytes32,bytes32,uint8)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  - 1
  - 9999999999
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  reverts_with: MB:mint_price
  says: a mint priced above zero takes the public branch at the block, not the presale branch
  for:
  - what
- id: public-branch
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  lines:
  - 248
  - 250
  has: require(mint_price == _salePrice, "MB:mint_price");
  says: the public-sale branch checks only the price, no voucher
  for:
  - what
- id: reopen-setter
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  lines:
  - 464
  - 471
  has: function setPresaleTimes(uint256 startTime_, uint256 endTime_) public onlyOwner
  says: the token's owner can set new presale times with a plain call
  for:
  - what
- id: reopen-owner-call
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: setPresaleTimes(uint256,uint256)()
  args:
  - 9999999000
  - 9999999999
  from: '0xa5137500e1bedbcb99881b76d4daadd54f9088cf'
  is: 0x
  says: a call from the token's owner to setPresaleTimes succeeds
  for:
  - what
- id: reopen-stranger
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: setPresaleTimes(uint256,uint256)()
  args:
  - 9999999000
  - 9999999999
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the token's owner can set new presale times
  for:
  - notes
- id: token-owner
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: owner()(address)
  is: '0xa5137500e1bedbcb99881b76d4daadd54f9088cf'
  says: the token's owner, which can reopen the presale window
  for:
  - what
- id: token-owner-code
  code: '0xa5137500e1bedbcb99881b76d4daadd54f9088cf'
  is: empty
  says: the token's owner is an externally owned account
  for:
  - what
- id: token-owner-nonce
  nonce: '0xa5137500e1bedbcb99881b76d4daadd54f9088cf'
  min: 1
  says: the token's owner has sent many transactions
  for:
  - what
- id: presale-enforced
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: mint(address,uint256,uint256,uint256,bytes32,bytes32,uint8)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  reverts_with: MB:sign
  override:
    '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000000000000000000000000000000000002540be3ff'
  says: with the presale window open (slot 19 moved forward), a mint whose voucher recovers nowhere reverts MB:sign
  for:
  - evidence-3
  - what
- id: presale-compares
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: mint(address,uint256,uint256,uint256,bytes32,bytes32,uint8)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  is: 0x
  override:
    '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x00000000000000000000000000000000000000000000000000000002540be3ff'
    '0x82bde11f8e556c8bbfaff7267b181674f4efe188':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'with the factory''s stored signer zeroed, the same voucher passes: the check compares against the factory''s
    signer'
  for:
  - what
- id: presale-count
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: presaleMintedCount()(uint256)
  is: 2
  says: the presale branch has run twice, so two vouchers passed its check in real transactions
  for:
  - notes
- id: platform-balance
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: platformBalance()(uint256)
  is: 113850000000000
  says: the platform's uncollected share of mint payments
  for:
  - whose
- id: owner-balance
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: ownerBalance()(uint256)
  is: 3336150000000000
  says: the creator's uncollected share of mint payments
  for:
  - whose
- id: collector-balance
  call: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  fn: collectorBalance()(uint256)
  is: 0
  says: no collector share is pending
  for:
  - whose
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  is: 3450000000000000
  says: 'the contract''s ETH equals the two pending balances: uncollected mint payments'
  for:
  - whose
- id: split-source
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  lines:
  - 292
  - 294
  has: platformBalance += platformGot;
  says: mint payments accrue to the platform, collector and creator balances
  for:
  - whose
- id: manestudio-source
  source: '0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750'
  file: contracts/manebase.sol
  line: 386
  has: Platform (ManeStudio) collect it's shares
  says: the verified source names ManeStudio as the platform
  for:
  - project
- id: manestudio-uri
  call: '0x82bde11f8e556c8bbfaff7267b181674f4efe188'
  fn: factoryBaseURI()(string)
  is: https://meta.manestudio.xyz/nft/
  says: the factory's own metadata points at manestudio.xyz
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64c113c1, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A ManeBase PixelSODA collection (verified source, deployed code drifts from it): while a presale
    window runs, minting needs a voucher from one key stored on the launch factory; the factory owner replaces that
    key with a plain setSignaturePublic call, and at the block the presale window has ended (dormant, reopenable
    by the token''s owner) while the public sale needs no voucher. PQ-17, INFORMATIONAL: a migration notice with
    no unfixed reason — the owner-replaceable key covers the contract and the card is on the sweep''s path to fixed/.
    The census''s third-party claim was corrected. The author''s draft was accepted, proving the voucher path on
    chain by A/B eth_calls with storage overrides (the deployed code''s signed-message layout does not match the
    verified source''s encodeMint, so deployed behavior is what the card rests on); the refuter agreed after re-running
    the A/B calls and the rotation and reopen paths (32 checks). The model check accepted.'
- who: "reader-177"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the A/B eth_calls prove the presale voucher check compares against the factory's stored signer, that signer is replaceable by the factory owner's plain setSignaturePublic call, the presale window has ended (dormant, reopenable by the token's owner) and the public sale needs no voucher, so the covered reading with no unfixed stands"
  claims: "af182b65ac21205620c134e449b5d63bebec2d7cbe78f31a843b7ff9b02c55c8"
related: []
---

## What happens

While a presale window runs, minting needs a voucher from one key stored on the launch factory. If that key's account takes real code, presale mints fail until the factory owner sets a new key. The presale window has ended; the public sale needs no voucher; a reopened presale restores the check.

## Evidence

- [The token's code](https://etherscan.io/address/0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750#code) recovers each presale voucher with ecrecover and requires it to equal the signer stored on its launch factory.
- [The factory](https://etherscan.io/address/0x82bde11f8e556c8bbfaff7267b181674f4efe188#code) stores that signer and lets its owner set a new one with setSignaturePublic.
- [The deployed code](https://etherscan.io/address/0x64c113c17b3ebfed0e278f19e4ea3e3ef181d750#code) enforces the voucher check; the presale window has ended, and a public-sale mint succeeds without one.

## Reviewer notes

### Mechanism

While the block time is inside [presaleStartTime, presaleEndTime), mint runs requireMintSign for each token; in the public window it checks only the price. requireMintSign (manebase.sol 406-415) hashes the mint parameters, recovers them with ecrecover (411) and requires the answer to equal ManeFactory(factory).signerAddress() (413), else reverting MB:sign. factory is the deployer recorded at construction (135): 0x82bd…e188, the file's ManeFactory. Its constructor set signerAddress = tx.origin (567-569): 0x1024…1231 at the block, an EOA with no code and nonce 0 — the team's server-side voucher key (line 235). setSignaturePublic(address), a plain onlyOwner call (577-578), replaces the key; the factory's owner() is 0x6e89…a424, an active EOA. Overriding the window open, a zero voucher reverts MB:sign; zeroing the factory's signer slot makes the same call pass. The window is long past (end 1,677,888,000 = 2023-03-04 UTC): a mint priced above zero reverts MB:mint_price (public branch) and a zero-price mint succeeds — the public sale is open (paused 0, 62 of 9,997 minted) and needs no voucher. The presale branch ran twice (its counter is 2). The contract holds 0.00345 ETH = platformBalance + ownerBalance: uncollected shares of five 0.00069 ETH mints (292-294). Minters cannot make the key's account vouch from its own code; the plain-call rotation is what covers the contract. The factory's deploy() (596) checks the same key; that path is the factory's row.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: the voucher check compares the recovered address directly (line 413); an account with real code recovers to nothing and fails it.
- Ruled out: A path closed for good: the presale window has ended, but the token's owner can reopen one with setPresaleTimes (a call from the owner succeeds, from anyone else it reverts Ownable: caller is not the owner), so the signed path is dormant, not closed.
- Ruled out: An EIP-7702 delegation at the signer key: ecrecover still recovers delegated accounts, so only real code at the key's account stops it.
- Ruled out: Sold out or paused: 62 of 9,997 tokens minted, paused 0, and a public-sale mint call succeeds at the block.
- Ruled out: Other signed paths in this token: only requireMintSign recovers a signature; the constructor's 51 reserve mints and the public-sale branch need no voucher, and refund, collect and platformCollect need none.
- Ruled out: The factory's deploy() checks the same signer key for new collections; that signed path belongs to the factory's own row, not this token.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
