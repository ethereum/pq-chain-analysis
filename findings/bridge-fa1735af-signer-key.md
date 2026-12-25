---
id: bridge-fa1735af-signer-key
format: 2
title: "Bridge pays withdrawals on one stored key's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out all deposits; the owner can replace the signer by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa1735af63f834644715a64b780e3d14bda2283b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf0d499f8050b1e4ce8449bfeb19bb349c17a199e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "w-recover"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  line: 164
  has: "address recovered = ethSignedMessageHash.recover(signature);"
  says: "withdraw recovers the signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "w-match"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  line: 165
  has: "require(recovered == _signer, \"Invalid signature\");"
  says: "withdraw requires the recovered address to be the stored signer"
  for: [evidence-1, what, justification, action, notes]
- id: "w-pay"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  lines: [171, 179]
  has: "IERC20(token).safeTransfer(recipient, amount);"
  says: "a valid withdraw sends ETH or tokens to the recipient"
  for: [what, notes]
- id: "d-call"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  line: 79
  has: "_verifyDepositSignature(recipient, tokenIn, amountIn, tokenOut, amountOut, rate, destinationChain, expiry, signature);"
  says: "deposit checks the signer's signature before taking the deposit"
  for: [evidence-1, evidence-2, what, notes]
- id: "d-match"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  line: 120
  has: ")).toEthSignedMessageHash().recover(signature) == _signer,"
  says: "the deposit signature is recovered with ECDSA and must be the stored signer"
  for: [evidence-1, what, notes]
- id: "setter"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  lines: [266, 268]
  has: "function setSigner(address signer) external onlyOwner {"
  says: "the owner replaces the stored signer"
  for: [evidence-1, what, notes]
- id: "zero"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [139, 141]
  has: "if (signer == address(0)) {"
  says: "a zero recovery is reported as an invalid signature"
  for: [what, notes]
- id: "throw"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 27
  has: "revert(\"ECDSA: invalid signature\");"
  says: "recover reverts on an invalid signature"
  for: [what, notes]
- id: "owner"
  call: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  fn: "owner()(address)"
  is: "0xf0D499F8050B1e4Ce8449bFEb19bb349c17a199e"
  says: "the owner that can call setSigner"
  for: [what, notes]
- id: "paused"
  call: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused"
  for: [what, notes]
- id: "dep-tx"
  tx: "0x7b41dd0ab1bd63bc42413848f86d33957a2ecc9ee6edff0533d4f4e6650b08d5"
  to: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  ok: true
  says: "a transaction to the bridge succeeded"
  for: [evidence-2, notes]
- id: "dep-log"
  logs: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  topic: "0xc2a044f30bd4db36719d975055b453fb6c4572828fb8ab588957d138c3badd55"
  from: 22962247
  to: 22962247
  count: 1
  says: "the bridge emitted one Deposited event at block 22,962,247"
  for: [evidence-2, notes]
- id: "set-signer"
  call: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  data: "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001"
  from: "0xf0d499f8050b1e4ce8449bfeb19bb349c17a199e"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-1, justification, action, notes]
- id: "set-signer-other"
  call: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  data: "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-1, justification, action, notes]
- id: "pause-guard"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  line: 146
  has: "whenNotPaused"
  says: "withdraw carries whenNotPaused"
  for: [what, notes]
- id: "processed-guard"
  source: "0xfa1735af63f834644715a64b780e3d14bda2283b"
  file: "contracts/Bridge.sol"
  line: 149
  has: "require(!_processedHashes[txId], \"Transaction already processed\");"
  says: "a withdrawal id is paid once"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge pays withdrawals on one stored key's forgeable ECDSA signature."
  claims: "9b9c2a01a48c54731d0f625f4d4a23da7e1bb8118b55f76daa691f3c3ed31c5e"
related:
- bridge-fa1735af-rotate-signer-before-migrating
---

## What happens

This bridge takes deposits of ETH and tokens and pays withdrawals when one stored key signs them with ECDSA. A quantum attacker who derives that key can sign withdrawals of everything deposited to any address.

## Evidence

- [deposit and withdraw](https://etherscan.io/address/0xfa1735af63f834644715a64b780e3d14bda2283b#code) recover an ECDSA signature and require the stored signer; the owner's setSigner replaces it.
- A [deposit](https://etherscan.io/tx/0x7b41dd0ab1bd63bc42413848f86d33957a2ecc9ee6edff0533d4f4e6650b08d5) at block 22,962,247 passed the signer check.

## Reviewer notes

### Mechanism

withdraw hashes this address, the chain id, the sender, the recipient, a transaction id, the token and the amount, recovers the signer with OpenZeppelin ECDSA, requires _signer, marks the id and pays. deposit takes the same kind of signature. setSigner, withdrawFee and emergencyWithdraw are the owner's. Not a proxy. The signed path is live: the bridge is not paused and _signer is set; withdraw is open to any account and pays any recipient. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can replace the key meanwhile.

### Checks

- eth_getCode at block 26,700,000: 7,744 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf0d499f8050b1e4ce8449bfeb19bb349c17a199e
- Etherscan for 0xfa1735af63f834644715a64b780e3d14bda2283b: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: replaying a withdrawal: its id is marked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pause and replay guard read.
