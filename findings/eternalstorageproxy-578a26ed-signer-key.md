---
id: eternalstorageproxy-578a26ed-signer-key
format: 2
title: "USDC bridge pays out on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the locked USDC; its owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x578a26ed597f89a05e0e163607f42c51c5015945"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x578a26ed597f89a05e0e163607f42c51c5015945#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xed56547402b8368a4bfde7ae55cd8395757eace3"
value:
  usd: 120
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to require a post-quantum validator signature on each withdrawal."
evidence_level: source
checks:
- id: "pimpl"
  call: "0x578a26ed597f89a05e0e163607f42c51c5015945"
  fn: "implementation()(address)"
  is: "0x10244ea8d50818bc9805aea2c88b7092a6bba41e"
  says: "the proxy runs the ForeignBridgeErcToErc code at 0x10244ea8"
  for:
  - proxy_of
  - upgradeable
- id: "upgrade"
  source: "0x578a26ed597f89a05e0e163607f42c51c5015945"
  file: "EternalStorageProxy.sol"
  line: 300
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "the upgradeability owner can change the implementation"
  for:
  - justification
  - upgradeable
  - action
- id: "upowner"
  call: "0x578a26ed597f89a05e0e163607f42c51c5015945"
  fn: "upgradeabilityOwner()(address)"
  is: "0xed56547402b8368a4bfde7ae55cd8395757eace3"
  says: "the upgradeability owner is 0xed565474"
  for:
  - justification
  - upgradeable
  - action
  - admin
- id: "exec"
  source: "0x10244ea8d50818bc9805aea2c88b7092a6bba41e"
  file: "ForeignBridgeErcToErc.sol"
  line: 936
  has: "Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);"
  says: "executeSignatures checks the validators' signatures before relaying"
  for:
  - what
  - evidence-1
- id: "ecdsa"
  source: "0x10244ea8d50818bc9805aea2c88b7092a6bba41e"
  file: "ForeignBridgeErcToErc.sol"
  line: 228
  has: "address recoveredAddress = ecrecover(hash, v, r, s);"
  says: "each signature is recovered with ecrecover"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "isval"
  source: "0x10244ea8d50818bc9805aea2c88b7092a6bba41e"
  file: "ForeignBridgeErcToErc.sol"
  line: 229
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for:
  - what
  - evidence-1
- id: "release"
  source: "0x10244ea8d50818bc9805aea2c88b7092a6bba41e"
  file: "ForeignBridgeErcToErc.sol"
  line: 1024
  has: "return erc20token().transfer(_recipient, amount);"
  says: "a relayed message transfers the bridged token to the recipient"
  for:
  - what
  - evidence-1
- id: "locked"
  source: "0x10244ea8d50818bc9805aea2c88b7092a6bba41e"
  file: "ForeignBridgeErcToErc.sol"
  lines: [1012, 1013]
  has: "Since bridged tokens are locked at this contract"
  says: "the bridged token held here is users' locked deposits, which claimTokens cannot take"
  for:
  - what
  - whose
- id: "vc"
  call: "0x578a26ed597f89a05e0e163607f42c51c5015945"
  fn: "validatorContract()(address)"
  is: "0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6"
  says: "the bridge trusts the validator contract 0x8bbe8862"
  for:
  - what
  - evidence-2
- id: "token"
  call: "0x578a26ed597f89a05e0e163607f42c51c5015945"
  fn: "erc20token()(address)"
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the bridged token is USDC"
  for:
  - what
- id: "bal"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x578a26ed597f89a05e0e163607f42c51c5015945"]
  is: "120000000"
  says: "the bridge holds 120 USDC"
  for:
  - what
  - evidence-3
  - whose
- id: "req"
  call: "0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature is required"
  for:
  - what
  - evidence-2
  - justification
- id: "list"
  call: "0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6"
  fn: "validatorList()(address[])"
  is: ["0xf7818e1346fab95ac979ebea6f3571b275f6c775"]
  says: "the validator contract lists one validator, 0xf7818e13"
  for:
  - what
  - evidence-2
  - justification
- id: "add"
  source: "0x8b2835027b653de74bc17bcf23f40b3cfc5560a1"
  file: "BridgeValidators.sol"
  lines: [355, 358]
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the owner can add a validator"
  for:
  - notes
- id: "remove"
  source: "0x8b2835027b653de74bc17bcf23f40b3cfc5560a1"
  file: "BridgeValidators.sol"
  lines: [360, 363]
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the owner can remove a validator"
  for:
  - notes
- id: "vowner"
  call: "0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6"
  fn: "owner()(address)"
  is: "0xed56547402b8368a4bfde7ae55cd8395757eace3"
  says: "the validator contract's owner is 0xed565474"
  for:
  - notes
- id: "limit"
  call: "0x578a26ed597f89a05e0e163607f42c51c5015945"
  fn: "withinExecutionLimit(uint256)(bool)"
  args: [120000000]
  is: true
  says: "a release of all 120 USDC is within the execution limits at the block"
  for:
  - notes
- id: "validator-key"
  code: "0xf7818e1346fab95ac979ebea6f3571b275f6c775"
  is: empty
  says: "the validator is a key account"
  for:
  - notes
- id: "validator-sent"
  nonce: "0xf7818e1346fab95ac979ebea6f3571b275f6c775"
  min: 1
  says: "its key has sent transactions, so its public key is on chain"
  for:
  - notes
- id: "owner-key"
  code: "0xed56547402b8368a4bfde7ae55cd8395757eace3"
  is: empty
  says: "the owner is a key account"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures recovers with ecrecover and requires the one listed validator (lines 228-229, 936), within limits for 120 USDC; the owner key upgrades"
  claims: "ca1db2dab16962a50109bfaacb59954ca05b3d83bfb238fe86bb5f86e1dde220"
related:
- eternalstorageproxy-578a26ed-rotate-signer-before-migrating
---

## What happens

This bridge holds USDC users locked for another chain. It pays a withdrawal message signed with ECDSA by the one validator it lists. A quantum attacker who derives that key can sign messages that pay the USDC to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x10244ea8d50818bc9805aea2c88b7092a6bba41e#code) recovers each signature with ecrecover and requires a listed validator, then pays the recipient.
- The [validator contract](https://etherscan.io/address/0x8bbe886294ac356c4ded8fc3e6acdd6683ac26b6) lists one validator and needs one signature.
- The bridge holds [120 USDC](https://etherscan.io/address/0x578a26ed597f89a05e0e163607f42c51c5015945).

## Reviewer notes

### Mechanism

executeSignatures (line 935) calls Message.hasEnoughValidSignatures (200-232), which recovers requiredSignatures() signatures (1) and asks the validator contract; then onExecuteMessage transfers the USDC. The same owner runs the validator list and the upgrades. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xed56547402b8368a4bfde7ae55cd8395757eace3
- Sourcify for 0x578a26ed597f89a05e0e163607f42c51c5015945: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 1 priced token = $120
- Ruled out: claimTokens as a way out: it refuses the bridged token.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on executeSignatures at the block: one listed validator's signature, a message naming this bridge, an unrelayed hash and the execution limits (1,000,000 USDC a transaction; releasing all 120 USDC is within them). The path is live.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: execution limits, the validator and the owner key read; MEDIUM kept (step 3: the owner's upgrade).
