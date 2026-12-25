---
id: dogecoin-42069313-signer-key
format: 2
title: "DOGE token mints unlimited coins on one forgeable minter signature"
status: confirmed
severity: MEDIUM
justification: "One forged minter key mints coins without limit; the owner can remove minters but not change the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4206931337dc273a630d328da6441786bfad668f"
  name: "Dogecoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x35ae5a983217f52652d038611c28ea7303fc8143"
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a token whose mints need a post-quantum signature and move holders to it."
evidence_level: source
checks:
- id: "rec"
  source: "0x4206931337dc273a630d328da6441786bfad668f"
  file: "Dogecoin.sol"
  line: 27
  has: "address signer = ecrecover(hash, _v, _r, _s);"
  says: "joinParty recovers the signer of the instruction with ecrecover"
  for: [what, evidence-1, justification, action]
- id: "minter"
  source: "0x4206931337dc273a630d328da6441786bfad668f"
  file: "Dogecoin.sol"
  line: 28
  has: "require(minters[signer], \"Not signed by a minter\");"
  says: "the recovered address must be a stored minter"
  for: [what, evidence-1]
- id: "mint"
  source: "0x4206931337dc273a630d328da6441786bfad668f"
  file: "Dogecoin.sol"
  line: 30
  has: "mintCore(_to, _amount);"
  says: "a valid instruction mints tokens to the recipient it names"
  for: [what, evidence-1, justification]
- id: "multi"
  source: "0x4206931337dc273a630d328da6441786bfad668f"
  file: "Dogecoin.sol"
  line: 49
  has: "if (!minters[signer]) { continue; }"
  says: "multiJoinParty skips instructions not signed by a minter"
  for: [notes]
- id: "setminter"
  source: "0x4206931337dc273a630d328da6441786bfad668f"
  file: "Dogecoin.sol"
  lines: [17, 21]
  has: "function setMinter(address _minter, bool _canMint) public ownerOnly()"
  says: "the owner sets or clears any minter"
  for: [evidence-3, justification]
- id: "owneronly"
  source: "0x4206931337dc273a630d328da6441786bfad668f"
  file: "SafelyOwned.sol"
  line: 16
  has: "require (msg.sender == owner, \"Owner only\");"
  says: "ownerOnly compares the caller with the stored owner, with no signature"
  for: [evidence-3]
- id: "owner"
  call: "0x4206931337dc273a630d328da6441786bfad668f"
  fn: "owner()(address)"
  is: "0x35ae5a983217f52652d038611c28ea7303fc8143"
  says: "the owner that can call setMinter"
  for: [evidence-3]
- id: "minter-now"
  call: "0x4206931337dc273a630d328da6441786bfad668f"
  fn: "minters(address)(bool)"
  args: ["0x420693133795e8a8022691a047585afbeff4127d"]
  is: "true"
  says: "the address recovered in recent mints is a minter"
  for: [what]
- id: "recent"
  tx: "0x6a46b3c17a4b0e41b0bb1a83126622a85b5233cbcbe3a4d6c49fa6c832a60d40"
  to: "0x4206931337dc273a630d328da6441786bfad668f"
  ok: true
  says: "a signed joinParty succeeded in block 26,688,187"
  for: [evidence-2]
- id: "remove-minter"
  call: "0x4206931337dc273a630d328da6441786bfad668f"
  data: "0xcf456ae7000000000000000000000000420693133795e8a8022691a047585afbeff4127d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x35ae5a983217f52652d038611c28ea7303fc8143"
  is: "0x"
  says: "the owner can remove a minter"
  for: [evidence-3, justification]
- id: "remove-minter-other"
  call: "0x4206931337dc273a630d328da6441786bfad668f"
  data: "0xcf456ae7000000000000000000000000420693133795e8a8022691a047585afbeff4127d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-3, justification]
