---
id: cosmosbridge-e4e22a52-rotate-signer-before-migrating
format: 2
title: Bridge validators must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the whitelist's owner can replace that validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  name: CosmosBridge
  code: verified
  code_url: https://etherscan.io/address/0xe4e22a524f2b104cb71fb154f72736bd02722ff4#code
  copies: 2
  family: 0f7cd7fb99f502ba410ff981ff160646
  upgradeable: 'no'
  admin: '0x046948af48678ab4ab478a3732ca6ab21b13513a'
value:
  usd: 702
  whose: users
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Swap any validator with setValidator on the whitelist before that validator's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 90
  has: address signer = recoverSignerAddress(getEthSignedMessageHash(messageHash), signature);
  says: withdraw recovers the signer of the withdrawal message
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 157
  has: return ecrecover(messageHash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: isval
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 92
  has: 'require(IValidator(vault).isValidator(signer), "withdraw: invalid signature");'
  says: the recovered address must be a validator of the whitelist contract
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 97
  has: IERC20(underlying).transfer(receiver, amount);
  says: a valid withdrawal transfers the underlying token to the receiver
  for:
  - what
- id: deposit
  source: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  file: contracts/CosmosBridge.sol
  line: 71
  has: IERC20(token).transferFrom(from, _self, amount);
  says: any caller deposits its own tokens into the bridge
  for:
  - whose
- id: vault
  call: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  fn: vault()(address)
  is: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  says: the whitelist contract the bridge asks
  for:
  - action
  - what
- id: usdc
  call: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  fn: underlying()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the bridged token is USDC
  for:
  - what
- id: tdep
  call: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  fn: totalDeposits()(uint256)
  is: '702257070'
  says: the bridge records 702.26 USDC of deposits
  for:
  - whose
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  is: '702257070'
  says: the bridge holds exactly its recorded deposits in USDC
  for:
  - whose
- id: setval
  source: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  file: contracts/WhiteListVault.sol
  lines:
  - 21
  - 29
  has: function setValidator(address account) external onlyOwner {
  says: the whitelist's owner adds or removes a validator
  for:
  - action
  - evidence-2
  - justification
- id: vowner
  call: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  fn: owner()(address)
  is: '0x046948af48678ab4ab478a3732ca6ab21b13513a'
  says: the whitelist's owner
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x046948af48678ab4ab478a3732ca6ab21b13513a'
  min: 12
  says: the owner is an account that has sent transactions
  for:
  - justification
- id: count
  call: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  fn: validatorCount()(uint256)
  is: '5'
  says: the whitelist counts 5 validators
  for:
  - notes
- id: wtx
  tx: '0xd42da4a7e30ed9e86cfac635f8d31a3a75ab8a735d456c72b3f283ee86b2cec2'
  to: '0xe4e22a524f2b104cb71fb154f72736bd02722ff4'
  ok: true
  says: a withdrawal from the bridge that succeeded
  for:
  - evidence-3
- id: rec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x4fb528dc87f9ef4f6abea13864370182c4256298a78a6d3db7731433fe1a69fd000000000000000000000000000000000000000000000000000000000000001b74091446c1ba867a3c4cad7e03d1b3761293e73ddf756ca789b33ebe6eb385a474858ab2d0720c765a5c2f882d4b8e33c18806f4f055011c0353961eb55ac91c'
  is: '0x000000000000000000000000d1a080d671fd84a117c8261b5e328de04fcd7fd9'
  says: that withdrawal's signature over its signed message recovers 0xd1a080d6
  for:
  - evidence-3
- id: sgval
  call: '0x1b0adaf78383a55ef8444caf9b27adb57b4d8402'
  fn: isValidator(address)(bool)
  args:
  - '0xd1a080d671fd84a117c8261b5e328de04fcd7fd9'
  is: 'true'
  says: the whitelist lists that signer as a validator
  for:
  - evidence-3
- id: sgcode
  code: '0xd1a080d671fd84a117c8261b5e328de04fcd7fd9'
  is: empty
  says: the validator's account has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4e22a52, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CosmosBridge (verified, the deployed WhiteListVault): withdraw recovers the signer with plain
    ecrecover (line 157) and pays out USDC only if the whitelist contract''s isValidator returns true for it; no
    ERC-1271 path. A validator that takes real code stops counting, and the whitelist''s owner (also the bridge''s,
    an EIP-7702-delegated account that can still call) can swap it with setValidator first: a migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL, impact liveness. Five validators are listed. In use: 44 transactions
    in 90 days; the 702 USDC equals totalDeposits (users). One other address runs this code; the dossier does not
    name it, so no row was added. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (CosmosBridge.sol:85-100) pays USDC on one ecrecover'd signer that WhiteListVault.isValidator lists; setValidator (onlyOwner, 21-29) rotates it, owner live"
  claims: "a758557d99a63f47430e0ae6188cc8d6fc9b14ba71585fc82e8f287eb45e1549"
related: []
---

## What happens

This bridge pays out its USDC when one validator listed in a separate whitelist contract signs the withdrawal with ECDSA. A validator whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0xe4e22a524f2b104cb71fb154f72736bd02722ff4#code) recovers the signer with ecrecover and requires the whitelist to list it as a validator.
- [setValidator](https://etherscan.io/address/0x1b0adaf78383a55ef8444caf9b27adb57b4d8402#code) lets the whitelist's owner add or remove a validator.
- [A past withdrawal](https://etherscan.io/tx/0xd42da4a7e30ed9e86cfac635f8d31a3a75ab8a735d456c72b3f283ee86b2cec2) was signed by a listed validator whose account has no code.

## Reviewer notes

### Mechanism

withdraw (CosmosBridge.sol, lines 85-100) hashes receiver, amount and nonce, recovers the signer of the Ethereum signed message with ecrecover (lines 138-158), and requires vault.isValidator(signer) (line 92), then transfers the USDC. One signature from one listed validator is enough. vault is the WhiteListVault at 0x1b0adaf7..., whose isValidator reads a mapping set by setValidator (onlyOwner, lines 21-29); it lists 5 validators at the block. The owner of both contracts is 0x046948af..., an account with an EIP-7702 delegation and nonce 12, so it can act. The bridge owner can also point the bridge at another whitelist with setVault (lines 42-44). The withdrawal 0xd42da4a7 (block 26,243,634) recovers 0xd1a080d6..., which the whitelist lists and which has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: withdraw only asks isValidator of the recovered address (lines 85-100).
- Ruled out: a direct payout without a signature: emergencyWithdraw (lines 102-109) sends only the balance above totalDeposits to a fixed address, and totalDeposits equals the balance at the block.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: a signature others already acted on: any one of the 5 listed validators can sign a new withdrawal for an unused nonce, so a validator migrating voids no payout for good; same shape as the filed Celer bridge notice.
- Ruled out: the other address of this code family: the dossier names none and the study's tables list only the second code hash, so it is not checked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
