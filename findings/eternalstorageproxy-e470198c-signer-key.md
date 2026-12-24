---
id: eternalstorageproxy-e470198c-signer-key
format: 2
title: "USDT bridge pays out on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out all the USDT in the bridge; its upgrade key can replace the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe470198cda121da5b6ad349d3577b166e5985917"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe470198cda121da5b6ad349d3577b166e5985917#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2c1686fbba3041c0c91b037a0c2445a57c559ec0"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to require a post-quantum validator signature on each withdrawal."
evidence_level: source
checks:
- id: "impl"
  call: "0xe470198cda121da5b6ad349d3577b166e5985917"
  fn: "implementation()(address)"
  is: "0x125ab2cA5071b60433d90bCE2dfC8e1E83ADAD2B"
  says: "the proxy runs the ForeignBridgeErcToErc implementation 0x125ab2ca…"
  for:
  - proxy_of
  - upgradeable
- id: "upg-owner"
  call: "0xe470198cda121da5b6ad349d3577b166e5985917"
  fn: "upgradeabilityOwner()(address)"
  is: "0x2578Ed7F82494BE69bdD517aBF87E5F2c14Ae650"
  says: "the proxy's upgradeability owner is 0x2578ed7f…"
  for:
  - justification
  - upgradeable
  - action
  - admin
- id: "upgrade"
  source: "0xe470198cda121da5b6ad349d3577b166e5985917"
  file: "EternalStorageProxy.sol"
  line: 300
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "the upgradeability owner can point the proxy at new code"
  for:
  - justification
  - upgradeable
  - action
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe470198cda121da5b6ad349d3577b166e5985917"]
  is: 0
  says: "the bridge holds no USDT at the block"
  for:
  - what
- id: "token"
  call: "0xe470198cda121da5b6ad349d3577b166e5985917"
  fn: "erc20token()(address)"
  is: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
  says: "the bridged token is USDT"
  for:
  - what
- id: "exec"
  source: "0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b"
  file: "ForeignBridgeErcToErc.sol"
  lines: [935, 936]
  has: "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"
  says: "executeSignatures first checks the validators' signatures on the message"
  for:
  - what
  - evidence-1
- id: "recover"
  source: "0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b"
  file: "ForeignBridgeErcToErc.sol"
  lines: [228, 229]
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "each signature is recovered with ecrecover and must come from a listed validator"
  for:
  - what
  - evidence-1
  - justification
- id: "release"
  source: "0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b"
  file: "ForeignBridgeErcToErc.sol"
  line: 1028
  has: "erc20token().safeTransfer(_recipient, amount);"
  says: "a signed message pays the bridged token to the recipient it names"
  for:
  - what
  - evidence-1
- id: "proxy-validators"
  call: "0xe470198cda121da5b6ad349d3577b166e5985917"
  fn: "validatorContract()(address)"
  is: "0x644e3cbC36f6b5D01c900065c732Df699Dcb492b"
  says: "the bridge's signatures are checked against validator contract 0x644e3cbc…"
  for:
  - what
  - evidence-2
- id: "required"
  call: "0x644e3cbc36f6b5d01c900065c732df699dcb492b"
  fn: "requiredSignatures()(uint256)"
  is: 1
  says: "one validator signature is required"
  for:
  - what
  - evidence-2
  - justification
- id: "validators"
  call: "0x644e3cbc36f6b5d01c900065c732df699dcb492b"
  fn: "validatorList()(address[])"
  is: ["0x042F7C46ACA3395cA8c8A623aB907aA673d53c99"]
  says: "the validator contract lists one validator"
  for:
  - what
  - evidence-2
  - justification
- id: "add-remove"
  source: "0x2cbf0039be9309c5db08fe7ec2d770330cf0e873"
  file: "BridgeValidators.sol"
  lines: [355, 363]
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the validator contract's owner adds and removes validators"
  for:
  - notes
- id: "val-owner"
  call: "0x644e3cbc36f6b5d01c900065c732df699dcb492b"
  fn: "owner()(address)"
  is: "0x2C1686fbBA3041c0C91b037a0C2445A57C559Ec0"
  says: "the validator contract's owner is 0x2c1686fb…"
  for:
  - notes
- id: "emptied"
  tx: "0xf24420411b1311b6a52374e05e64c0497a2399aef06d3e63be4b4c47c5947cbc"
  to: "0xe470198cda121da5b6ad349d3577b166e5985917"
  ok: true
  says: "the validator-signed message that paid out the balance succeeded"
  for:
  - evidence-3
  - what
- id: "before"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe470198cda121da5b6ad349d3577b166e5985917"]
  at: 26515183
  is: 361356537899
  says: "the bridge held 361,356.54 USDT the block before"
  for:
  - evidence-3
  - what
- id: "after"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe470198cda121da5b6ad349d3577b166e5985917"]
  at: 26515184
  is: 0
  says: "and nothing after it"
  for:
  - evidence-3
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: executeSignatures recovers with ecrecover against one listed validator, one signature required, the one signed message that paid out 361,356.54 USDT, and the upgradeability owner can upgrade"
  claims: "913b608c93eb0ed2c329f72fd0b22f1b9d341580a607ba859fa260ee26d5abb9"
related:
- eternalstorageproxy-e470198c-rotate-signer-before-migrating
---

## What happens

This bridge takes USDT for another chain and pays it back on a message signed with ECDSA by the one validator it lists. A quantum attacker who derives that key can sign messages that pay all the USDT in it to any address. Its whole balance last left that way, and it is empty now.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x125ab2ca5071b60433d90bce2dfc8e1e83adad2b#code) recovers each signature with ecrecover and requires a listed validator; a passing message pays the recipient it names.
- The [validator contract](https://etherscan.io/address/0x644e3cbc36f6b5d01c900065c732df699dcb492b) lists one validator and needs one signature.
- [One signed message](https://etherscan.io/tx/0xf24420411b1311b6a52374e05e64c0497a2399aef06d3e63be4b4c47c5947cbc) paid out the whole balance, 361,357 USDT, in block 26,515,184.

## Reviewer notes

### Mechanism

executeSignatures (ForeignBridgeErcToErc 0x125ab2ca, line 935) calls Message.hasEnoughValidSignatures, which recovers requiredSignatures() signatures (1) and asks the validator contract; then onExecuteMessage transfers the USDT. Any account can submit. Another validator would still sign with ECDSA; the fix is new code, from the upgradeability owner, one account. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x2c1686fbba3041c0c91b037a0c2445a57c559ec0
- Sourcify for 0xe470198cda121da5b6ad349d3577b166e5985917: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: claimTokens as a way out: it refuses the bridged token.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: the upgradeability owner upgrades; what it holds does not set the rating).