- id: "signed-mint"
  call: "0x4206931337dc273a630d328da6441786bfad668f"
  data: "0xa1f6b2a7000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000d3c21bcecceda1000000000000000000000000000000000000000000000000000000000000003b9ac9ff000000000000000000000000000000000000000000000000000000000000001b5480d8a5d740ada8bf7198b116f57e56369b43f16992927a652df0ce73b849a36b444f1d7e7befb4317c589599987552cc2f215da9a2b38455d307e5c83760bd"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0x4206931337dc273a630d328da6441786bfad668f": {"stateDiff": {"0x8be6c0d3191d3e5d6e872fa4c2e2f07832fce3224ea5850aa3008e218d91e298": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "joinParty minting 1e24 base units (1e16 DOGE) to 0x...beef, signed by a test key set as minter, passes when another account sends it"
  for: [what, evidence-1, justification]
- id: "signed-mint-refused"
  call: "0x4206931337dc273a630d328da6441786bfad668f"
  data: "0xa1f6b2a7000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000d3c21bcecceda1000000000000000000000000000000000000000000000000000000000000003b9ac9ff000000000000000000000000000000000000000000000000000000000000001b5480d8a5d740ada8bf7198b116f57e56369b43f16992927a652df0ce73b849a36b444f1d7e7befb4317c589599987552cc2f215da9a2b38455d307e5c83760bd"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Not signed by a minter"
  says: "the same instruction is refused while the test key is not a minter"
  for: [what, evidence-1]
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4206931337dc273a630d328da6441786bfad668f"]
  is: 26250797
  says: "the token contract holds 26.250797 USDT"
  for: [whose, notes]
- id: "usdt-in"
  tx: "0xa392e87ac4b1053958d76c1273a30462a4a5f707d6e039683cd7c444fc19dff1"
  to: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  ok: true
  says: "the first USDT reached the token contract in this plain USDT transfer from another account, in block 22,033,717"
  for: [whose, notes]
- id: "recover-tokens"
  source: "0x4206931337dc273a630d328da6441786bfad668f"
  file: "SafelyOwned.sol"
  line: 33
  has: "function recoverTokens(IERC20 _token) public override ownerOnly()"
  says: "the owner can recover tokens sent to the contract"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-mint passes a 1e16 DOGE joinParty signed by a test key set as minter, signed-mint-refused refuses it otherwise; setminter and owneronly show the owner sets minters"
  claims: "266ce71c59c37a8401222ab7a46b36f340c9d3bf3e6f6acb7b863bea02b34939"
related:
- dogecoin-42069313-rotate-signer-before-migrating
---

## What happens

This token stands for bridged DOGE. It mints when one of its minter keys signs the instruction with ECDSA, and whoever holds a signed instruction can submit it. A quantum attacker who derives that key can mint any amount to itself and dilute every holder.

## Evidence

- [joinParty](https://etherscan.io/address/0x4206931337dc273a630d328da6441786bfad668f#code) recovers the instruction's signer with ecrecover, requires a stored minter and mints.
- [A signed mint](https://etherscan.io/tx/0x6a46b3c17a4b0e41b0bb1a83126622a85b5233cbcbe3a4d6c49fa6c832a60d40) went through in December 2026.
- The [owner](https://etherscan.io/address/0x35ae5a983217f52652d038611c28ea7303fc8143) adds and removes minters, who still sign with ECDSA.

## Reviewer notes

### Mechanism

joinParty (Dogecoin.sol 23-34) and multiJoinParty (36-58) hash the instruction (to, amount, instructionId) with EIP-712, recover the signer with ecrecover and mint when minters[signer] is set. Nothing caps the amount: an instruction for 1e16 DOGE signed by a test key set as minter passes. The 26.25 USDT it holds is not from a mint: the first of it came by a plain transfer from another account; only the owner's recoverTokens moves it, and the signed mint does not touch it. setMinter (17-21) is the owner's. The contract is not a proxy. Rated MEDIUM (exposure rubric, step 3): the owner can stop the signed mints by removing the minters, and a scheme that lasts needs a new token.

### Checks

- eth_getCode at block 26,700,000: 7,351 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x35ae5a983217f52652d038611c28ea7303fc8143
- Sourcify for 0x4206931337dc273a630d328da6441786bfad668f: verified, name Dogecoin
- value at block 26,700,000: 0.00 ETH + 1 priced token = $26
- Ruled out: a cap on a signed amount: mintCore has none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a mint signed by a test key; MEDIUM kept.
