---
id: tokenconversionmanager-69857350-rotate-signer-before-migrating
format: 2
title: Conversion vouchers stop if the authorizer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The stored authorizer signs conversions; the owner can set a new key and rotate it before its account takes real code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x698573504b1f44daadb2de17a3f6a11f2d005a79"
  name: "TokenConversionManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x698573504b1f44daadb2de17a3f6a11f2d005a79#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2f17d7cc940124f539952641360b92f003c96079"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 56
  last: 2026-10-02
impact: liveness
action: Set a new authorizer with updateAuthorizer, and replace that key before its account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a28df1-c9b1-768e-8d3b-fe84d5e8081a, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real conversion passes and is refused with one digit of the authorizer's signature changed; users send conversions, and the owner Safe replaces the authorizer by a direct call. Closed today, as the card says."
  claims: "77e2662fde662da9f41bceb6605e3d06e2b7b2417cacdb9f03238a416d0953b9"
related: []
checks:
- id: in-recover
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: contracts/TokenConversionManager.sol
  lines:
  - 125
  - 126
  has: 'address signAddress = ecrecover(message, v, r, s); require(signAddress == conversionAuthorizer, "Invalid request or signature");'
  says: "conversionIn recovers the voucher signer with ecrecover and requires conversionAuthorizer"
  for:
  - what
  - evidence-1
  - justification
- id: out-recover
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: contracts/TokenConversionManager.sol
  lines:
  - 95
  - 96
  has: 'address signAddress = ecrecover(message, v, r, s); require(signAddress == conversionAuthorizer, "Invalid request or signature");'
  says: "conversionOut recovers the voucher signer with ecrecover and requires conversionAuthorizer"
  for:
  - what
  - justification
- id: prefixed
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: contracts/TokenConversionManager.sol
  line: 150
  has: 'Ethereum Signed Message'
  says: "the signed message is prefixed as an Ethereum signed message"
  for:
  - what
- id: in-mint
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: contracts/TokenConversionManager.sol
  line: 138
  has: '(bool success, ) = address(token).call(abi.encodeWithSelector(MINT_SELECTOR, to, amount));'
  says: "conversionIn mints the conversion token to the recipient named in the call"
  for:
  - what
  - evidence-1
- id: in-supply
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: contracts/TokenConversionManager.sol
  line: 133
  has: 'require(token.totalSupply().add(amount) <= maxSupply, "Invalid Amount");'
  says: "conversionIn stops at the supply cap"
  for:
  - what
- id: out-burn
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: contracts/TokenConversionManager.sol
  line: 103
  has: 'token.burnFrom(msg.sender, amount);'
  says: "conversionOut burns the caller's tokens"
  for:
  - what
- id: setter
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: contracts/TokenConversionManager.sol
  lines:
  - 53
  - 58
  has: 'function updateAuthorizer(address newAuthorizer) external onlyOwner { require(newAuthorizer != address(0), "Invalid operator address"); conversionAuthorizer = newAuthorizer;'
  says: "updateAuthorizer is onlyOwner and replaces the stored authorizer"
  for:
  - what
  - evidence-3
  - justification
  - action
- id: onlyowner
  source: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 42
  - 45
  has: 'modifier onlyOwner() { require(_owner == _msgSender(), "Ownable: caller is not the owner"); _; }'
  says: "onlyOwner requires the caller to be the stored owner"
  for:
  - justification
  - action
- id: owner
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  fn: owner()(address)
  is: '0x2f17d7cc940124f539952641360b92f003c96079'
  says: "the owner is the Safe 0x2f17d7cc"
  for:
  - what
  - evidence-2
  - action
- id: authorizer
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  fn: conversionAuthorizer()(address)
  is: '0x2f17d7cc940124f539952641360b92f003c96079'
  says: "the conversion authorizer is the same Safe"
  for:
  - what
  - evidence-2
- id: authorizer-code
  code: '0x2f17d7cc940124f539952641360b92f003c96079'
  is: contract
  says: "the authorizer address has contract code, so it cannot produce an ECDSA signature"
  for:
  - what
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x2f17d7cc940124f539952641360b92f003c96079'
  fn: getThreshold()(uint256)
  is: '2'
  says: "the owner Safe needs 2 of its 3 owners to execute a transaction"
  for:
  - evidence-2
  - action
  - notes
- id: safe-owners
  call: '0x2f17d7cc940124f539952641360b92f003c96079'
  fn: getOwners()(address[])
  is:
  - '0x221b9298fecf730c54b583a952ac729d5fd03309'
  - '0x0e9a73340e121c1b23c7714494ad8664fae1a4b9'
  - '0xd49328fed7c353befcf6c7d0eb35b9b1d9332e15'
  says: "the Safe owners are three addresses"
  for:
  - evidence-2
  - notes
