---
id: resourcebridge-ffb8bdd3-rotate-signer-before-migrating
format: 2
title: Resource withdrawals stop if the bridge's backend signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path works until the stored signer's account takes real code; the owner can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  name: ResourceBridge
  project: wolf-game
  code: verified
  code_url: https://etherscan.io/address/0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb#code
  proxy_of: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  copies: 1
  upgradeable: 'yes'
  admin: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the backend signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000019d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  says: the proxy runs ResourceBridge at 0x19d4ad65
  for:
  - evidence-1
  - evidence-2
  - what
- id: names
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 14
  has: /// @notice Bridge contract for depositing and withdrawing Wolf Game resource tokens
  says: the verified source names the contract a bridge for Wolf Game resource tokens
  for:
  - project
  - what
- id: entry
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 196
  - 202
  has: function initiateWithdrawal( address[] calldata tokens, uint256[] calldata amounts, uint256 nonce, uint256
    expiration, bytes calldata signature ) external whenNotPaused {
  says: initiateWithdrawal takes a signature and runs while the bridge is not paused
  for:
  - what
- id: supported
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 210
  has: if (!supportedTokens[tokens[i]]) revert TokenNotSupported();
  says: guard, each token of a withdrawal is on the owner's list of supported tokens
  for:
  - what
- id: unset
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 217
  has: if (signer == address(0)) revert SignerNotSet();
  says: guard, a withdrawal needs a stored signer that is not zero
  for:
  - what
- id: digest
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 220
  - 230
  has: WITHDRAWAL_TYPEHASH, msg.sender, keccak256(abi.encodePacked(tokens)), keccak256(abi.encodePacked(amounts)),
    nonce, expiration
  says: the signed digest covers the caller, the tokens, the amounts, the nonce and the expiration
  for:
  - notes
- id: ecdsa
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 231
  - 232
  has: address recoveredSigner = ECDSA.recover(digest, signature); if (recoveredSigner != signer) revert InvalidSignature();
  says: the digest is recovered with ECDSA and must equal the stored signer, else the withdrawal reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: OpenZeppelin ECDSA calls ecrecover and treats no recovered address as an invalid signature
  for:
  - what
- id: claim
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 240
  - 248
  has: '_claims[nonce] = WithdrawalClaim({ player: msg.sender,'
  says: an accepted signature records a claim for the caller
  for:
  - notes
- id: finalize
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 262
  - 264
  has: function finalizeWithdrawals( uint256[] calldata nonces ) external whenNotPaused nonReentrant {
  says: finalizeWithdrawals takes claim nonces and no signature
  for:
  - what
- id: wait
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 277
  - 280
  has: if (claim.player != msg.sender) revert NotClaimOwner(); if (claim.finalized) revert ClaimAlreadyFinalized();
    if (claim.cancelled) revert ClaimCancelled(); if (block.timestamp < claim.completionTime) revert DelayNotElapsed();
  says: guard, a claim is finalized by its player after the delay, unless finalized or cancelled
  for:
  - notes
- id: mint
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 300
  has: IGameResource(claim.tokens[i]).mint(claim.player, netAmount);
  says: finalizing mints the claimed tokens to the player who started the withdrawal
  for:
  - what
  - whose
- id: burn
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 183
  has: IGameResource(token).burnFrom(msg.sender, amount);
  says: a deposit burns the player's tokens instead of holding them
  for:
  - notes
- id: backend
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 119
  - 120
  has: /// @notice Backend signer address that authorizes withdrawals address public signer;
  says: the source calls the stored signer the backend's key that authorizes withdrawals
  for:
  - action
  - what
- id: rotate
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 358
  - 363
  has: function setSigner(address _signer) external onlyOwner { if (_signer == address(0)) revert ZeroAddress();
    address oldSigner = signer; signer = _signer;
  says: setSigner lets the owner replace the signer with any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 412
  - 418
  has: function cancelWithdrawal(uint256 nonce) external onlyOwner { WithdrawalClaim storage claim = _claims[nonce];
    if (claim.player == address(0)) revert ClaimNotFound(); if (claim.finalized) revert ClaimAlreadyFinalized();
    if (claim.cancelled) revert ClaimCancelled(); claim.cancelled = true;
  says: the owner can cancel a claim that is not finalized
  for:
  - notes
- id: unpause
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 424
  - 431
  has: function pause() external onlyOwner { _pause(); } /// @notice Unpause bridge operations function unpause()
    external onlyOwner { _unpause(); }
  says: the owner pauses and unpauses the bridge
  for:
  - notes
- id: upgrade
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  line: 436
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the code behind the proxy
  for:
  - notes
- id: noinit
  source: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  file: contracts/eth-migration/ResourceBridge.sol
  lines:
  - 143
  - 145
  has: constructor() { _disableInitializers(); }
  says: the implementation's constructor disables its initializers
  for:
  - notes
- id: signer
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: signer()(address)
  is: '0x621497209057bb725418ebf39a5d738febaa3075'
  says: the stored backend signer at the block
  for:
  - justification
  - what
- id: signercode
  code: '0x621497209057bb725418ebf39a5d738febaa3075'
  is: empty
  says: the signer's account has no code at the block
  for:
  - justification
  - what
- id: owner
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: owner()(address)
  is: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
  says: the owner that can call setSigner, unpause and the upgrade
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0x31d97c2fb910232c9b458eff69a9fc1267e39765'
  is: empty
  says: the owner's account has no code at the block, so it is a key
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: paused()(bool)
  is: false
  says: guard, the bridge is not paused at the block
  for:
  - justification
  - what
- id: token-on
  call: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  fn: supportedTokens(address)(bool)
  args:
  - '0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6'
  is: true
  says: guard, the token of a real withdrawal is on the supported list at the block
  for:
  - what
- id: tokenmint
  source: '0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6'
  file: npm/@chainlink/contracts@1.4.0/src/v0.8/shared/token/ERC20/BurnMintERC20.sol
  lines:
  - 127
  - 129
  has: function mint(address account, uint256 amount) external override onlyRole(MINTER_ROLE) { if (account == address(this))
    revert InvalidRecipient(account); if (i_maxSupply != 0 && totalSupply() + amount > i_maxSupply) revert MaxSupplyExceeded(totalSupply()
    + amount);
  says: guard, the token mints for holders of MINTER_ROLE and up to its maximum supply, if it has one
  for:
  - what
- id: minter
  call: '0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  is: true
  says: guard, the bridge holds the token's MINTER_ROLE at the block
  for:
  - what
- id: cap
  call: '0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6'
  fn: maxSupply()(uint256)
  is: 0
  says: guard, the token's maximum supply (0 means no cap)
  for:
  - what
- id: used
  tx: '0x3e574db1f1d6b18266cce18189200ab0cd6ea33674962db2c434ba9969cc41ae'
  to: '0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93'
  ok: true
  says: a withdrawal started through this proxy at block 26,381,363
  for:
  - evidence-2
- id: no1271
  bytecode: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  has: 1626ba7e
  absent: true
  says: the code that runs holds no ERC-1271 selector
  for:
  - notes
- id: no1271s
  bytecode: '0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ffb8bdd3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ResourceBridge proxy: initiateWithdrawal records a player''s withdrawal only on an EIP-712 ECDSA
    signature of the stored backend signer (no ERC-1271 path); the owner, an account without code, replaces the
    key with setSigner and can upgrade. Live at the block: not paused, signer set and without code, a supported
    token the bridge may mint, no withdrawal delay. PQ-17 INFORMATIONAL: the owner sets a new signer before the
    key''s account takes real code. The team name rests on the verified source naming Wolf Game''s resource tokens.
    The gas limit of a real request is this address''s separate sender-gas-limits card. No correction by the reader.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initiateWithdrawal requires the ECDSA-recovered address to be the stored signer (lines 231-232); owner-only setSigner replaces it; no ERC-1271; stated live: not paused, signer set, token supported"
  claims: "a131df3341026760846ae070c75257e8d8558d84037e0c0cb66da37e19b3ef62"
related: [resourcebridge-ffb8bdd3-sender-gas-limits]
---

## What happens

ResourceBridge mints Wolf Game resource tokens to a player after a withdrawal its stored backend signer signed with ECDSA. If that signer's account takes real code, no new withdrawal starts until the owner sets a new signer; an EIP-7702 delegation keeps working. The path is live and not paused.

## Evidence

- [initiateWithdrawal](https://etherscan.io/address/0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb#code) recovers the signer with ECDSA and requires the stored signer; setSigner lets the owner replace it.
- [A withdrawal](https://etherscan.io/tx/0x3e574db1f1d6b18266cce18189200ab0cd6ea33674962db2c434ba9969cc41ae) with the backend's signature succeeded through this proxy, so the signed path is in use.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, UUPS) delegates to ResourceBridge at 0x19d4ad65. initiateWithdrawal (ResourceBridge.sol 196-257) is whenNotPaused; it requires each token in supportedTokens (210), a fresh nonce (215), an unexpired signature (216) and a set signer (217), builds an EIP-712 digest over the caller, tokens, amounts, nonce and expiration (220-230), recovers it with OpenZeppelin 5.1 ECDSA.recover (231; ecrecover at ECDSA.sol 148) and reverts unless the result equals the stored signer (232). It then records a claim (240-248). finalizeWithdrawals (262-309) needs no signature: after the delay (280) the claim's player (277) receives the tokens, less the claim's fee, through the token's mint (300), which asks MINTER_ROLE of the bridge. setSigner (358-363), cancelWithdrawal (412), unpause (429) and _authorizeUpgrade (436) are onlyOwner. At block 26,438,999 the signer is 0x62149720...3075 and the owner 0x31d97c2f...9765, both without code (keys); the bridge is not paused; token 0x828b22c9 is supported, the bridge holds its MINTER_ROLE and its maxSupply is 0 (no cap). Under EIP-8151 a signer account with real code recovers nothing, so no new withdrawal starts until the owner calls setSigner; claims already recorded still finalize.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: the source has no isValidSignature or SignatureChecker, the code holds neither 1626ba7e nor 0b135d3f; only the recovered address is compared (231-232).
- Ruled out: the signer unset or holding real code, an owner unable to act: signer and owner are set and have no code at the block.
- Ruled out: a withdrawal without the signature: no other function of the bridge mints (358-436 are setters, cancel, pause and upgrade). Who else holds MINTER_ROLE at the tokens was not read; the card claims nothing about the tokens' own paths.
- Ruled out: a signature others relied on (a rated issue): it is checked in the call that uses it, the owner can already void an unused one with setSigner, and finalizeWithdrawals checks none, so recorded claims still mint.
- Ruled out: the implementation 0x19d4ad65 as the card's address: its constructor disables initializers (143-145); this proxy is the address in use (tx 0x3e574db1 to it).
- Ruled out: breaking by itself: no gas amount is fixed in the code. A real withdrawal's tight sender gas limit is a separate rated card on this address (resourcebridge-ffb8bdd3-sender-gas-limits, a candidate), not folded in here; no replay is cited.
- Ruled out: what the bridge holds: deposit burns from the player (183) and withdrawals are minted (300); the card claims nothing about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
