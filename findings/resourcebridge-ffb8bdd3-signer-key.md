---
id: resourcebridge-ffb8bdd3-signer-key
format: 2
title: "Wolf Game bridge mints tokens on one backend key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints tokens without a cap; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  name: "ResourceBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93#code
  proxy_of: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x31d97c2fb910232c9b458eff69a9fc1267e39765"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum backend signature."
evidence_level: source
checks:
- id: "impl"
  storage: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000019d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  says: "the proxy runs ResourceBridge at 0x19d4ad65"
  for: [evidence-1, evidence-2, what, notes]
- id: "names"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  line: 14
  has: "/// @notice Bridge contract for depositing and withdrawing Wolf Game resource tokens"
  says: "the verified source names the contract a bridge for Wolf Game resource tokens"
  for: [what, notes]
- id: "entry"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  lines: [196, 202]
  has: "function initiateWithdrawal( address[] calldata tokens, uint256[] calldata amounts, uint256 nonce, uint256 expiration, bytes calldata signature ) external whenNotPaused {"
  says: "initiateWithdrawal takes a signature and runs while the bridge is not paused"
  for: [what, notes]
- id: "supported"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  line: 210
  has: "if (!supportedTokens[tokens[i]]) revert TokenNotSupported();"
  says: "guard, each token of a withdrawal is on the owner's list of supported tokens"
  for: [what, notes]
- id: "empty-signer"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  line: 217
  has: "if (signer == address(0)) revert SignerNotSet();"
  says: "guard, a withdrawal needs a stored signer that is not zero"
  for: [what, notes]
- id: "ecdsa"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  lines: [231, 232]
  has: "address recoveredSigner = ECDSA.recover(digest, signature); if (recoveredSigner != signer) revert InvalidSignature();"
  says: "the digest is recovered with ECDSA and must equal the stored signer, else the withdrawal reverts"
  for: [evidence-1, what, justification, action, notes]
- id: "zero"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [148, 151]
  has: "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }"
  says: "OpenZeppelin ECDSA calls ecrecover and treats no recovered address as an invalid signature"
  for: [what, notes]
- id: "finalize"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  lines: [262, 264]
  has: "function finalizeWithdrawals( uint256[] calldata nonces ) external whenNotPaused nonReentrant {"
  says: "finalizeWithdrawals takes claim nonces and no signature"
  for: [what, notes]
- id: "wait"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  lines: [277, 280]
  has: "if (claim.player != msg.sender) revert NotClaimOwner(); if (claim.finalized) revert ClaimAlreadyFinalized(); if (claim.cancelled) revert ClaimCancelled(); if (block.timestamp < claim.completionTime) revert DelayNotElapsed();"
  says: "guard, a claim is finalized by its player after the delay, unless finalized or cancelled"
  for: [notes]
- id: "mint"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  line: 300
  has: "IGameResource(claim.tokens[i]).mint(claim.player, netAmount);"
  says: "finalizing mints the claimed tokens to the player who started the withdrawal"
  for: [what, whose, notes]
- id: "backend"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  lines: [119, 120]
  has: "/// @notice Backend signer address that authorizes withdrawals address public signer;"
  says: "the source calls the stored signer the backend's key that authorizes withdrawals"
  for: [what, notes]
- id: "rotate"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  lines: [358, 363]
  has: "function setSigner(address _signer) external onlyOwner { if (_signer == address(0)) revert ZeroAddress(); address oldSigner = signer; signer = _signer;"
  says: "setSigner lets the owner replace the signer with any non-zero address"
  for: [evidence-1, what, notes]
- id: "cancel"
  source: "0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb"
  file: "contracts/eth-migration/ResourceBridge.sol"
  lines: [412, 418]
  has: "function cancelWithdrawal(uint256 nonce) external onlyOwner { WithdrawalClaim storage claim = _claims[nonce]; if (claim.player == address(0)) revert ClaimNotFound(); if (claim.finalized) revert ClaimAlreadyFinalized(); if (claim.cancelled) revert ClaimCancelled(); claim.cancelled = true;"
  says: "the owner can cancel a claim that is not finalized"
  for: [notes]
- id: "signer"
  call: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  fn: "signer()(address)"
  is: "0x621497209057bb725418ebf39a5d738febaa3075"
  says: "the stored backend signer at the block"
  for: [what, notes]
