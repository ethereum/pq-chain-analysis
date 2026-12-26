---
id: weightedecdsavalidator-ed892441-owner-keys
format: 2
title: "Kernel accounts act on weighted guardians' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys take an account; the account can replace them by its own call."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xed89244160cfe273800b58b1b534031699dfeeee"
  name: "WeightedECDSAValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Install a module that checks post-quantum signatures and uninstall this one."
evidence_level: source
checks:
- id: "sig1271"
  source: "0xed89244160cfe273800b58b1b534031699dfeeee"
  file: "src/validator/WeightedECDSAValidator.sol"
  line: 293
  has: "address signer = ECDSA.recover(hash, data[i * 65:(i + 1) * 65]);"
  says: "isValidSignatureWithSender recovers each signature with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "weight1271"
  source: "0xed89244160cfe273800b58b1b534031699dfeeee"
  file: "src/validator/WeightedECDSAValidator.sol"
  lines: [294, 296]
  has: "totalWeight += guardian[signer][msg.sender].weight;"
  says: "the recovered guardian's weight is added and compared with the threshold"
  for: [evidence-1, what, justification, action, notes]
- id: "opsig"
  source: "0xed89244160cfe273800b58b1b534031699dfeeee"
  file: "src/validator/WeightedECDSAValidator.sol"
  line: 232
  has: "signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig[sig.length - 65:]);"
  says: "the last signature of a user operation is recovered with ECDSA"
  for: [what, notes]
- id: "opguard"
  source: "0xed89244160cfe273800b58b1b534031699dfeeee"
  file: "src/validator/WeightedECDSAValidator.sol"
  line: 242
  has: "if (passed && guardian[signer][msg.sender].weight != 0) {"
  says: "the operation passes only if that signer is an enabled guardian"
  for: [what, notes]
- id: "approve"
  source: "0xed89244160cfe273800b58b1b534031699dfeeee"
  file: "src/validator/WeightedECDSAValidator.sol"
  lines: [141, 142]
  has: "require(guardian[msg.sender][_kernel].weight != 0, \"Guardian not enabled\");"
  says: "a guardian can vote by its own call"
  for: [what, notes]
- id: "renew"
  source: "0xed89244160cfe273800b58b1b534031699dfeeee"
  file: "src/validator/WeightedECDSAValidator.sol"
  lines: [121, 139]
  has: "_addGuardians(_guardians, _weights, msg.sender);"
  says: "renew, called by the account, removes its guardians and installs a new set"
  for: [evidence-2, justification, notes]
- id: "acct"
  call: "0xed89244160cfe273800b58b1b534031699dfeeee"
  fn: "weightedStorage(address)(uint24,uint24,uint48,address)"
  args: ["0x868a664d6fb0b2ffef025a5b85287ce469eef090"]
  is: ["200", "100", "0", "0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba"]
  says: "account 0x868a…f090 has total weight 200, threshold 100, no delay"
  for: [evidence-3, notes]
- id: "acctguard"
  call: "0xed89244160cfe273800b58b1b534031699dfeeee"
  fn: "guardian(address,address)(uint24,address)"
  args: ["0x880ca269ce5b77ef0a1ea1029a9cf55cc82b8cba", "0x868a664d6fb0b2ffef025a5b85287ce469eef090"]
  is: ["100", "0xe687338f475f111c00bac4277697dfd1652f32d5"]
  says: "guardian 0x880c…8cba has weight 100 for that account"
  for: [evidence-3]
- id: "perkernel"
  source: "0xed89244160cfe273800b58b1b534031699dfeeee"
  file: "src/validator/WeightedECDSAValidator.sol"
  line: 52
  has: "mapping(address kernel => WeightedECDSAValidatorStorage) public weightedStorage;"
  says: "each user's account keeps its own guardian settings"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignatureWithSender and validateUserOp add guardian weight only from ECDSA-recovered signatures; renew replaces an account's set; account 0x868a meets its threshold with one guardian"
  claims: "8a5da51e3fc485c95b10556e581aa8acdb65d3bcd5edbe0b7f08340f312482ef"
related:
- weightedecdsavalidator-ed892441-rotate-signer-before-migrating
---

## What happens

Kernel accounts that install this module act when guardians with enough weight sign with ECDSA. A quantum attacker who derives those guardians' keys can sign operations that move everything the account holds.

## Evidence

- [isValidSignatureWithSender](https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code) counts a guardian's weight only from an ECDSA-recovered signature.
- [renew](https://etherscan.io/address/0xed89244160cfe273800b58b1b534031699dfeeee#code) lets an account replace all its guardians, their weights and its threshold by its own call.
- [Account 0x868a…f090](https://etherscan.io/address/0x868a664d6fb0b2ffef025a5b85287ce469eef090) uses this module: one guardian's weight of 100 meets its threshold of 100.

## Reviewer notes

### Mechanism

Each account keeps its own guardians, weights, threshold and delay. isValidSignatureWithSender (280-304) and validateUserOp (189-259) recover each signature with ECDSA and add a stored guardian's weight; no guardian is asked through ERC-1271. The account's renew replaces the whole set. Rated MEDIUM (exposure rubric, step 3): each account acts for itself.

### Checks

- eth_getCode at block 26,700,000: 9,678 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xed89244160cfe273800b58b1b534031699dfeeee: verified, name WeightedECDSAValidator
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one guardian being enough where the threshold asks for more weight.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
