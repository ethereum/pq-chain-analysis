---
id: eternalstorageproxy-4bc2af79-signer-key
format: 2
title: "DAI bridge pays out on one validator's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the locked DAI; its owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4bc2af7965db517d780cbc15b8ec5969932c76b8"
  name: "EternalStorageProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4bc2af7965db517d780cbc15b8ec5969932c76b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4fa5fe98fe0556c9af37542149d59b0bde52b17b"
value:
  usd: 1502
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to require a post-quantum validator signature on each withdrawal."
evidence_level: source
checks:
- id: "slot8"
  storage: "0x4bc2af7965db517d780cbc15b8ec5969932c76b8"
  slot: "0x8"
  is: "0x00000000000000000000000013bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  says: "the proxy keeps its implementation, 0x13bb76fe, in storage slot 8"
  for:
  - proxy_of
  - upgradeable
- id: "upgrade"
  source: "0x4bc2af7965db517d780cbc15b8ec5969932c76b8"
  file: "EternalStorageProxy.sol"
  line: 300
  has: "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"
  says: "the upgradeability owner can change the implementation"
  for:
  - justification
  - upgradeable
  - action
- id: "upowner"
  call: "0x4bc2af7965db517d780cbc15b8ec5969932c76b8"
  fn: "upgradeabilityOwner()(address)"
  is: "0x4fa5fe98fe0556c9af37542149d59b0bde52b17b"
  says: "the proxy's upgradeability owner is 0x4fa5fe98"
  for:
  - justification
  - upgradeable
  - action
  - admin
- id: "exec"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 753
  has: "Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract(), false);"
  says: "executeSignatures checks the validators' signatures before paying"
  for:
  - what
  - evidence-1
- id: "ecdsa"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 222
  has: "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"
  says: "each signature is recovered with ecrecover"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "isval"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 223
  has: "require(_validatorContract.isValidator(recoveredAddress));"
  says: "the recovered address must be a listed validator"
  for:
  - what
  - evidence-1
- id: "release"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 842
  has: "return erc20token().transfer(_recipient, amount);"
  says: "a relayed withdrawal transfers the bridged token to the recipient"
  for:
  - what
  - evidence-1
- id: "deposit"
  source: "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e"
  file: "ForeignBridgeErcToErc.sol"
  line: 882
  has: "erc20token().transferFrom(_sender, address(this), _amount);"
  says: "users deposit the bridged token into the bridge with relayTokens"
  for:
  - what
  - whose
- id: "vc"
  call: "0x4bc2af7965db517d780cbc15b8ec5969932c76b8"
  fn: "validatorContract()(address)"
  is: "0x8a339ef672fc4d75f8b6451250f86f1c137939fa"
  says: "the bridge trusts the validator contract 0x8a339ef6"
  for:
  - what
  - evidence-2
- id: "token"
  call: "0x4bc2af7965db517d780cbc15b8ec5969932c76b8"
  fn: "erc20token()(address)"
  is: "0x6b175474e89094c44da98b954eedeac495271d0f"
  says: "the bridged token is DAI"
  for:
  - what
- id: "bal"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4bc2af7965db517d780cbc15b8ec5969932c76b8"]
  is: "1502000000000000000000"
  says: "the bridge holds 1,502 DAI"
  for:
  - what
  - evidence-3
  - whose
- id: "req"
  call: "0x8a339ef672fc4d75f8b6451250f86f1c137939fa"
  fn: "requiredSignatures()(uint256)"
  is: "1"
  says: "one validator signature is required"
  for:
  - what
  - evidence-2
  - justification
- id: "list"
  call: "0x8a339ef672fc4d75f8b6451250f86f1c137939fa"
  fn: "validatorList()(address[])"
  is: ["0x2dbe47fa44480c9e0ac27ea07ab2d4a674a097c4"]
  says: "the validator contract lists one validator"
  for:
  - what
  - evidence-2
  - justification
- id: "add"
  source: "0xbb40b35729ad181e8514296ddca95eea7cd0cbee"
  file: "BridgeValidators.sol"
  lines: [356, 359]
  has: "function addValidator(address _validator) external onlyOwner {"
  says: "the owner can add a validator"
  for:
  - notes
- id: "remove"
  source: "0xbb40b35729ad181e8514296ddca95eea7cd0cbee"
  file: "BridgeValidators.sol"
  lines: [361, 364]
  has: "function removeValidator(address _validator) external onlyOwner {"
  says: "the owner can remove a validator"
  for:
  - notes
- id: "vowner"
  call: "0x8a339ef672fc4d75f8b6451250f86f1c137939fa"
  fn: "owner()(address)"
  is: "0x4fa5fe98fe0556c9af37542149d59b0bde52b17b"
  says: "the validator contract's owner is 0x4fa5fe98"
  for:
  - notes
- id: "max-per-tx"
  call: "0x4bc2af7965db517d780cbc15b8ec5969932c76b8"
  fn: "executionMaxPerTx()(uint256)"
  is: "1500000000000000000000000"
  says: "one withdrawal message pays at most 1.5 million DAI"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: executeSignatures recovers with ecrecover (line 222) against one listed validator, one signature required, the bridge holds 1,502 DAI, and the upgradeability owner runs validators and upgrades"
  claims: "60cf6623d8005021e0ec607ee95a8e070037d1d7f3320aece47fe294cf4eae6f"
related:
- eternalstorageproxy-4bc2af79-rotate-signer-before-migrating
---

## What happens

This bridge holds DAI users locked for another chain. It pays a withdrawal message signed with ECDSA by the one validator it lists. A quantum attacker who derives that key can sign messages that pay the DAI to any address.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code) recovers each signature with ecrecover and requires a listed validator, then pays the recipient.
- The [validator contract](https://etherscan.io/address/0x8a339ef672fc4d75f8b6451250f86f1c137939fa) lists one validator and needs one signature.
- The bridge holds [1,502 DAI](https://etherscan.io/address/0x4bc2af7965db517d780cbc15b8ec5969932c76b8).

## Reviewer notes

### Mechanism

executeSignatures (line 752) calls Message.hasEnoughValidSignatures (204-227), which recovers requiredSignatures() signatures (1) and asks the validator contract; then onExecuteMessage transfers the DAI, up to 1.5 million per message. The same owner runs the validator list and the upgrades. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 992 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x4fa5fe98fe0556c9af37542149d59b0bde52b17b
- Sourcify for 0x4bc2af7965db517d780cbc15b8ec5969932c76b8: verified, name EternalStorageProxy
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1,502
- Ruled out: claimTokens as a way out: it refuses the bridged token.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: the upgradeability owner upgrades).
