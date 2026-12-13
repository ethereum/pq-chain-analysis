---
id: beringbridgelockbox-6fa35e84-oracle-signatures
format: 2
title: Bering lockbox releases locked XAUt on three of five oracles' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forged oracle keys release the locked XAUt; the fix is the owner moving it to a new lockbox with emergencyMigrate.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6fa35e84f2bae975175b7390fb1c361e1242b293"
  name: "BeringBridgeLockbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6fa35e84f2bae975175b7390fb1c361e1242b293#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc444c03d7446d35055a5e104e00316fa502a34a1"
value:
  usd: 57
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a lockbox that checks post-quantum oracle signatures and move the locked XAUt to it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 224
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 227
  has: if (!seen[j] && signer == oracles[j]) {
  says: the recovered address is matched against the stored oracles, each counted once
  for:
  - what
  - evidence-1
- id: threshold
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 12
  has: uint8 public constant THRESHOLD = 3;
  says: three matching oracles are needed
  for:
  - what
  - evidence-1
- id: lockfn
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 91
  has: token.safeTransferFrom(msg.sender, address(this), amount);
  says: users lock tokens into the lockbox
  for:
  - what
  - whose
- id: rotate
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  lines:
  - 169
  - 173
  has: function setOracles(address[5] calldata newOracles) external onlyOwner { _validateOracles(newOracles); oracles = newOracles;
  says: the owner replaces all five oracles
  for:
  - evidence-3
  - notes
- id: migrate
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  lines:
  - 175
  - 180
  has: token.safeTransfer(newLockbox, amount);
  says: the owner can move tokens out without oracle signatures
  for:
  - evidence-3
  - action
  - justification
- id: owner
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: owner()(address)
  is: '0xc444c03d7446d35055a5e104e00316fa502a34a1'
  says: the owner that can call setOracles
  for:
  - evidence-3
  - notes
- id: token
  call: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: token()(address)
  is: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  says: the locked token is XAUt
  for:
  - what
- id: release
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 164
  has: token.safeTransfer(recipient, amount);
  says: a release pays the signed amount to the signed recipient
  for:
  - what
  - evidence-2
  - justification
- id: verify
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 160
  has: _verify3of5(digest, signatures);
  says: the release first checks the oracles' signatures
  for:
  - what
  - evidence-1
- id: balance-only
  source: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  file: src/BeringBridgeLockbox.sol
  line: 155
  has: if (token.balanceOf(address(this)) < amount) revert InsufficientLockboxBalance();
  says: the only bound on the amount is the lockbox's balance
  for:
  - evidence-2
  - notes
- id: no-proxy
  storage: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x6fa35e84f2bae975175b7390fb1c361e1242b293'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
  - justification
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseAfterLiquidBurn recovers 3 of 5 oracle ECDSA signatures and pays the signed recipient; no upgrade, owner can only reset oracles or migrate"
  claims: "5412e7b5eb1a43b0e15f1ebc0b658ef9320aab51d260c3d1e1062b7f3f0eabee"
related: []
---

## What happens

This lockbox holds XAUt that users lock to bridge to Liquid, and releases it after a burn there when three of its five oracles sign, each signature recovered with ECDSA. A quantum attacker who derives three oracle keys can release everything the lockbox holds to any address.

## Evidence

- [releaseAfterLiquidBurn](https://etherscan.io/address/0x6fa35e84f2bae975175b7390fb1c361e1242b293#code) recovers each signature with ECDSA and needs three of the five stored oracles.
- It [pays](https://etherscan.io/address/0x6fa35e84f2bae975175b7390fb1c361e1242b293#code) the signed amount to the signed recipient, bounded only by the lockbox's balance.
- The [lockbox](https://etherscan.io/address/0x6fa35e84f2bae975175b7390fb1c361e1242b293) has no upgrade; its owner can replace the oracles with other ECDSA keys or move the tokens out.

## Reviewer notes

### Mechanism

releaseAfterLiquidBurn (BeringBridgeLockbox.sol 141-167) is open to anyone. It refuses a used burn outpoint and an amount above the balance, builds a digest of the burn outpoint, amount and recipient, and calls _verify3of5, which recovers each signature with OpenZeppelin ECDSA and counts distinct matches against the five oracles; three release the tokens. The release is not tied to a lock record. The owner, an account without code, can replace the oracles (setOracles) and move tokens to a new lockbox (emergencyMigrate, 175-182). Rated MEDIUM (exposure rubric, step 3): no upgrade, and setOracles installs only other ECDSA keys; the fix is a new lockbox that the owner moves the XAUt to with emergencyMigrate. Users have no withdrawal without signatures.

### Checks

- eth_getCode at block 26,600,000: 6,408 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xc444c03d7446d35055a5e104e00316fa502a34a1
- Sourcify/Blockscout for 0x6fa35e84f2bae975175b7390fb1c361e1242b293: verified, name BeringBridgeLockbox
- value at block 26,600,000: 0.00 ETH + 1 priced token = $57
- Ruled out: a pause, cap or delay on release. None is in the code.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
