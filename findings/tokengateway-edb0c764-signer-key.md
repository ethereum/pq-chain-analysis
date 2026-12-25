---
id: tokengateway-edb0c764-signer-key
format: 2
title: "Token gateway pays withdrawals on one listed signer's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key drains the gateway; the owner can stop it and move funds, but a new gateway is needed."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  name: "TokenGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum signature before funding it."
evidence_level: source
checks:
- id: "entry"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [82, 89]
  has: ") external nonReentrant whenNotPaused {"
  says: "withdrawTokens runs while the contract is not paused and restricts no submitter"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  line: 99
  has: "address _signer = ECDSA.recover("
  says: "the signer of the withdrawal is recovered with OpenZeppelin ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "compare"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [114, 116]
  has: "if (!signers[_signer]) {"
  says: "the recovered address must be in the stored signers mapping, else the call reverts with TokenGateway__InvalidSignature"
  for: [evidence-1, what, justification, action, notes]
- id: "pay"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [129, 133]
  has: "IERC20(_token).safeTransfer(_receiver, _amount);"
  says: "an accepted withdrawal pays the token from the contract's own balance, and reverts if the balance is short"
  for: [what, notes]
- id: "libzero"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [142, 144]
  has: "if (signer == address(0)) {"
  says: "the library treats a recovery of zero as an invalid signature"
  for: [evidence-1, what]
- id: "librevert"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 167
  has: "revert ECDSAInvalidSignature();"
  says: "recover reverts with ECDSAInvalidSignature on an invalid signature"
  for: [evidence-1, what]
- id: "addsigners"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [170, 181]
  has: "function batchAddSigners(address[] calldata _signers) external onlyOwner {"
  says: "the owner can add signers"
  for: [evidence-2, what, notes]
- id: "removesigners"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [183, 193]
  has: "function batchRemoveSigners("
  says: "the owner can remove signers"
  for: [evidence-2, what, justification, action, notes]
- id: "owner"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "owner()(address)"
  is: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
  says: "the owner is 0x9371...e625"
  for: [evidence-2, what, whose, notes]
- id: "no-proxy"
  storage: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [notes]
- id: "no-upgrade"
  selector: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for: [notes]
- id: "ownersigner"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "signers(address)(bool)"
  args: ["0x93713d9da791a369b9a2a32630f5dde645e8e625"]
  is: true
  says: "the owner's own address is a signer"
  for: [evidence-2, what]
- id: "usdt"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "supportedTokens(address)(bool)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: true
  says: "USDT is a supported token"
  for: [what]
- id: "ethnot"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  fn: "supportedTokens(address)(bool)"
  args: ["0x0000000000000000000000000000000000000000"]
  is: false
  says: "ETH (address zero) is not a supported token"
  for: [what]
- id: "usdtbal"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xedb0c764f813fe4622eadd202af77ca8ab16973c"]
  is: 0
  says: "the contract holds 0 USDT"
  for: [what, whose]
- id: "ethbal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xedb0c764f813fe4622eadd202af77ca8ab16973c"]
  is: 0
  says: "the contract holds 0 ETH"
  for: [what, whose]
- id: "recover-funds"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  data: "0xf217ba6c0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093713d9da791a369b9a2a32630f5dde645e8e625"
  from: "0x93713d9da791a369b9a2a32630f5dde645e8e625"
  is: "0x"
  says: "the owner can remove a signer"
  for: [evidence-2, justification, action]
- id: "recover-funds-other"
  call: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  data: "0xf217ba6c0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000093713d9da791a369b9a2a32630f5dde645e8e625"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action]
- id: "govrecover"
  source: "0xedb0c764f813fe4622eadd202af77ca8ab16973c"
  file: "contracts/TokenGateway.sol"
  lines: [199, 212]
  has: "function governanceRecover("
  says: "the owner can move any ETH or token out without a signature"
  for: [evidence-3, whose, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawTokens pays on a listed signer's ecrecover; the owner can remove signers and recover funds, but a new gateway is needed; MEDIUM."
  claims: "97550b42e7848a2fdde3bdce45ee5353300b7224792b94f7cdb3cf1d1eaa3401"
related:
- tokengateway-edb0c764-rotate-signer-before-migrating
---

## What happens

This gateway pays USDT withdrawals that a listed signer signed with ECDSA. Its code restricts no submitter. It holds no USDT at this block. A quantum attacker who derives that key can sign whatever is deposited over to any address.

## Evidence

- [withdrawTokens](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) needs the signer recovered with ECDSA to be in its signer list; a zero recovery reverts with ECDSAInvalidSignature.
- [batchAddSigners](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) and batchRemoveSigners let the owner change the signer list; the owner, 0x9371...e625, has no code and is itself a signer.
- [governanceRecover](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) lets the owner move any ETH or token out, to a new gateway.

## Reviewer notes

### Mechanism

withdrawTokens (82-134) requires a supported token, an unused order and an unpaused contract, recovers the signer of (token, amount, receiver, user, order, this contract) with OpenZeppelin ECDSA (99), requires signers[signer] (114), marks the order and pays. batchAddSigners, batchRemoveSigners and governanceRecover are the owner's: removing the signers ends the forgery and governanceRecover moves the funds, while a new gateway that checks another scheme is still needed. Not a proxy. Rated MEDIUM (exposure rubric, step 3).

### Checks

- eth_getCode at block 26,700,000: 4,979 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x93713d9da791a369b9a2a32630f5dde645e8e625
- Etherscan for 0xedb0c764f813fe4622eadd202af77ca8ab16973c: verified, name TokenGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a restriction on who may submit: withdrawTokens has none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; the owner can remove signers and move funds, and a new gateway is the fix.
