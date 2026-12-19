---
id: bridge-fa1735af-rotate-signer-before-migrating
format: 2
title: Bridge deposits and withdrawals stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xfa1735af63f834644715a64b780e3d14bda2283b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf0d499f8050b1e4ce8449bfeb19bb349c17a199e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: w-recover
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: contracts/Bridge.sol
  line: 164
  has: address recovered = ethSignedMessageHash.recover(signature);
  says: withdraw recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: w-match
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: contracts/Bridge.sol
  line: 165
  has: require(recovered == _signer, "Invalid signature");
  says: withdraw requires the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: w-pay
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: contracts/Bridge.sol
  lines:
  - 171
  - 179
  has: IERC20(token).safeTransfer(recipient, amount);
  says: a valid withdraw sends ETH or tokens to the recipient
  for:
  - what
- id: d-call
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: contracts/Bridge.sol
  line: 79
  has: _verifyDepositSignature(recipient, tokenIn, amountIn, tokenOut, amountOut, rate, destinationChain, expiry,
    signature);
  says: deposit checks the signer's signature before taking the deposit
  for:
  - evidence-1
  - evidence-2
  - what
- id: d-match
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: contracts/Bridge.sol
  line: 120
  has: )).toEthSignedMessageHash().recover(signature) == _signer,
  says: the deposit signature is recovered with ECDSA and must be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: contracts/Bridge.sol
  lines:
  - 266
  - 268
  has: function setSigner(address signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: signer
  call: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  fn: _signer()(address)
  is: '0xa197819696B7620839bcE8b05CD84fD7373f4F8f'
  says: the stored signer
  for:
  - action
  - evidence-3
  - justification
- id: signer-code
  code: '0xa197819696b7620839bce8b05cd84fd7373f4f8f'
  is: empty
  says: the signer's account has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  fn: owner()(address)
  is: '0xf0D499F8050B1e4Ce8449bFEb19bb349c17a199e'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xf0d499f8050b1e4ce8449bfeb19bb349c17a199e'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: paused
  call: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa1735af63f834644715a64b780e3d14bda2283b'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: dep-tx
  tx: '0x7b41dd0ab1bd63bc42413848f86d33957a2ecc9ee6edff0533d4f4e6650b08d5'
  to: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  ok: true
  says: a transaction to the bridge succeeded
  for:
  - evidence-2
- id: dep-log
  logs: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  topic: '0xc2a044f30bd4db36719d975055b453fb6c4572828fb8ab588957d138c3badd55'
  from: 22962247
  to: 22962247
  count: 1
  says: the bridge emitted one Deposited event at block 22,962,247
  for:
  - evidence-2
- id: no1271
  selector: '0xfa1735af63f834644715a64b780e3d14bda2283b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the bridge has no ERC-1271 function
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
- who: r-fa1735af, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bridge 0xfa1735af: deposit and withdraw each recover an ECDSA signature with OpenZeppelin 4.9
    ECDSA.recover and require the stored _signer. A zero recovery reverts, so if the signer''s account takes real
    code both functions stop. setSigner (onlyOwner) replaces the signer. At block 26,438,999: _signer 0xa197...4f8f
    has no code; owner 0xf0d4...199e is an account with an EIP-7702 delegation to 0x63c0...e32b; the contract is
    not paused and holds no ETH. Deployed at block 22,962,194; a deposit at block 22,962,247 passed the signer check.
    There is no ERC-1271 path and no fixed gas. The owner can also take ETH and tokens out with withdrawFee and
    emergencyWithdraw. Live, INFORMATIONAL migration notice, PQ-17: rotate the signer before migrating. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm unpaused deposits and withdrawals require the stored ECDSA signer, which setSigner can replace; no alternate user path or duplicate covers this issue."
  claims: "2b889f3b01f8a475e5091b82ca467f9f9e9c936a75e13f3eb90e7240a460a34f"
related: []
---

## What happens

This bridge takes deposits and pays out withdrawals when one stored signer key signs them with ECDSA. If the signer's account takes real code, both stop until the owner sets a new key; an EIP-7702 delegation keeps working. It is not paused and holds no ETH.

## Evidence

- [deposit and withdraw](https://etherscan.io/address/0xfa1735af63f834644715a64b780e3d14bda2283b#code) recover an ECDSA signature and require the stored signer; the owner's setSigner replaces it.
- A [deposit](https://etherscan.io/tx/0x7b41dd0ab1bd63bc42413848f86d33957a2ecc9ee6edff0533d4f4e6650b08d5) at block 22,962,247 passed the signer check.
- The [signer](https://etherscan.io/address/0xa197819696b7620839bce8b05cd84fd7373f4f8f) has no code; the [owner](https://etherscan.io/address/0xf0d499f8050b1e4ce8449bfeb19bb349c17a199e) holds an EIP-7702 delegation.

## Reviewer notes

### Mechanism

deposit (whenNotPaused) calls _verifyDepositSignature, which hashes this address, the chain id, recipient, tokens, amounts, rate, destination chain and expiry with the signed-message prefix, recovers it with OpenZeppelin 4.9 ECDSA.recover and requires the stored _signer; it then marks the signature used and takes ETH or tokens. withdraw (whenNotPaused) hashes this address, the chain id, msg.sender, recipient, txId, token and amount, recovers it the same way, requires _signer, marks txId processed and sends ETH or tokens to the recipient. tryRecover reports a zero recovery as InvalidSignature and recover reverts, so under EIP-8151 a signer whose account has real code makes both revert. setSigner (onlyOwner) replaces _signer. At block 26,438,999 _signer is 0xa197...4f8f, an account without code; owner() is 0xf0d4...199e, an account with an EIP-7702 delegation to 0x63c0...e32b; paused() is false; the contract holds no ETH. The owner also has withdrawFee and emergencyWithdraw, which send ETH or a token to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature(bytes32,bytes) selector, and both checks compare the ECDSA recovery with _signer.
- Ruled out: a fault without anyone migrating: recover is OpenZeppelin's, which calls the precompile with all remaining gas, so no gas amount is fixed.
- Ruled out: a direct path for the same act: withdraw and deposit need the signer's signature whoever calls them; the owner's emergencyWithdraw pays the owner, not the recipient, a different act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