- id: "owner"
  call: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  fn: "owner()(address)"
  is: "0x31d97c2fb910232c9b458eff69a9fc1267e39765"
  says: "the owner that can call setSigner, unpause and the upgrade"
  for: [evidence-1, what, notes]
- id: "paused"
  call: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  fn: "paused()(bool)"
  is: false
  says: "guard, the bridge is not paused at the block"
  for: [what, notes]
- id: "token-on"
  call: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  fn: "supportedTokens(address)(bool)"
  args: ["0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6"]
  is: true
  says: "guard, the token of a real withdrawal is on the supported list at the block"
  for: [what, notes]
- id: "tokenmint"
  source: "0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6"
  file: "npm/@chainlink/contracts@1.4.0/src/v0.8/shared/token/ERC20/BurnMintERC20.sol"
  lines: [127, 129]
  has: "function mint(address account, uint256 amount) external override onlyRole(MINTER_ROLE) { if (account == address(this)) revert InvalidRecipient(account); if (i_maxSupply != 0 && totalSupply() + amount > i_maxSupply) revert MaxSupplyExceeded(totalSupply() + amount);"
  says: "guard, the token mints for holders of MINTER_ROLE and up to its maximum supply, if it has one"
  for: [what, notes]
- id: "minter"
  call: "0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"]
  is: true
  says: "guard, the bridge holds the token's MINTER_ROLE at the block"
  for: [what, notes]
- id: "cap"
  call: "0x828b22c9ea1c20b551eefc6198174c4bb7a8cbf6"
  fn: "maxSupply()(uint256)"
  is: 0
  says: "guard, the token's maximum supply (0 means no cap)"
  for: [what, notes]
- id: "used"
  tx: "0x3e574db1f1d6b18266cce18189200ab0cd6ea33674962db2c434ba9969cc41ae"
  to: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  ok: true
  says: "a withdrawal started through this proxy at block 26,381,363"
  for: [evidence-2, notes]
- id: "do-upgrade"
  call: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  data: "0x4f1ef28600000000000000000000000019d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x31d97c2fb910232c9b458eff69a9fc1267e39765"
  is: "0x"
  says: "an upgrade passes when 0x31d9…9765 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93"
  data: "0x4f1ef28600000000000000000000000019d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: wolf Game bridge mints tokens on one backend key's forgeable signature."
  claims: "0f54913592d1b21d3882ee9a76b6567829c82e48fb8191622ec0d0803ad5ce74"
related:
- resourcebridge-ffb8bdd3-rotate-signer-before-migrating
---

## What happens

This bridge mints Wolf Game resource tokens to a player whose withdrawal its stored backend key signed with ECDSA. A quantum attacker who derives that key can sign withdrawals of any amount to itself and dilute every holder.

## Evidence

- [initiateWithdrawal](https://etherscan.io/address/0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb#code) recovers the signer with ECDSA and requires the stored signer; setSigner lets the owner replace it.
- [A withdrawal](https://etherscan.io/tx/0x3e574db1f1d6b18266cce18189200ab0cd6ea33674962db2c434ba9969cc41ae) with the backend's signature succeeded through this proxy, so the signed path is in use.

## Reviewer notes

### Mechanism

initiateWithdrawal (ResourceBridge.sol 196-257) recovers an EIP-712 digest over the caller, tokens, amounts, nonce and expiry with OpenZeppelin ECDSA (231), requires the stored signer (232) and records a claim. finalizeWithdrawals mints it to the player after a delay, during which the owner can cancel. The token's maxSupply is 0, no cap. setSigner, pause and the upgrade are the owner's. The signed path is live: the bridge is not paused, the signer is set, and initiateWithdrawal records a claim that the owner can cancel during the delay. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x31d97c2fb910232c9b458eff69a9fc1267e39765
- the verified source of 0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb can upgrade: _authorizeUpgrade in ResourceBridge does not always revert
- Sourcify for 0xffb8bdd3a9728295a0ea64dfc0f0fc481e708d93: verified, name ERC1967Proxy
- Sourcify for 0x19d4ad650e8b8d03d3a3565b2eb27229eb6e8ddb: verified, name ResourceBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a cap on the mint: the token's maximum supply reads 0.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