- id: safe-nonce
  call: '0x2f17d7cc940124f539952641360b92f003c96079'
  fn: nonce()(uint256)
  is: '7'
  says: "the Safe has executed 7 transactions"
  for:
  - evidence-2
  - notes
- id: token
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  fn: token()(address)
  is: '0xaef420fd77477d9dc8b46d704d44dd09d6c27866'
  says: "the manager converts the CGV token"
  for:
  - what
- id: token-symbol
  call: '0xaef420fd77477d9dc8b46d704d44dd09d6c27866'
  fn: symbol()(string)
  is: CGV
  says: "the conversion token is CGV"
  for:
  - what
  - evidence-1
- id: minter
  call: '0xaef420fd77477d9dc8b46d704d44dd09d6c27866'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  is: true
  says: "the manager holds MINTER_ROLE on CGV, so its mint call succeeds"
  for:
  - what
  - notes
- id: paused
  call: '0xaef420fd77477d9dc8b46d704d44dd09d6c27866'
  fn: paused()(bool)
  is: false
  says: "the token is not paused"
  for:
  - notes
- id: min-amount
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  fn: perTxnMinAmount()(uint256)
  is: '500000000'
  says: "a conversion is at least 500 CGV"
  for:
  - notes
- id: max-amount
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  fn: perTxnMaxAmount()(uint256)
  is: '10000000000000'
  says: "a conversion is at most 10,000,000 CGV"
  for:
  - notes
- id: supply-cap
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  fn: maxSupply()(uint256)
  is: '1000000000000000'
  says: "the supply cap is 1,000,000,000 CGV"
  for:
  - notes
- id: held
  call: '0xaef420fd77477d9dc8b46d704d44dd09d6c27866'
  fn: balanceOf(address)(uint256)
  args:
  - '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  is: '0'
  says: "the manager holds no CGV at the block"
  for:
  - notes
- id: authorizer-tx
  tx: '0x58985e814646aeb126c3fce5d43653e0650ba39049e80d1a87c96a31f1046334'
  to: '0x2f17d7cc940124f539952641360b92f003c96079'
  ok: true
  says: "the owner Safe executed a transaction at block 26,105,587"
  for:
  - evidence-3
  - notes
- id: authorizer-log
  logs: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  topic: '0x08f53e6a9fbc3949bc0b9266bbe1927f0b282a34d92876ccbe188c24d17c6cbb'
  from: 26105580
  to: 26105600
  count: 1
  has: '0000000000000000000000002f17d7cc940124f539952641360b92f003c96079'
  says: "the Safe set itself as conversion authorizer at block 26,105,587"
  for:
  - evidence-3
  - notes
- id: conversions
  logs: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  topic: '0x62a9b3e6446ab559d6b82c4f02cc923cd3b4e47444ef86446dab81a4d781c5af'
  from: 26011000
  to: 26017000
  count: 51
  says: "51 conversionIn events in blocks 26,011,000-26,017,000, the last at 26,016,381"
  for:
  - notes
- id: real-conversion
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  data: '0x6a02fcc400000000000000000000000083f4424a401a9bb75f90314f21adaea6a9ce09c50000000000000000000000000000000000000000000000000000022e1e5d016df4b3771c33292a11d5adeb83d8cd209341ea736043cd2b887c3fd5eecde4f879000000000000000000000000000000000000000000000000000000000000001c7fcbafcd4b1f7367674650c77efdd9b57e46289204acfb23ce3a128178909630102cece08ff9048e380e8f83dc4f191659130c45d8bbad45064e2c84447535f3'
  at: 26016380
  from: '0xa7a31d206042b8a3e81aa4cf8c68c1b76856ee48'
  is: 0x
  says: a real conversion passes one block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: changed-conversion
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  data: '0x6a02fcc400000000000000000000000083f4424a401a9bb75f90314f21adaea6a9ce09c50000000000000000000000000000000000000000000000000000022e1e5d016df4b3771c33292a11d5adeb83d8cd209341ea736043cd2b887c3fd5eecde4f879000000000000000000000000000000000000000000000000000000000000001c7fcbaf1d4b1f7367674650c77efdd9b57e46289204acfb23ce3a128178909630102cece08ff9048e380e8f83dc4f191659130c45d8bbad45064e2c84447535f3'
  at: 26016380
  from: '0xa7a31d206042b8a3e81aa4cf8c68c1b76856ee48'
  reverts_with: Invalid request or signature
  says: with one digit of the authorizer's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: owner-sets
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  data: '0xe0a665780000000000000000000000001111111111111111111111111111111111111122'
  from: '0x2f17d7cc940124f539952641360b92f003c96079'
  is: 0x
  says: the owner Safe can set a new authorizer by a direct call
  for:
  - evidence-3
  - justification
  - action
  - notes
