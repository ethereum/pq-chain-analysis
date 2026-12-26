---
id: contract-22af8321-signer-quorum
format: 2
title: "Native-token bridge pays out on validators' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys pay out the ETH held; the owner can move that ETH to a new bridge with withdraw."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  name:
  project:
  label:
  code: "bytecode"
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
action: "Have the owner move the ETH with withdraw to a bridge that checks post-quantum validator signatures."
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
  - justification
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
- id: "owner-withdraw"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  lines: [883, 885]
  has: "function withdraw(address payable to, uint256 amount) external onlyOwner {"
  says: "withdraw is owner-only and sends the bridge's ETH to any address the owner names"
  for:
  - evidence-3
  - justification
  - action
- id: "owner-withdraw-to"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  line: 885
  has: "to.transfer(amount);"
  says: "withdraw pays the address the owner names, which can be a new bridge"
  for:
  - evidence-3
  - justification
- id: "owner-rescue"
  source: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  file: "contracts/NativeBridge.sol"
  lines: [877, 879]
  has: "function rescueTokenVL(uint256 amount) external onlyOwner {"
  says: "rescueTokenVL is owner-only and sends the bridge's ETH to the owner"
  for:
  - notes
- id: "owner-withdraw-call"
  call: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  fn: "withdraw(address,uint256)()"
  args: ["0x000000000000000000000000000000000000dEaD", 0]
  from: "0x8d704882266ce6affc5fec94e88eca5fc6442665"
  is: "0x"
  says: "withdraw from the owner succeeds at the block"
  for:
  - justification
  - notes
- id: "owner-withdraw-other"
  call: "0x22af8321d324d27dfedcf9955f75f99c79e32895"
  fn: "withdraw(address,uint256)()"
  args: ["0x000000000000000000000000000000000000dEaD", 0]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "Ownable: caller is not the owner"
  says: "withdraw from any other account reverts"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
related:
- nativebridge-22af8321-rotate-signer-before-migrating
reviews:
- who: "siriusthemaster:reader-5272, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unLockTokenVL pays on validators' ECDSA signatures (NativeBridge.sol 388, 507); withdraw (883-886) is onlyOwner and sends ETH to any address, and succeeds from owner 0x8d704882 at the block."
  claims: "82554ba209cead7ff5a3c6cb96a1a67acaa13058cddc89008e4dfa274ce379ce"
---

## What happens

This bridge pays out ETH when enough of its validators have each sent their own ECDSA signature of the transfer. A quantum attacker who derives those validators' keys can pay itself what the bridge holds. It holds no ETH at the block.

## Evidence

- [unLockTokenVL](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) requires the caller to be a validator whose ECDSA signature recovers to the caller.
- [addValidator](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) and removeValidator are owner-only.
- [withdraw](https://etherscan.io/address/0x22af8321d324d27dfedcf9955f75f99c79e32895#code) is owner-only and sends the bridge's ETH to any address the owner names.

## Reviewer notes

### Mechanism

withdraw (NativeBridge.sol 883-886) is onlyOwner and sends ETH to any address the owner names; rescueTokenVL (877-881) is onlyOwner and sends ETH to the owner. Neither needs a validator signature. Called from the owner at the block, withdraw succeeds; from another account it reverts "Ownable: caller is not the owner". The owner 0x8d704882 is an account without code. Users themselves have no exit without the validators' signatures. Rated MEDIUM (R1/R2, the owner, 2026-12-25): the code can't be upgraded and the owner can only replace validators with keys of the same kind, but the owner's withdraw is a rescue function of the bridge's own administration that moves the whole pool to a new contract, which R2 counts as a fix. The validators paying out isn't a fix. The lead's note on #5272 reads the card as CRITICAL; that reading leaves out the owner's withdraw.

### Checks

- eth_getCode at block 26,700,000: 20,788 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8d704882266ce6affc5fec94e88eca5fc6442665
- Sourcify and Etherscan (a Similar Match only) for 0x22af8321d324d27dfedcf9955f75f99c79e32895: not verified; Etherscan shows only a Similar Match of 0xf85f01af597cc2a2e5bc565a2b49b1d043f982fd, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed for #5272 by siriusthemaster:reader-5272 (Grok). MEDIUM kept, not CRITICAL as the lead's note on #5272 reads it: the owner moves the bridge's ETH to any address with withdraw (NativeBridge.sol 883-886), a rescue path of the bridge's own administration (R2).
