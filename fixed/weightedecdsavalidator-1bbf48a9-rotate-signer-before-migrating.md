---
id: weightedecdsavalidator-1bbf48a9-rotate-signer-before-migrating
format: 2
title: A weighted wallet's guardian key stops counting once its account takes code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a guardian with real code; it can approve directly and bundle the operation itself, vouching first.'
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x1bbf48a9e979145be158d8ee624de28f6a285dd8'
  name: WeightedECDSAValidator
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1bbf48a9e979145be158d8ee624de28f6a285dd8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have each wallet renew its guardian set with fresh keys before a guardian's account takes real
  code.
evidence_level: source
sources:
- who: skylenet:T-01a29136-bee6-748f-af52-d3fa5856667e
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: module installed as a validator on a live account (isModuleInstalled true at the block); the key is recovered with plain ECDSA inside validateUserOp, where no vouch can be set (unfixed: no-vouch); every check re-ran ok on the node; INFORMATIONAL migration notice per the protocol-change rubric; no duplicate card for this address and pattern"
  claims: "d50edabb36ae91320014a8a390782a9a115533aea8fc0ff032d60ca5b9e3e2f1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: each guardian can approve by a direct call and bundle the wallet's operation itself, so its wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A guardian approves by a direct call (approve-direct) and can send the operation itself on EntryPoint v0.7, so its wallet vouches for the last signature: covered."
  claims: "880cc2c698853abb0dc9769656494198dfb914ffe21785a23917b4ac754d1aa3"
related: []
checks:
- id: installed
  call: "0x012eaa673076b563f9e3518ae4c4e7af6823b156"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0x1bbf48a9e979145be158d8ee624de28f6a285dd8", "0x"]
  is: true
  says: account 0x012e…b156 has this module installed as a validator at the block
  for: [notes]
- id: recover-last-sig
  source: '0x1bbf48a9e979145be158d8ee624de28f6a285dd8'
  file: WeightedECDSAValidator.sol
  lines:
  - 232
  - 236
  has: signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), sig[sig.length - 65:]);
  says: validation recovers the last signature with plain ECDSA and credits only a guardian with weight
    for the calling account
  for:
  - what
  - evidence-1
  - justification
- id: recover-approved
  source: '0x1bbf48a9e979145be158d8ee624de28f6a285dd8'
  file: WeightedECDSAValidator.sol
  lines:
  - 248
  - 249
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), userOp.signature);
  says: the approved-proposal path also recovers with plain ECDSA and accepts only a guardian with weight
  for:
  - what
- id: renew
  source: '0x1bbf48a9e979145be158d8ee624de28f6a285dd8'
  file: WeightedECDSAValidator.sol
  lines:
  - 121
  - 122
  has: function renew(address[] calldata _guardians, uint24[] calldata _weights, uint24 _threshold, uint48
    _delay)
  says: the calling wallet replaces the whole guardian set by its own call
  for:
  - justification
  - action
- id: validate-entry
  selector: '0x1bbf48a9e979145be158d8ee624de28f6a285dd8'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code, so the check runs in the account's user-operation validation
  for:
  - what
  - notes
- id: "account-code"
  storage: "0x012eaa673076b563f9e3518ae4c4e7af6823b156"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000654f12417cb258e73d4a87aa71b24adac5490f94"
  says: "that account runs the code at 0x654f1241"
  for:
  - notes
- id: "entrypoint"
  bytecode: "0x654f12417cb258e73d4a87aa71b24adac5490f94"
  has: "71727de22e5e9d8baf0edac6f37da032"
  says: "the account's code names EntryPoint v0.7"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
- id: "approve-direct"
  call: "0x1bbf48a9e979145be158d8ee624de28f6a285dd8"
  data: "0xb2e2c99b1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000012eaa673076b563f9e3518ae4c4e7af6823b156"
  from: "0xae8eabfe1cb184c2c6f5cf8b51773c78a24d7253"
  is: "0x"
  says: "a guardian approves a proposal by a direct call, with no signature"
  for:
  - what
  - justification
- id: "approve-other"
  call: "0x1bbf48a9e979145be158d8ee624de28f6a285dd8"
  data: "0xb2e2c99b1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000012eaa673076b563f9e3518ae4c4e7af6823b156"
  from: "0x7777777777777777777777777777777777777777"
  reverts: true
  says: "an account that is no guardian cannot approve"
  for:
  - notes
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
---
## What happens

Wallets install this module to run a weighted guardian set. Validation counts an ECDSA signature only for a guardian with weight. A guardian whose account takes real code can still approve by a direct call, and can send the wallet's operation itself, so its own wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x1bbf48a9e979145be158d8ee624de28f6a285dd8#code) recovers the signature with plain ECDSA and accepts only the key stored for the calling account.

## Reviewer notes

### Mechanism

The wallet's validateUserOp path recovers signatures with Solady `ECDSA.recover` (the precompile, no ERC-1271
branch) in two places: the proposal path (lines 215–225) and the last-signature path (line 232), then credits the
recovered address only if `guardian[signer][msg.sender].weight != 0` (line 242); the approved-proposal path does the
same (lines 248–249). A guardian whose account takes real code stops counting: its weight remains but recoveries no
longer name it. A guardian can approve a proposal by a direct call, `approve(bytes32,address)`, with no signature; the one who then sends handleOps on EntryPoint v0.7 has its own wallet run first and vouch for the last signature. The wallet replaces the whole set with `renew` (line 121), its own call, so each wallet can
rotate before a guardian migrates; the guardian cannot do it for the wallet. A related build of the same module
family is decompiled and carded separately (0xc79df9d5).

### Checks

- eth_getCode at block 26,660,000: 7,366 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x1bbf48a9e979145be158d8ee624de28f6a285dd8: verified, name WeightedECDSAValidator
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 path in validation; the recoveries use Solady's `ECDSA.recover` only
- The account named in the checks has one guardian, 0xae8eabfe1cb184c2c6f5cf8b51773c78a24d7253, whose weight meets the threshold alone.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-20: found by the ERC-7579 validator scan of #3845, read in #3855 (installed on 9 accounts by the block,
  XATU logs).
- 2026-12-20: confirmed by a second reader (#3908): every fact and check re-run at block 26,660,000; the module is installed as a validator on account 0x012eaa673076b563f9e3518ae4c4e7af6823b156 (isModuleInstalled); its recovery runs in validateUserOp, where no vouch can be set.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: each guardian can approve by a direct call and bundle the wallet's operation itself, so its wallet runs first and vouches.
