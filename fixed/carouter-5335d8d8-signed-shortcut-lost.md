---
id: carouter-5335d8d8-signed-shortcut-lost
format: 2
title: CARouter users whose accounts take real code can no longer sign vault batches
status: confirmed
severity: INFORMATIONAL
justification: Only a migrating user loses signed batches; it still sweeps ETH and ERC-20s directly, other holdings
  need the owner.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5335d8d8e0ccca3b65d3f49da7b5a8b9c70bff11'
  name: CARouter
  code: verified
  code_url: https://etherscan.io/address/0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a#code
  proxy_of: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdf81edd09d8f1bf6be73cdea65d3e8f68397120e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade to ask signers that have real code through ERC-1271, so their signed batches keep working.
evidence_level: source
checks:
- id: recover
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/CARouter.sol
  line: 177
  has: return ECDSA.recover(digest, signature);
  says: the batch signer is the address ECDSA recovers from the signature
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile
  for:
  - what
- id: batch
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/CARouter.sol
  lines:
  - 107
  - 108
  has: address vault = getOrDeployVault(signer);
  says: executeBatch uses the recovered signer's own vault
  for:
  - evidence-1
  - what
  - whose
- id: exec
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/CARouter.sol
  line: 137
  has: UserVault(payable(vault)).execute(op.target, op.data, op.value)
  says: each operation runs as a call from the signer's vault
  for:
  - evidence-1
  - what
- id: vault-exec
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/UserVault.sol
  lines:
  - 27
  - 31
  has: external payable onlyOwner returns (bytes memory)
  says: a vault runs calls only for its owner, the router
  for:
  - justification
  - what
- id: deploy
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/CARouter.sol
  lines:
  - 68
  - 74
  has: function getOrDeployVault(address user) public returns (address vault)
  says: anyone can deploy and record a user's vault by a direct call
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: sweepself
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/CARouter.sol
  lines:
  - 236
  - 241
  has: address vault = userVaults[msg.sender];
  says: sweepSelf sweeps the caller's own vault without a signature
  for:
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/CARouter.sol
  line: 210
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the router
  for:
  - action
- id: owner
  call: '0x5335d8d8e0ccca3b65d3f49da7b5a8b9c70bff11'
  fn: owner()(address)
  is: '0xdf81edd09d8f1bf6be73cdea65d3e8f68397120e'
  says: the router's owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xdf81edd09d8f1bf6be73cdea65d3e8f68397120e'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0xdf81edd09d8f1bf6be73cdea65d3e8f68397120e'
  is: 102
  says: the owner has sent 102 transactions
  for:
  - action
- id: no-vault
  nonce: '0x5335d8d8e0ccca3b65d3f49da7b5a8b9c70bff11'
  is: 1
  says: the proxy has created no contract, so no vault exists and no executeBatch has succeeded
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5335d8d8e0ccca3b65d3f49da7b5a8b9c70bff11'
  is: 0
  says: the router holds no ETH
  for:
  - evidence-3
- id: sweep-erc20
  source: '0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a'
  file: src/UserVault.sol
  lines:
  - 68
  - 72
  has: IERC20(token).safeTransfer(to, sweepAmount);
  says: sweep moves a token only as an ERC-20 balance (or ETH above)
  for:
  - justification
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
- who: r-5335d8d8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: not the same act by a direct call; sweepSelf moves only ETH or ERC-20 balances, while
    anything else the vault holds or controls through its calls (an NFT, a position) moves only by a signed batch
    or an owner upgrade; the card should say so and pick the pattern (PQ-16-like, impact funds-locked for such holdings)
    or state that limit (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CARouter proxy: executeBatch recovers the batch signer by ECDSA and runs the calls from that signer''s
    own vault; no stored key is checked. Moved from signer-upgrade-only (was LOW) to signed-shortcut-lost, INFORMATIONAL
    PQ-19: a user whose account takes real code loses signed batches. Reader correction on the refuter''s objection:
    the direct path is partial, since sweepSelf moves only ETH or one ERC-20 balance (UserVault.sol 68-72) and anything
    else a vault holds or controls needs a signed batch or the owner''s upgrade; the card now says so. No vault
    exists at the block, so nothing is held that way today, and the rating stays INFORMATIONAL.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Batch signer is ECDSA.recover with no ERC-1271 (CARouter.sol:177), it selects the signer's vault (107-108); sweepSelf (236-241) stays direct; owner live; all checks ok"
  claims: "afdc3974e41dbbc70aafc8e4df1576fe07271f82659c7da94f59d492adb3c751"
related: []
---

## What happens

CARouter runs a signed batch of calls from the signer's own vault; the signer is whoever an ECDSA signature recovers. A user whose account takes real code can no longer sign batches; a direct call still sweeps ETH and ERC-20 balances, nothing else. No vault has been deployed here yet.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a#code) recovers the batch signer with ECDSA; executeBatch then runs the calls from that signer's vault.
- [sweepSelf](https://etherscan.io/address/0xd4bc180d5ffd44ea3678ba65302f8becce44dc8a#code) lets a user sweep its own vault by a direct call, with no signature.
- The [proxy](https://etherscan.io/address/0x5335d8d8e0ccca3b65d3f49da7b5a8b9c70bff11) has deployed no vault and holds no ETH.

## Reviewer notes

### Mechanism

executeBatch (CARouter lines 103-155) calls _verifySignature (171-178), which hashes the batch with EIP-712 and returns ECDSA.recover(digest, signature); OpenZeppelin's recover calls ecrecover (ECDSA.sol line 139) and reverts on a zero result. The recovered address is not compared with any stored key: it is the user, and getOrDeployVault(signer) (68-77) picks or deploys that user's UserVault by CREATE2. Each operation for this chain then runs through UserVault.execute (onlyOwner, the router) with nonce and deadline checks, and on failure sweeps to the signed refundTo. Under EIP-8151 a user whose account has real code recovers nothing, so recover reverts and that user's batches stop; there is no ERC-1271 path. The same user can still call getOrDeployVault(self) and sweepSelf (236-241) directly, so funds in its vault stay reachable; only arbitrary calls from the vault need the signature. The router is a UUPS proxy; _authorizeUpgrade (210) is onlyOwner, and owner() at the block is an account without code that has sent 102 transactions. The proxy's nonce is 1, so its CREATE2 has never run: no vault exists and no executeBatch has succeeded here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signer key that only an upgrade can replace, as the row claimed: the recovered address is the user itself and only selects that user's vault (lines 107-108, 68-77); no stored, immutable or constant signer is compared.
- Ruled out: an ERC-1271 path for signers with real code: none in CARouter.sol or UserVault.sol.
- Ruled out: funds locked for a migrated user: sweepSelf (236-241) and the public getOrDeployVault (68-77) let the user reach its vault's funds without a signature, so this is not a notice that only the own signature releases funds.
- Ruled out: a fixed gas amount on the recovery: the recovery is Solidity's ecrecover inside OpenZeppelin's ECDSA (line 139), with no gas amount in the source; the dossier lists no replays, so no transaction of this address fails under EIP-8151 alone.
- Ruled out: an unused implementation: this address is the initialized proxy (Initializable slot 0 is 1, owner set); its implementation 0xd4bc180d is the code it runs.
- Ruled out: A full direct path: sweepSelf moves only ETH or one ERC-20 balance (UserVault.sol 68-72); anything else a vault holds or controls through its calls moves only by a signed batch or an upgrade by the router owner. No vault exists at the block, so nothing is held that way today; the card states the limit and stays INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