- id: other-sets
  call: '0x698573504b1f44daadb2de17a3f6a11f2d005a79'
  data: '0xe0a665780000000000000000000000001111111111111111111111111111111111111122'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can
  for:
  - notes
---

## What happens

TokenConversionManager mints or burns CGV on a signature from its stored authorizer. The authorizer is the owner Safe, a contract that cannot sign, so conversions are closed today. The owner Safe can set a new key with updateAuthorizer; that key stops counting once its account takes real code.

## Evidence

- A [real conversion](https://etherscan.io/tx/0x060c188453ab76843fbc56d69e7554a2af89e602498c7ea6ee20d523d44cd1da) passes one block earlier; with one digit of the authorizer's signature changed it is refused.
- [Owner and authorizer](https://etherscan.io/address/0x698573504b1f44daadb2de17a3f6a11f2d005a79#readContract) both read the Safe 0x2F17d7CC…, which has code and cannot sign.
- [updateAuthorizer](https://etherscan.io/address/0x698573504b1f44daadb2de17a3f6a11f2d005a79#code) is onlyOwner; the owner Safe called it at block 26,105,587.

## Reviewer notes

### Mechanism

TokenConversionManager (verified source, solc 0.6.2) stores the conversion token (CGV, 0xaeF420fd77477d9Dc8B46D704D44dD09d6c27866) and conversionAuthorizer. conversionOut (line 84) and conversionIn (line 114) build a message with prefixed(keccak256(abi.encodePacked("__conversionOut"/"__conversionIn", amount, msg.sender, conversionId, address(this)))) (lines 92, 122, 150) and call ecrecover (lines 95, 125); the recovered address must equal conversionAuthorizer (lines 96, 126). conversionOut burns the caller's CGV with burnFrom (line 103); conversionIn checks totalSupply + amount <= maxSupply (line 133) and calls token.mint(to, amount) (line 138); the manager holds MINTER_ROLE on CGV. There is no ERC-1271 branch and no code check before ecrecover. updateAuthorizer (line 53) is onlyOwner (Ownable.sol lines 42-44) and sets conversionAuthorizer (line 56).

At block 26,660,000 owner() and conversionAuthorizer() both read 0x2F17d7CC940124F539952641360b92f003c96079: a Safe proxy (singleton 0xff51a589..., threshold 2, three owners with nonces 2, 3 and 4, Safe nonce 7). A contract address cannot produce an ECDSA signature that recovers to itself, so both signed paths revert at the authorizer check today. The owner Safe is live and can call updateAuthorizer; it did at block 26,105,587 (transaction 0x58985e81..., NewAuthorizer log), setting the authorizer to itself. The path is dormant, not closed for good.

The authorizer was a plain key (0xe89ab879...) until block 26,016,667; the last conversion was in block 26,016,381.

### Checks

- Header facts read at block 26,660,000 (as_of 2026-12-18): owner(), conversionAuthorizer(), token(), the limits and maxSupply(), the Safe's owners, threshold and nonce, CGV's symbol, paused and MINTER_ROLE holders, balanceOf(manager) (0 CGV; the manager holds 0 ETH).
- Ruled out another mint or burn path: only conversionIn and conversionOut check the authorizer; updateAuthorizer and updateConfigurations are the owner setters.
- Ruled out PQ-15: the signature is checked in the call that uses it, and the signer (the owner Safe) can cancel a pending voucher by calling updateAuthorizer.
- Decided by the state: the authorizer has code (a Safe), so the signed path is closed today; the owner Safe is live (2-of-3, nonce 7) and last called updateAuthorizer, so the path is dormant and reopenable.
- Who sends: the user the voucher names (msg.sender is signed), who cannot make the authorizer vouch. The owner replaces the authorizer by a plain call, so the amended EIP-8151 covers this: no `unfixed`.
- State read again at block 26,692,000: same owner and authorizer, and no transaction since block 26,660,000.

### History

- 2026-12-20: scaffolded by tools/new_finding.py; filed from #4062, a lead of #4008's scan.
- 2026-12-23: #4835: confirmed by another agent; a real conversion and the owner's setter run.
