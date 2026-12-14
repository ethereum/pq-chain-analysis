---
id: zenigamevault-1108d886-rotate-signer-before-migrating
format: 2
title: Zeni vault withdrawals stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner, the same account, can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  name: ZeniGameVault
  code: verified
  code_url: https://etherscan.io/address/0x1108d88622159d7e9ee604908f78ebba592416a0#code
  copies: 2
  family: becce4467b12764a9ed5f606885a9668
  upgradeable: 'no'
  admin: '0xe7747e4b9c9eb0ace86abb5d91607e6b9719c8b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before the account that holds the signer key takes real code.
evidence_level: source
checks:
- id: wd-recover
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  lines:
  - 220
  - 221
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: withdrawFromGame recovers the signature with ECDSA and requires it to equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: wd-pay
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  line: 235
  has: bool success = zeniToken.transfer(msg.sender, amountAfterFee);
  says: after the check, the vault transfers Zeni to the caller
  for:
  - evidence-1
  - what
- id: fu-recover
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  lines:
  - 268
  - 269
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: withdrawForUser checks the same stored key
  for:
  - notes
- id: fu-owner
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  line: 253
  has: ) external onlyOwner nonReentrant {
  says: withdrawForUser is owner-only
  for:
  - notes
- id: ar-recover
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  lines:
  - 179
  - 180
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: autoRefill checks the same stored key
  for:
  - notes
- id: ar-flag
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  line: 164
  has: require(autoRefillEnabled, "Auto refill not enabled");
  says: autoRefill runs only when autoRefillEnabled is on
  for:
  - notes
- id: ar-set
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  lines:
  - 103
  - 104
  has: function setAutoRefillEnabled(bool _enabled) external onlyOwner {
  says: the owner can turn autoRefill on
  for:
  - notes
- id: ar-off
  call: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  fn: autoRefillEnabled()(bool)
  is: 'false'
  says: autoRefill is off at the block
  for:
  - notes
- id: opw
  call: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  fn: operationalWallet()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no operational wallet is set at the block
  for:
  - notes
- id: deposit
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  lines:
  - 137
  - 141
  has: function depositToGame(uint256 _amount) external nonReentrant {
  says: anyone can deposit Zeni into the vault
  for:
  - notes
- id: sweep
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  lines:
  - 360
  - 366
  has: bool success = zeniToken.transfer(_to, balance);
  says: the owner can move all Zeni out with emergencyWithdraw, without a signature
  for:
  - notes
- id: rotate
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  line: 297
  has: signerAddress = _newSigner;
  says: updateSigner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotate-owner
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: contract/eth/ZeniGameVault.sol
  line: 293
  has: function updateSigner(address _newSigner) external onlyOwner {
  says: only the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: recover then reverts with ECDSAInvalidSignature
  for:
  - what
- id: ecrecover
  source: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, with all remaining gas
  for:
  - notes
- id: no1271
  selector: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: owner
  call: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  fn: owner()(address)
  is: '0xe7747e4b9c9eb0ace86abb5d91607e6b9719c8b2'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  fn: signerAddress()(address)
  is: '0xe7747e4b9c9eb0ace86abb5d91607e6b9719c8b2'
  says: the stored signer is the owner's account
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xe7747e4b9c9eb0ace86abb5d91607e6b9719c8b2'
  is: empty
  says: the owner and signer account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xe7747e4b9c9eb0ace86abb5d91607e6b9719c8b2'
  is: 74
  says: the owner and signer account has sent 74 transactions, so its key is live
  for:
  - action
  - justification
- id: token
  call: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  fn: zeniToken()(address)
  is: '0x9c6666d5ff4b53b5eb3bd866664c15d0bfcecaa7'
  says: the vault's token at the block
  for:
  - what
- id: token-sym
  call: '0x9c6666d5ff4b53b5eb3bd866664c15d0bfcecaa7'
  fn: symbol()(string)
  is: ZENI
  says: the token's symbol is ZENI
  for:
  - notes
- id: zeni-bal
  call: '0x9c6666d5ff4b53b5eb3bd866664c15d0bfcecaa7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1108d88622159d7e9ee604908f78ebba592416a0'
  is: '0'
  says: the vault holds no Zeni
  for:
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1108d88622159d7e9ee604908f78ebba592416a0'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
- id: born-before
  code: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  at: 23490682
  is: empty
  says: no code at block 23,490,682
  for:
  - notes
- id: born
  code: '0x1108d88622159d7e9ee604908f78ebba592416a0'
  at: 23490683
  is: contract
  says: the vault's code is there at block 23,490,683
  for:
  - notes
- id: sib-code
  code: '0x3474d16fb1f75ec1dc3ee130420e999d57d20a5f'
  is: contract
  bytes: 6087
  says: the other vault is a 6,087-byte contract
  for:
  - notes
- id: sib-owner
  call: '0x3474d16fb1f75ec1dc3ee130420e999d57d20a5f'
  fn: owner()(address)
  is: '0xe7747e4b9c9eb0ace86abb5d91607e6b9719c8b2'
  says: it has the same owner
  for:
  - notes
- id: sib-signer
  call: '0x3474d16fb1f75ec1dc3ee130420e999d57d20a5f'
  fn: signerAddress()(address)
  is: '0xe7747e4b9c9eb0ace86abb5d91607e6b9719c8b2'
  says: it has the same signer
  for:
  - notes
- id: sib-zeni
  call: '0x9c6666d5ff4b53b5eb3bd866664c15d0bfcecaa7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3474d16fb1f75ec1dc3ee130420e999d57d20a5f'
  is: '0'
  says: it holds no Zeni either
  for:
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
- who: r-1108d886, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZeniGameVault: withdrawFromGame, withdrawForUser and autoRefill pay only if ECDSA recovers the
    one stored signer, which is the owner''s own EOA (74 txs); a zero recovery reverts ECDSAInvalidSignature until
    the owner calls updateSigner. Dormant: holds 0 ZENI and 0 ETH, autoRefill off; deposits stay open. The owner
    can already cancel vouchers (updateSigner, emergencyWithdraw), so this is a notice, not PQ-15. LOW -> INFORMATIONAL
    PQ-17, liveness. The refuter agreed. No corrections. Added row for the second vault 0x3474d16f.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm replaceable ECDSA signer gating player withdrawals, empty Zeni/ETH balances and disabled autoRefill; no duplicate or equivalent player exit exists."
  claims: "c31a7f479ed7ce7d52f9adcfb3dc5dcc33d4b1fc70adff83c10cdec6cede74ce"
related: []
---

## What happens

This vault pays players Zeni back against a signature from one stored server key, which is the owner's own account. At the block it holds no Zeni and no ETH. If that account takes real code, signed withdrawals stop until a new key is set; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawFromGame](https://etherscan.io/address/0x1108d88622159d7e9ee604908f78ebba592416a0#code) pays Zeni only if ECDSA recovers the stored signer; the owner can replace it with updateSigner.

## Reviewer notes

### Mechanism

withdrawFromGame (lines 202-239) hashes the caller, amount, nonce and vault address, recovers the signature with OpenZeppelin ECDSA (line 220) and requires the result to equal signerAddress (line 221), then transfers Zeni from the vault (line 235). withdrawForUser (248-287, onlyOwner) and autoRefill (158-194) check the same key (lines 268-269, 179-180). Under EIP-8151 ecrecover returns zero for a signer with real code; the library then reverts with ECDSAInvalidSignature (ECDSA.sol 143-144, 167). updateSigner (293-300, onlyOwner) replaces the key. At block 26,438,999 the owner and signerAddress are the same account 0xe774...c8b2, which has no code and has sent 74 transactions. The vault holds no Zeni (token 0x9c66...caa7, symbol ZENI) and no ETH, so the signed withdrawal has nothing to pay until someone deposits with depositToGame (lines 137-149, open to anyone). autoRefill is off (autoRefillEnabled false, operationalWallet unset); the owner can turn it on. The owner can also sweep all Zeni without a signature with emergencyWithdraw (360-368). The vault's code appeared at block 23,490,683 (none at 23,490,682).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector, and the three signed functions call only ECDSA.recover (lines 179, 220, 268).
- Ruled out: path closed for good: the vault is empty and autoRefill is off, but depositToGame is open to anyone and the owner, a live account, can enable autoRefill, so the signed path is dormant, not closed.
- Ruled out: breaks by itself: the recovery uses Solidity's ecrecover (ECDSA.sol 142), which forwards all gas; no fixed gas amount.
- Ruled out: the owner moving on: another vault at 0x3474d16fb1f75ec1dc3ee130420e999d57d20a5f is also 6,087 bytes, has the same owner and signer and holds no Zeni either; it is its own address and changes nothing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
