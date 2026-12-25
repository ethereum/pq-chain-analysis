---
id: contract-22af8321-signer-quorum
format: 2
title: "Native-token bridge pays out on validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pay out the ETH held; the owner can replace validators, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  name: "NativeBridge"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d704882266ce6affc5fec94e88eca5fc6442665"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "onlyval"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 388
  has: "require(_isValidator(msg.sender), \"Not validator\");"
  says: "the caller of the unlock function must be a validator"
  for:
  - evidence-1
  - what
- id: "verify"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 507
  has: "return recoverSigner(txKey, signature) == signer;"
  says: "the signature is accepted when the recovered address equals the signer passed in (the caller)"
  for:
  - evidence-1
  - what
- id: "addval"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 215
  has: "function addValidator(address validator) external onlyOwner {"
  says: "addValidator is owner-only"
  for:
  - evidence-2
  - justification
  - action
- id: "removeval"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 228
  has: "function removeValidator(address validator) external onlyOwner {"
  says: "removeValidator is owner-only"
  for:
  - evidence-2
- id: "ownable"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "@openzeppelin/contracts/access/Ownable.sol"
  line: 35
  has: "modifier onlyOwner() {"
  says: "onlyOwner is the Ownable modifier that checks the owner"
  for:
  - evidence-2
- id: "owner"
  call: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  fn: "owner()(address)"
  is: "0x8d704882266ce6AFfC5fec94e88Eca5Fc6442665"
  says: "the owner is this address"
  for:
  - evidence-2
- id: "ecrecover"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 498
  has: "return ecrecover(ethSignedMessageHash, v, r, s);"
  says: "the recovery is a plain ecrecover"
  for:
  - what
- id: "exec"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  lines: [428, 429]
  has: "if (signatureCount[payload.txKey] >= threshold) {"
  says: "the transfer runs once the signature count reaches the threshold"
  for:
  - what
- id: "src-count"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  lines: [427, 429]
  has: "if (signatureCount[payload.txKey] >= threshold) {"
  says: "the payout runs once the stored threshold of validators has signed"
  for:
  - what
  - name
- id: "validators"
  call: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  fn: "getValidators()(address[])"
  is: ["0x0a2a1f2c339ed0e82e8f1433cf66f5d7ffa674fb", "0x56da18befe983f9d928a0ad6a581aa20ea69aaf5", "0x9e27d2cba81e462a1f4b6eeb646ced29ac5fdea7"]
  says: "three validators are listed at the block"
  for:
  - notes
  - what
- id: "threshold"
  call: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  fn: "threshold()(uint256)"
  is: "2"
  says: "two validator signatures release a payout"
  for:
  - notes
  - what
- id: "val1-code"
  code: "0x0a2a1f2c339ed0e82e8f1433cf66f5d7ffa674fb"
  is: "empty"
  says: "the first validator is a key account"
  for:
  - notes
- id: "val2-code"
  code: "0x56da18befe983f9d928a0ad6a581aa20ea69aaf5"
  is: "empty"
  says: "the second validator is a key account"
  for:
  - notes
- id: "val3-code"
  code: "0x9e27d2cba81e462a1f4b6eeb646ced29ac5fdea7"
  is: "empty"
  says: "the third validator is a key account"
  for:
  - notes
- id: "owner-withdraw"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 883
  has: "function withdraw(address payable to, uint256 amount) external onlyOwner {"
  says: "the owner can also take the ETH out, with no signature"
  for:
  - notes
- id: "owner-live"
  nonce: "0x8d704882266ce6affc5fec94e88eca5fc6442665"
  min: 2
  says: "the owner key has sent transactions"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unLockTokenVL pays once threshold 2 of 3 key-account validators sign (NativeBridge.sol 427); no pause; owner replaces validators and withdraws"
  claims: "b1bc4cec7a1f5a59d52dfa1b4e9dee3395817c5b5a8100282fca875c2fcd0e85"
related:
- nativebridge-22af8321-rotate-signer-before-migrating
---

## What happens

This bridge pays out ETH when enough of its validators have each sent their own ECDSA signature of the transfer. A quantum attacker who derives those validators' keys can pay itself what the bridge holds. It holds no ETH at the block.

## Evidence

- [unLockTokenVL](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) requires the caller to be a validator whose ECDSA signature recovers to the caller.
- [addValidator](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) and removeValidator are owner-only.

## Reviewer notes

### Mechanism

Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to. The path is live at the block: unLockTokenVL has no pause check, and two of the three listed validators, all key accounts, release a payout. The owner, a key account, also moves ETH out directly with withdraw and replaces validators.

### Checks

- eth_getCode at block 26,700,000: 20,788 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8d704882266ce6affc5fec94e88eca5fc6442665
- Routescan for 0x22af8321d324d27dfedcf9955f75f99c79e32895: verified, name NativeBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: its source is now verified, so the name and code fields follow it; the validators, the threshold and the owner read at the block; MEDIUM kept (exposure rubric, step 3: a new deployment).