---
id: mintybridge-a4cd3fad-signer-key
format: 2
title: MINTYBRIDGE pays out its USDC on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key pays out the bridge's USDC; the owner can withdraw it, and only a new contract fixes it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xa4cd3fad3972c1871c3a0c3261164dda77186979"
  name: "MINTYBRIDGE"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa4cd3fad3972c1871c3a0c3261164dda77186979#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x40fc5ca16ef50951149a5eeeee08ba372b8142cd"
value:
  usd: 566
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Withdraw the bridge's tokens with the owner key and move to a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  line: 466
  has: require(isSigner(ecrecover(toEthSignedMessageHash(hash), sig.v, sig.r, sig.s)), "Incorrect Signer");
  says: a payout needs an ECDSA signature recovering to a stored signer
  for:
  - what
  - evidence-1
  - justification
- id: addsigner
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  lines:
  - 283
  - 285
  has: function addSigner(address account) public onlySigner {
  says: a current signer can add another signer
  for:
  - evidence-3
  - notes
- id: signer
  call: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  fn: isSigner(address)(bool)
  args:
  - '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: 'true'
  says: 0x40fc...42cd holds the signer role at the block
  for:
  - what
  - evidence-1
- id: owner
  call: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  fn: owner()(address)
  is: '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  says: the signer is also the owner
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  is: '0'
  says: the bridge holds no USDC to pay out
  for:
  - what
  - notes
- id: stable
  storage: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  slot: '0x2'
  is: '0x000000000000000000000006a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the stable token is USDC (stableTokenAddress, packed with decimals 6)
  for:
  - what
  - evidence-2
  - notes
- id: stablepair
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  line: 462
  has: require(pairs[0] == stableTokenAddress, "unsupported pair");
  says: every signed payout starts from the stable token, so it pays out only the contract's USDC
  for:
  - what
  - evidence-2
  - justification
- id: pay
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  line: 443
  has: if (IERC20(pairs[last]).transfer(_user, amount)) {
  says: a signed payout sends the contract's tokens to the user named in the signed message
  for:
  - what
  - evidence-2
  - justification
- id: swapin
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  line: 394
  has: if (sourceToken.transferFrom(msg.sender, address(this), value)) {
  says: users' tokens enter the contract when they bridge out
  for:
  - whose
  - evidence-2
- id: ownerwd
  source: '0xa4cd3fad3972c1871c3a0c3261164dda77186979'
  file: MINTYBRIDGE.sol
  line: 418
  has: function sendToken(IERC20 token, address to, uint256 amount) external onlyOwner {
  says: the owner can send any token the contract holds
  for:
  - evidence-3
  - justification
  - action
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: payWithPermit line 466 ecrecover-isSigner gates USDC payouts, slot 2 is USDC, balance 0 stated, no upgrade; PQ-17 card here is a different issue"
  claims: "875df0ea6a08952e35123a6a9a8c4cd54b2ca70017e3318fa8ed55c57b8f563a"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payWithPermit (MINTYBRIDGE.sol 449-479) pays USDC (462) on an ecrecover'd isSigner signature (466); no pause, owner sendToken (418) only; checks pass, PQ-17 card is a different issue."
  claims: "beabdf87cf440447bd09470d045a902fbd67096ef2705ff9c90a5ab1fe0ef4c2"
related: []
---

## What happens

This bridge pays bridged transfers out of its USDC when a holder of its signer role signs the payout, naming user and amount, with ECDSA. A quantum attacker who derives a signer key can sign payouts of its USDC to itself. It holds no USDC today, so a forged payout takes nothing until USDC arrives.

## Evidence

- [payWithPermit](https://etherscan.io/address/0xa4cd3fad3972c1871c3a0c3261164dda77186979#code) recovers the payout signature with ecrecover and requires a holder of the signer role.
- It then [pays the user named in the message](https://etherscan.io/address/0xa4cd3fad3972c1871c3a0c3261164dda77186979#code) from the contract's USDC, which users' bridge-outs fill.
- Signers add signers, and the [contract](https://etherscan.io/address/0xa4cd3fad3972c1871c3a0c3261164dda77186979#code) has no upgrade; the owner can withdraw any token.

## Reviewer notes

### Mechanism

payWithPermit (MINTYBRIDGE.sol 449-479) hashes the payout, refuses a hash used before, recovers the signature with ecrecover (466) and requires isSigner; a relayer other than the user must also be a signer. Every payout path starts at the stable token (462), USDC in slot 2, and _payToAddress (433-447) sends it to the user or swaps it through the router. swap takes users' tokens in (394). The signer, 0x40fc...42cd, is also the owner; addSigner is onlySigner. It holds no USDC at the block, so a forged payout of the stable token fails until USDC arrives; the owner's sendToken (418) moves anything without a signature, and there is no upgrade. Rated MEDIUM (exposure rubric, step 3): the fix is the owner moving funds out and a new contract.

### Checks

- eth_getCode at block 26,600,000: 8,172 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x40fc5ca16ef50951149a5eeeee08ba372b8142cd
- Sourcify/Blockscout for 0xa4cd3fad3972c1871c3a0c3261164dda77186979: verified, name MINTYBRIDGE
- value at block 26,600,000: 0.38 ETH + 0 priced tokens = $566
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings; narrowed the payout to its USDC, the only token a signed payout sends, with the stable-token slot read.
