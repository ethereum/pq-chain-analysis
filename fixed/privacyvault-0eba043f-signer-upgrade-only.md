---
id: privacyvault-0eba043f-signer-upgrade-only
format: 2
title: Vault deposits lock if their claim key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a claim key's account moves to real code; then only an owner upgrade frees that deposit.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eba043fcb36892bfbd820b4c9ca9c1bbd92d8aa'
  name: PrivacyVault
  code: verified
  code_url: https://etherscan.io/address/0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77#code
  proxy_of: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  copies: 2
  family: 0181f1ee8b9e0ac354cb90747bd799c3
  upgradeable: 'yes'
  admin: '0xc0a06892ca5c2d8aab3daa972acb4d0c247c94fd'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw each deposit with its claim key before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  lines:
  - 262
  - 263
  has: require(recovered == storedSigner, "Invalid signature");
  says: the signature is recovered with ECDSA and must equal the stored claim key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  line: 254
  has: address storedSigner = claimSigners[commitment];
  says: the key compared is the one stored for the deposit
  for:
  - evidence-1
  - justification
  - what
- id: setkey
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  line: 143
  has: claimSigners[commitment] = claimSigner;
  says: the claim key is written at deposit, the only write to claimSigners
  for:
  - what
- id: full
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  line: 178
  has: _verifySigner(commitment, recipient, remainingAmount, signature);
  says: a full withdrawal needs the claim key's signature
  for:
  - action
  - what
- id: partial
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  line: 221
  has: _verifySigner(commitment, recipient, partialAmount, signature);
  says: a partial withdrawal needs the claim key's signature
  for:
  - action
  - what
- id: admin
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  lines:
  - 364
  - 368
  has: sanctionsOracle = ISanctionsOracle(_oracle);
  says: setSanctionsOracle sets the sanctions oracle, not a signer
  for:
  - what
- id: upgrade
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  line: 91
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: the owner can upgrade the vault
  for:
  - justification
  - what
- id: owner
  call: '0x0eba043fcb36892bfbd820b4c9ca9c1bbd92d8aa'
  fn: owner()(address)
  is: '0xc0a06892ca5c2d8aab3daa972acb4d0c247c94fd'
  says: the vault's owner at the block
  for:
  - justification
  - what
- id: ownereoa
  nonce: '0xc0a06892ca5c2d8aab3daa972acb4d0c247c94fd'
  is: 81
  says: the owner has sent 81 transactions, a live key
  for:
  - what
- id: pull
  source: '0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77'
  file: contracts/PrivacyVault.sol
  line: 129
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: the vault holds depositors' own tokens
  for:
  - whose
- id: paused
  call: '0x0eba043fcb36892bfbd820b4c9ca9c1bbd92d8aa'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0eba043fcb36892bfbd820b4c9ca9c1bbd92d8aa'
  is: 2200200
  says: the vault holds 2.2 USDC
  for:
  - evidence-2
- id: remain1
  call: '0x0eba043fcb36892bfbd820b4c9ca9c1bbd92d8aa'
  fn: getUnclaimedCommitments()(bytes32[])
  is:
  - '0x4f4922bcdebf02a6f3bcbcc8eba661acaf81593702b313a342b3a9f778c696f2'
  - '0x700b42e7a9aa9b6de0e6695a6a91106e4a8931ba92b566675de0c919d82c8cc3'
  - '0xd32ecc7e49c187437540545c5de58f8eacc8afbbd247ce8953b588717e7713ec'
  - '0x93e732c46a34d60e5cc7ef738dda55bd059b4a67e74b5523b408b4bce038f573'
  says: four deposits are unclaimed
  for:
  - evidence-2
- id: remain2
  call: '0x0eba043fcb36892bfbd820b4c9ca9c1bbd92d8aa'
  fn: getRemainingAmount(bytes32)(uint256)
  args:
  - '0x700b42e7a9aa9b6de0e6695a6a91106e4a8931ba92b566675de0c919d82c8cc3'
  is: 1000000
  says: one unclaimed deposit still holds 1 USDC
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0eba043f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to signer-upgrade-only, PQ-17, INFORMATIONAL, as the author
    found. The privacy vault 0x0eba043f pays a deposit out only through withdraw or withdrawPartial, which recover
    an ECDSA signature and require the claim key stored with that deposit; the key is written once at deposit (line
    143) and nothing replaces it, there is no ERC-1271, and the only fix is the owner''s upgrade (owner 0xc0a0..94fd,
    no code, 81 transactions). setSanctionsOracle, which the old note named, only sets the sanctions oracle (lines
    364-368). Impact funds-locked: the vault is not paused and holds four unclaimed deposits of 2.2 USDC whose claim
    keys have no code. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/withdrawPartial need ECDSA.recover == claimSigners[commitment] (PrivacyVault.sol:254,262-263), set only at deposit (143); no admin path moves deposits; owner-only UUPS upgrade"
  claims: "6bb9a11700ae4e044e4b48995c5d0fee0a1c2b5c64a36c84304a6e950170c91f"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds a deposit''s claim key (its private half is stored encrypted in the deposit) submits the withdrawal after calling that key''s account first, whose code vouches for the claim signature; the payout is a general call, so nothing else locks'
related: []
---

## What happens

This vault pays out each deposit only on an ECDSA signature from the claim key stored with it at deposit time. No function replaces that key. If a claim key's account takes real code, its deposit stays locked until the owner upgrades the contract; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySigner](https://etherscan.io/address/0xec09733b10c4935c2cfc0f2df4a4ed9eb7a4ac77#code) recovers the signature with ECDSA and requires the claim key stored for the deposit.
- [The vault](https://etherscan.io/address/0x0eba043fcb36892bfbd820b4c9ca9c1bbd92d8aa#code) is not paused and holds 2.2 USDC in four unclaimed deposits.

## Reviewer notes

### Mechanism

withdraw (lines 161-190) and withdrawPartial (201-238) both call _verifySigner (248-265), which reads claimSigners[commitment] (254), recovers an eth-signed hash of chain id, vault, commitment, recipient, amount and nonce with OpenZeppelin ECDSA.recover (262) and requires it to equal the stored key (263). claimSigners is written only in depositWithSigner (143), once per commitment, since a commitment cannot be deposited twice (114). The admin functions (350-381) set the minimum, fee, fee recipient, sanctions oracle and pause; none writes claimSigners or moves deposits. The vault is UUPS: _authorizeUpgrade is onlyOwner (91), and the owner at the block is an account without code that has sent 81 transactions. Anyone may submit the signature, so the claim key's account need not send a transaction; the key is a per-deposit key whose private half is stored encrypted in the deposit. At the block the vault is not paused and holds 2,200,200 USDC units (2.2 USDC) in four unclaimed deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old note's setter: setSanctionsOracle (lines 364-368) sets the sanctions oracle, not a signer; no function rotates a claim key, so the root issue is a key only an upgrade can replace.
- Ruled out: an ERC-1271 or code-size path: _verifySigner (248-265) has none.
- Ruled out: a direct or owner exit: withdraw and withdrawPartial both require the signature; no admin function (350-381) moves deposits.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which calls ecrecover with all gas; the dossier lists no replays.
- Ruled out: an unused address: the proxy is initialized (owner set) and holds four unclaimed deposits; its one copy is not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
