---
id: plantupgradeable-8ce60860-signer-upgrade-only
format: 2
title: Cryptic Daisy signed plant mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  name: PlantUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x498cc2227d3fff092f4ac6e37b926bafb9ca7619#code
  proxy_of: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code that can replace the signer before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  line: 3988
  has: require(msgHash.recover(signature_) == _signer , "SIGNER_INVALID");
  says: createNft4Box mints only when the ECDSA-recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  line: 3995
  has: _mint(owner_, nextTokenId);
  says: the mint that follows the signature check, the only mint call in the project's code
  for:
  - evidence-1
  - what
- id: signer-write
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  line: 3852
  has: _signer = signer_;
  says: the only write of the signer, inside the onlyInitializing setup
  for:
  - action
  - evidence-1
  - what
- id: init
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  lines:
  - 3950
  - 3952
  has: initializer public {
  says: initialize, which runs the setup, can run once
  for:
  - evidence-1
  - what
- id: initdone
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  fn: initialize(string,string,string,uint256,address,address)()
  args:
  - x
  - x
  - x
  - 0
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  from: '0x88bcb49826fcb01e15373378f706307f214d5492'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, even from the admin, so it cannot rewrite the signer
  for:
  - action
  - evidence-1
  - what
- id: signer
  storage: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  slot: '0x196'
  is: '0x000000000000000000000000395f467a7feca8d5cc96d6af098cadbd5642ba3d'
  says: the stored signer (slot 406) at the block
  for:
  - justification
- id: signercode
  code: '0x395f467a7feca8d5cc96d6af098cadbd5642ba3d'
  is: empty
  says: the signer has no code at the block, so its signatures count today
  for:
  - justification
  - what
- id: signernonce
  nonce: '0x395f467a7feca8d5cc96d6af098cadbd5642ba3d'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: authorize
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  line: 3861
  has: function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: an upgrade needs the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgradeto
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  lines:
  - 1753
  - 1754
  has: _authorizeUpgrade(newImplementation);
  says: upgradeTo replaces the implementation once _authorizeUpgrade passes
  for:
  - action
- id: impl
  storage: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  says: the proxy runs PlantUpgradeable
  for:
  - notes
- id: adminrole
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x88bcb49826fcb01e15373378f706307f214d5492'
  is: true
  says: this account holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x88bcb49826fcb01e15373378f706307f214d5492'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: adminnonce
  nonce: '0x88bcb49826fcb01e15373378f706307f214d5492'
  min: 46
  says: the admin has sent 46 transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - notes
- id: minted
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  fn: nextTokenId()(uint256)
  is: 1
  says: no plant has been minted at the block
  for:
  - what
- id: minprice
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  fn: minPrice()(uint256)
  is: 1000000
  says: the minimum price is 1 USDT (6 decimals)
  for:
  - what
- id: price-guard
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  line: 3973
  has: require(minPrice <= amount_, "PRICE_INVALID");
  says: a mint must pay at least the minimum price
  for:
  - what
- id: price-setter
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  lines:
  - 3887
  - 3888
  has: function updatePrice(uint256 price_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can change the minimum price, to zero as well
  for:
  - evidence-2
  - what
- id: token
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  fn: tokenAddress()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: payment is taken in USDT
  for:
  - what
- id: pay
  source: '0x498cc2227d3fff092f4ac6e37b926bafb9ca7619'
  file: PlantUpgradeable.sol
  lines:
  - 3990
  - 3993
  has: IERC20(tokenAddress).transferFrom(msg.sender, boxAddr, amount_)
  says: a paid mint requires transferFrom to return true
  for:
  - what
- id: usdt-noreturn
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0x23b872dd0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  override:
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x06bb1b9bc4293ba066a12274418b7ea4df183c2e4e6b39591987369520ca3956': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0xa219fcf2404ad31739ca0693abdf3fae97ff26cc7cd882bfb0330f1418ac6d8a': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: 0x
  says: USDT's transferFrom succeeds for a funded, approved payer but returns no value
  for:
  - what
- id: paid-reverts
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  data: '0x22fb54fa000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ec8a5d6eb0768030bebb45df192268ddb91efb17bd3f907252adc9532a732545785092eff0a08287b0ff9f448ff8e4701a7d168526584b4d054d1157acd587f41c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x8ce60860f3960837c8aeb5439bfe28cf0019333f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000196': '0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x06bb1b9bc4293ba066a12274418b7ea4df183c2e4e6b39591987369520ca3956': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0xa219fcf2404ad31739ca0693abdf3fae97ff26cc7cd882bfb0330f1418ac6d8a': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  reverts: true
  says: with a valid signature (signer replaced by a test key) and a funded, approved payer, a 1 USDT mint still
    reverts
  for:
  - what
- id: free-ok
  call: '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  data: '0x22fb54fa000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004180baf02a2cf0a93f8a7e3d61b733191de701df7d7ba4a12e9a1373a2e2a0b9cd298ac7940f195495e5fea25b3c65405a7dcaf2fde8cb3ad2c0b10dc1511375631c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x8ce60860f3960837c8aeb5439bfe28cf0019333f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000196': '0x000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b'
        '0x0000000000000000000000000000000000000000000000000000000000000195': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with the minimum price set to zero and a valid signature, a free mint succeeds
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ce60860f3960837c8aeb5439bfe28cf0019333f'
  is: 0
  says: the proxy holds no USDT
  for:
  - notes
- id: "who-sends"
  source: "0x498cc2227d3fff092f4ac6e37b926bafb9ca7619"
  file: "PlantUpgradeable.sol"
  line: 3992
  has: "IERC20(tokenAddress).transferFrom(msg.sender, boxAddr, amount_)"
  says: "createNft4Box acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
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
- who: r-8ce60860, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to signer-upgrade-only (PQ-17), INFORMATIONAL: PlantUpgradeable proxy, _signer set only by
    the initializer, only an admin upgrade replaces it; signed mint dormant (USDT payment reverts), admin can reopen
    with updatePrice(0); refuter agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source line 3988 compares the ECDSA result with _signer, written only at 3852 in initialize (reverts at the block). Upgrade needs the live admin role. The card states the signed path is dormant."
  claims: "4e71f8139d5d4917961928d37fb229f847c94452b08527fb647cafbe37412681"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the path is dormant (paid mint reverts, admin can reopen), the proxy holds no ETH or USDT and nothing is minted: no one is stranded; third-party holds."
  claims: "3a335cb60d6d8e971dba8d7c3910c3525ffa1f54a6aae58531a5b74d7490365c"
related: []
---

## What happens

A box of plants is minted only with an ECDSA signature of one stored key. If its account takes real code, mints stop until an upgrade and buyers can't make it vouch; a 7702 delegation still works. None is minted yet, and a paid mint reverts on its USDT payment; the admin can set a zero price.

## Evidence

- [createNft4Box](https://etherscan.io/address/0x498cc2227d3fff092f4ac6e37b926bafb9ca7619#code) mints only when the recovered address equals the stored signer, which only the initializer writes.
- The [admin](https://etherscan.io/address/0x88bcb49826fcb01e15373378f706307f214d5492) holds the role that authorises upgrades and price changes.

## Reviewer notes

### Mechanism

ERC1967 proxy 0x8ce6...333f (UUPS) runs PlantUpgradeable 0x498c...7619. createNft4Box (lines 3970-4010) is whenNotPaused, requires amount >= minPrice, checks per-source limits and unused nftId/limitType, hashes the mint terms with toEthSignedMessageHash, and requires ECDSA.recover to equal _signer (line 3988); then, if amount > 0, it requires IERC20(USDT).transferFrom(sender, boxAddr, amount) to return true, and mints. _signer (slot 406, 0x395f...ba3d, no code, nonce 0) is written only in __NFTUpgradeable_init, run once by initialize, which now reverts as already initialized. So only an upgrade replaces it: _authorizeUpgrade needs DEFAULT_ADMIN_ROLE, held by 0x88bc...5492, an account without code that has sent 46 transactions. State at the block: not paused, nextTokenId 1 (nothing minted), minPrice 1 USDT. A paid mint always reverts: USDT's transferFrom returns no value, so the bool decode fails (simulated with a test signer and a funded, approved payer). The admin can reopen minting with updatePrice(0), shown by a simulation where a zero-price mint succeeds. So the signed path is dormant, not closed. Amended text: buyers need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: _signer is written only at line 3852 in the onlyInitializing setup, and initialize reverts as already initialized, so this is not a rotatable signer.
- Ruled out: an ERC-1271 or code-size path for a signer with code: line 3988 compares the ECDSA result with _signer directly.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA 4.8 calls ecrecover as a Solidity builtin, forwarding all gas.
- Ruled out: a later re-check of a signature another party holds: the signature is checked in the same call that mints, and nftId is marked used.
- Ruled out: a direct path to the same act: the only _mint call in the project's code is in createNft4Box; the admin can mint otherwise only by upgrading.
- Ruled out: a closed path: minting is not paused, and although a paid mint reverts on USDT's missing return value, the live admin can set minPrice to zero with updatePrice, after which a signed free mint succeeds.
- Ruled out: an implementation used alone: this row is the proxy, initialized and holding the admin role state; the implementation's own row was removed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
