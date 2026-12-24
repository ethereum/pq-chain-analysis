---
id: eternalstorageproxy-7301cfa0-signer-key
format: 2
title: "SAI bridge pays out on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the SAI left in the bridge; its upgrade key can replace the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6#code
  proxy_of: "0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7fdda1dd4310b99f94af644ccb14b5660e92fd21"
value:
  usd: 155
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature, or pay the remaining SAI out."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5"
  file: "ForeignBridgeErcToNative.sol"
  lines: [172, 174]
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "each signature is recovered with ecrecover and the signer must be a listed validator"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "exec"
  source: "0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5"
  file: "ForeignBridgeErcToNative.sol"
  lines: [397, 409]
  has: "Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract());"
  says: "executeSignatures checks the validator signatures, then releases the transfer"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5"
  file: "ForeignBridgeErcToNative.sol"
  lines: [461, 463]
  has: "return erc20token().transfer(_recipient, _amount);"
  says: "a release transfers the bridge's ERC-20 token to the recipient"
  for:
  - what
  - evidence-1
- id: "impl"
  call: "0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6"
  fn: "implementation()(address)"
  is: "0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5"
  says: "the proxy runs ForeignBridgeErcToNative 0x37d5b903"
  for:
  - proxy_of
- id: "vc"
  call: "0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6"
  fn: "validatorContract()(address)"
  is: "0xb289f0e6fbdff8eee340498a56e1787b303f1b6d"
  says: "the bridge's validator contract is 0xb289f0e6"
  for:
  - what
  - evidence-2
- id: "sai"
  call: "0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6"
  fn: "erc20token()(address)"
  is: "0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359"
  says: "the bridge's token is SAI"
  for:
  - what
- id: "sai-bal"
  call: "0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6"]
  is: "1173370721166252153"
  says: "the bridge holds about 1.17 SAI"
  for:
  - what
  - evidence-3
  - whose
- id: "sai-live"
  call: "0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359"
  fn: "stopped()(bool)"
  is: "false"
  says: "SAI transfers are not stopped"
  for:
  - notes
- id: "req"
  call: "0xb289f0e6fbdff8eee340498a56e1787b303f1b6d"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature releases a transfer"
  for:
  - what
  - evidence-2
  - justification
- id: "count"
  call: "0xb289f0e6fbdff8eee340498a56e1787b303f1b6d"
  fn: "validatorCount()(uint256)"
  is: "1"
  says: "the validator contract lists one validator"
  for:
  - what
  - evidence-2
  - justification
- id: "isval"
  call: "0xb289f0e6fbdff8eee340498a56e1787b303f1b6d"
  fn: "isValidator(address)(bool)"
  args: ["0x9ad83402c19af24f76afa1930a2b2eec2f47a8c5"]
  is: "true"
  says: "0x9ad83402 is the validator"
  for:
  - evidence-2
- id: "add"
  source: "0x26fc9fc1c98607e1634f87b47e6798d436823299"
  file: "BridgeValidators.sol"
  lines: [169, 175]
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the owner can add a validator"
  for:
  - notes
- id: "remove"
  source: "0x26fc9fc1c98607e1634f87b47e6798d436823299"
  file: "BridgeValidators.sol"
  lines: [177, 183]
  has: "require(validatorCount() > requiredSignatures());"
  says: "the owner can remove a validator once more validators than required are listed"
  for:
  - notes
- id: "owner"
  call: "0xb289f0e6fbdff8eee340498a56e1787b303f1b6d"
  fn: "owner()(address)"
  is: "0x77d8f1a73713d9ccee07a39a837c5c68682fa7d2"
  says: "the validator contract's owner is 0x77d8f1a7"
  for:
  - notes
- id: "claim"
  source: "0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5"
  file: "ForeignBridgeErcToNative.sol"
  lines: [452, 453]
  has: "require(_token != address(erc20token()));"
  says: "the owner's claimTokens cannot take the bridge's SAI"
  for:
  - notes
  - whose
- id: "proxy-owner"
  call: "0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6"
  fn: "upgradeabilityOwner()(address)"
  is: "0x7fdda1dd4310b99f94af644ccb14b5660e92fd21"
  says: "the bridge proxy's upgrade owner is 0x7fdda1dd"
  for:
  - justification
  - action
  - upgradeable
  - admin
- id: "validator-key"
  code: "0x9ad83402c19af24f76afa1930a2b2eec2f47a8c5"
  is: empty
  says: "the validator is a key account"
  for:
  - notes
- id: "validator-sent"
  nonce: "0x9ad83402c19af24f76afa1930a2b2eec2f47a8c5"
  min: 1000
  says: "its key has sent transactions, so its public key is on chain"
  for:
  - notes
- id: "upgrade-key"
  code: "0x7fdda1dd4310b99f94af644ccb14b5660e92fd21"
  is: empty
  says: "the upgrade owner is a key account"
  for:
  - justification
  - notes
- id: "upgrade-key-sent"
  nonce: "0x7fdda1dd4310b99f94af644ccb14b5660e92fd21"
  min: 1
  says: "that key has sent transactions"
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: executeSignatures recovers one signature and requires the one listed validator (lines 172-174, 397-409), then pays SAI; claimTokens refuses SAI; the upgrade owner is a key"
  claims: "e2ffc951a8d1bfa91f3bc108514f83e0343071ddf637617e43533156a43db075"
related:
- eternalstorageproxy-7301cfa0-rotate-signer-before-migrating
---

## What happens

This older bridge still holds a little SAI users locked for another chain. It pays a withdrawal message signed with ECDSA by the one validator it lists. A quantum attacker who derives that key can sign a message that pays the SAI to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x37d5b903a8fbd0d9f44f9f719fc33603189f2ff5#code) recovers each signature with ecrecover, requires a listed validator and pays the recipient.
- The [validator contract](https://etherscan.io/address/0xb289f0e6fbdff8eee340498a56e1787b303f1b6d) lists one validator and needs one signature.
- The bridge holds [1.17 SAI](https://etherscan.io/address/0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6).

## Reviewer notes

### Mechanism

executeSignatures calls Message.hasEnoughValidSignatures, which recovers requiredSignatures() signatures (1) and asks the validator contract, then transfers SAI. The upgradeability owner 0x7fdda1dd can replace the code. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,137 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x7301cfa0e1756b71869e93d4e4dca5c7d0eb0aa6: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 1 priced token = $155
- Ruled out: claimTokens as a way out: it refuses the bridge's token.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on executeSignatures at the block: one listed validator's signature, a message naming this bridge and an unrelayed hash; there is no pause or execution limit. The path is live.
- whose: SAI leaves only by a validator-signed release to a user (claimTokens refuses it), so it backs users' bridged transfers.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards, the validator and the upgrade key read, whose set to users; MEDIUM kept (step 3: the upgrade key's upgrade).
