---
id: multipool-89c5c951-rotate-signer-before-migrating
format: 2
title: MultiPool deposits and withdrawals stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin Safe can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  name: MultiPool
  code: verified
  code_url: https://etherscan.io/address/0x5ef397e52fac25aa92ae436ff002f83c043c1620#code
  proxy_of: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/utils/EIP712Upgradeable.sol
  line: 146
  has: return ECDSA.recoverCalldata(MessageHashUtils.toTypedDataHash(_domainSeparatorV4(), structHash), signature);
  says: the signature is recovered with ECDSA only, no ERC-1271 call
  for:
  - evidence-1
  - what
- id: compare
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 139
  has: if (_recoverSigner(structHash, signature) == $.signer) return;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: prevwindow
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 143
  has: require(_recoverSigner(previousWindowStructHash, signature) == $.signer, InvalidSignature());
  says: otherwise the call reverts with InvalidSignature
  for:
  - what
- id: skipflag
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 130
  has: if (pool.skipSignatureCheck) return;
  says: a pool whose skip flag is set needs no signature
  for:
  - what
- id: depositsig
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  lines:
  - 343
  - 348
  has: withValidSignature(address(_getStorage().pools[poolId].token), poolId, 0, msg.sender, DepositActionType.Deposit,
    amount, signature, 0)
  says: deposit needs the signer's signature
  for:
  - what
- id: requestsig
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  lines:
  - 354
  - 359
  has: DepositActionType.WithdrawRequest, amount, signature, 0)
  says: withdrawRequest needs the signer's signature
  for:
  - what
- id: withdrawsig
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  lines:
  - 386
  - 391
  has: DepositActionType.Withdraw, 0, signature, 0)
  says: withdraw needs the signer's signature
  for:
  - what
- id: setsigner
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 162
  has: function setSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: a holder of the default admin role can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setskip
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 307
  has: function setSkipSignatureCheck(uint32 poolId, bool skip) external onlyRole(POOL_MANAGER_ROLE) poolExists(poolId)
    {
  says: a pool manager can turn the signature check off or on per pool
  for:
  - what
- id: pausefn
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 147
  has: function pause() external onlyRole(POOL_MANAGER_ROLE) {
  says: a pool manager can pause the whole contract
  for:
  - notes
- id: cancel
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 372
  has: function cancelWithdrawRequest(uint32 poolId, uint32 depositId) external nonReentrant poolExists(poolId)
    whenPoolNotPaused(poolId) {
  says: cancelling a withdrawal request needs no signature
  for:
  - notes
- id: pull
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/modules/DepositModule.sol
  line: 91
  has: SafeERC20.safeTransferFrom(pool.token, msg.sender, CREDIT_VAULT, amount);
  says: a deposit moves the depositor's tokens into the credit vault
  for:
  - whose
- id: payout
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/modules/DepositModule.sol
  line: 285
  has: SafeERC20.safeTransferFrom(pool.token, DEPOSIT_VAULT, depositor, request.amount);
  says: a withdrawal pays the depositor from the deposit vault
  for:
  - what
  - whose
- id: impl
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  says: this address is an EIP-1967 proxy running the MultiPool implementation
  for:
  - evidence-1
- id: signer
  call: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  fn: signer()(address)
  is: '0x9a1731ddcaf432ba9da7e9d7ce804cfdda5d18aa'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0x9a1731ddcaf432ba9da7e9d7ce804cfdda5d18aa'
  is: empty
  says: the signer's account has no code, not even a delegation
  for:
  - what
- id: signernonce
  nonce: '0x9a1731ddcaf432ba9da7e9d7ce804cfdda5d18aa'
  is: 0
  says: 'the signer has never sent a transaction: it only signs'
  for:
  - notes
- id: poolcount
  call: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  fn: poolCount()(uint32)
  is: 24
  says: 24 pools exist
  for:
  - what
- id: paused
  call: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: adminrole
  call: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2f47324e8042c27aaa5b687ee227136b9a831ecc'
  is: true
  says: the Safe holds the default admin role, which can call setSigner and upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safethreshold
  call: '0x2f47324e8042c27aaa5b687ee227136b9a831ecc'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin Safe needs 4 owner signatures
  for:
  - evidence-2
- id: safeowners
  call: '0x2f47324e8042c27aaa5b687ee227136b9a831ecc'
  fn: getOwners()(address[])
  is:
  - '0xe79393c805334f317b7bf9ec781a16ca7894479b'
  - '0xfeb7bdf0d31239a349809e8bc274d90d31a5deb2'
  - '0x01bd05cc8aac783a7232d3f526c0b19b9402e159'
  - '0x69e8372ed157e9b93145ae6ad189debb1689b6b1'
  - '0x9d74735dd66c36eb67a42e17a0cb5bce274fecad'
  - '0x64d6e3fb7efb0752693c23f064e6c17669a3fb4f'
  says: the admin Safe has 6 owners
  for:
  - evidence-2
- id: deployeradmin
  call: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa03c921397b71c7e34957a988a944487936954ca'
  is: false
  says: the deployer no longer holds the default admin role
  for:
  - notes
- id: mgrrole
  call: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  - '0xa03c921397b71c7e34957a988a944487936954ca'
  is: true
  says: the deployer holds the pool manager role
  for:
  - what
- id: mgrcode
  code: '0xa03c921397b71c7e34957a988a944487936954ca'
  is: delegation
  says: the pool manager is an account with an EIP-7702 delegation
  for:
  - notes
- id: vaults
  call: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  fn: getVaultBalances(address[])(uint256[],uint256[],uint256[],uint256[])
  args:
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
    - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is:
  - - 0
    - 0
  - - 100000000
    - 0
  - - 0
    - 0
  - - 0
    - 0
  says: 'for USDC and USDT: deposit vault balances, credit vault balances, and both vaults'' allowances to this
    proxy'
  for:
  - what
- id: pool0
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x29d0c6fab181c6c440851db2a3a9a05c7844cacf3b6eaa9a6818db3c76220942'
  is: '0x6a9173e300000000000001c2a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 0: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool1
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x6b574441762141552981654b2933075e780481855248d4aa24e9ca9bdd94375d'
  is: '0x6a91741f00000000000001f4a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 1: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool2
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0xda0d16d309c031805f193b8b67d9e197e94fb5ec9be5a643588bcf2e09d3ff79'
  is: '0x6a91747f0000000000000258a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 2: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool3
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0xc7047b7b0e0c1d60e2ad4589f643aa1d1df1210a7076b293e950ef3a41cf30da'
  is: '0x6a9174bb00000000000002bca0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 3: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool4
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x9a573ddba05903b4c24b36c56834aa692df169730fc3117831ee431ea365aba3'
  is: '0x6adbb0bf00000000000004b0a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 4: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool5
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x84d300f3db99cdfcd584b66c8d93bbe72446d20b30a92293326773b6f98f0856'
  is: '0x6a91759f000000000000015ea0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 5: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool6
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0xb7e95d91f3dc7739fc46eb38d0c7eeff58c74f52a77102e1c024f267e8078139'
  is: '0x6a9175e700000000000001c2a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 6: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool7
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x8834ec4fa6453fba7e589f23b6111efff523eda1c6a43957ac300a42240875d1'
  is: '0x6a91785700000000000001f4a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 7: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool8
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x3dbdef4a557e5c48e2ab7af6074985829e7c026b71f6bac9f81499b18f45998c'
  is: '0x6a9178c30000000000000258a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 8: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool9
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0xcaba96dc9bf07642fb2d14101b2c9d9c4fff0b004feeb058058d8ffb42a2e7e4'
  is: '0x6a91790b0000000000000384a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 9: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool10
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x3cb1afdd4fabe52a394f91227a35e99169b084b44bb77df284fcb0721a309f51'
  is: '0x6aeda7d70000000000050000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 10: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool11
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x805516ffc0c10e276bc1874662d7a62c51a71cc5204ccb1d7cce74fa18b8522e'
  is: '0x6aeda6870000000000020190a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: 'pool 11: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool12
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x9208694bb5bba1e284897d75654d1734a1ddfb76ff38acf19a30cdd349a5d016'
  is: '0x6ac7dc5f00000000000001c2dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 12: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool13
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x989cfc0923b269388f0b7fe2cc612f09d12d924b139b38b3f12434e7611094bc'
  is: '0x6ac7dc5f00000000000001f4dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 13: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool14
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x623535d33ef9dfd474780909eba2086a8c2d883043f16d234d42499a75c4d427'
  is: '0x6ac7dc5f0000000000000258dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 14: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool15
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x2a6e327aadd774fe75a035e6ae6085c3961d13e36e122bc72b45f11ef04905de'
  is: '0x6ac7dc5f00000000000002bcdac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 15: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool16
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x6404da97a3d7db41e95baac2be9f14b4b3c79064f3d57c5ee6f705190de09c26'
  is: '0x6adbb0bf00000000000004b0dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 16: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool17
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x88e8e2211a47e71b85c9bba5a3414615d1bcbcc590cf1f1fb841569eb12a8a20'
  is: '0x6ac7dc5f000000000000015edac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 17: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool18
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0xedfe53e1798069f7d48ff4d6fd54c783e28d4e6f9c6a0baa1066948a5c1bbc1b'
  is: '0x6ac7dc5f00000000000001c2dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 18: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool19
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x587b7bdc6cdc295087a9c1bc50c805e497de3adb6dd7d58effea9aa36d8fa13b'
  is: '0x6ac7dc5f00000000000001f4dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 19: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool20
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x5768b912e8253800b8c71603e6d7cfdf6ab5260d9fed92e8d24e57dc0237a8b3'
  is: '0x6ac7dc5f0000000000000258dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 20: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool21
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0xb8cab24e1d6a2105a42deab7b6cb352a21731ecf14dc3f892b0b138b0446dc9a'
  is: '0x6ac7dc5f0000000000000384dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 21: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool22
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0xad76c4739c7cd5527756a270b46c76fb9ea6f1a04be82cf438759ff149278ee'
  is: '0x6aeda8df0000000000010000dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 22: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: pool23
  storage: '0x89c5c95118a9e1e563b6adfec56fa82b81dfaddb'
  slot: '0x8776c7a539aa3e2eb85798d3b1fb4bab40ee52e50a196882b4288d4982e8e99b'
  is: '0x6ac7dc770000000000000190dac17f958d2ee523a2206206994597c13d831ec7'
  says: 'pool 23: the paused and skip-signature flags (bytes 26 and 27 of its first slot) are both zero'
  for:
  - what
- id: profitsig
  source: '0x5ef397e52fac25aa92ae436ff002f83c043c1620'
  file: contracts/MultiPool.sol
  line: 495
  has: withValidSignature(token, type(uint32).max, 0, receiver, DepositActionType.Withdraw, amount, signature, deadline)
  says: withdrawOwnerProfit, admin-only, also needs the signer's signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-89c5c951r, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: withdrawals are dormant, not live: both vault Safes give this proxy zero USDC/USDT allowance
    and the deposit vault holds none, so no request can be secured or paid until they approve; the card should say
    deposits and withdrawal requests are live and withdrawals dormant; what-1: withdrawOwnerProfit (admin-only,
    line 495) is a fourth signed function the card does not mention (the card was edited after this answer)'
- who: reader-66, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MultiPool proxy 0x89c5c951 (runs 0x5ef397e5, 24 pools): deposits, withdrawal requests, withdrawals
    and the admin-only withdrawOwnerProfit need an ECDSA signature from the stored signer 0x9a1731dd (no code, nonce
    0), with no ERC-1271 path. INFORMATIONAL PQ-17 migration notice. Fix: the 4-of-6 Safe 0x2f47324e holds DEFAULT_ADMIN_ROLE
    and can call setSigner or upgrade; the pool manager can also turn a pool''s signature check off. Reader''s corrections
    on the refuter''s two objections: the card called the whole path live, but withdrawals are dormant (neither
    vault Safe has approved USDC or USDT to this proxy and the deposit vault holds none), so it now says deposits
    and requests are live and withdrawals dormant until the vaults approve; and it now names withdrawOwnerProfit
    (MultiPool.sol line 495) as a fourth signed function. The refuter''s answer is kept as refute-before-edit.json.
    On the verifier''s note, the live sentence now names deposits only: a withdrawal request needs an existing deposit,
    and most pools have none.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-only ECDSA check (MultiPool.sol:139,143; EIP712Upgradeable.sol:146) on deposit/withdraw paths; setSigner (line 162) held by the 4-of-6 admin Safe; live/dormant state read"
  claims: "c1eef8274f9d3ed9366472face61bad524dc9e6d4f5732d47c5e34b240b2dc09"
related: []
---

## What happens

Deposits, withdrawal requests, withdrawals and admin profit withdrawals need an ECDSA signature from one stored key. Deposits are live in all 24 pools; withdrawals are dormant until the vaults approve this proxy. If that key's account takes real code, all stop until it is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x5ef397e52fac25aa92ae436ff002f83c043c1620#code) recovers the signer with ECDSA and compares it with the stored key.
- The [admin Safe](https://etherscan.io/address/0x2f47324e8042c27aaa5b687ee227136b9a831ecc), 4 of 6 owners, holds the role that can call setSigner.

## Reviewer notes

### Mechanism

The proxy runs MultiPool (EIP-1967 slot). deposit, withdrawRequest and withdraw go through _verifySignatureAndBumpNonce, which returns early only when the pool's skipSignatureCheck flag is set; otherwise it recovers an EIP-712 PoolAction signature with OpenZeppelin ECDSA (Solidity ecrecover, all gas forwarded) for the current or previous 10-minute window and requires it to equal the stored signer, else InvalidSignature. At the block the signer is an account with no code and nonce 0; 24 pools exist, none paused, none with the skip flag; the contract is not paused. Reopening and other paths: the admin Safe (default admin role, 4 of 6) can call setSigner and upgrade; the pool manager (the deployer, an EIP-7702-delegated account) can set skipSignatureCheck per pool, which removes the signature for that pool, and can pause. cancelWithdrawRequest needs no signature but pays nothing. withdrawOwnerProfit needs the admin role and a signer signature too. Withdrawals also need the deposit vault's allowance to this proxy, which is zero for USDC and USDT at the block, so payouts wait on the vault Safes approving; deposits go straight from the depositor to the credit vault.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: _recoverSigner calls ECDSA.recoverCalldata only (EIP712Upgradeable line 146).
- Ruled out: unused implementation: this address is the proxy with state (24 pools, the signer, roles); the implementation 0x5ef397e5 is only its logic.
- Ruled out: unset key: signer() returns a set address with no code.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses Solidity ecrecover, which forwards all gas.
- Ruled out: a signature another party holds and acts on later: each signature is bound to the caller's nonce and a 10-to-20-minute window and is used at once, so a migrated signer voids nothing others relied on.
- Ruled out: a replay: the study's replay record has no transaction of this address.
- Ruled out: a claim about what the proxy holds: the card makes none; deposits sit in the deposit and credit vault Safes, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
