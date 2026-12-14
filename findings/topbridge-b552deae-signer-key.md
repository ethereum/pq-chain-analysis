---
id: topbridge-b552deae-signer-key
format: 2
title: TopBridge pays out the tokens it holds on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key pays out the bridge's tokens; the owner can withdraw them, and only a new contract fixes it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xb552deaeb776bf76c9e94c87bf2759cd90468ce7"
  name: "TopBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb552deaeb776bf76c9e94c87bf2759cd90468ce7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5e73a506f4c5f00845513ce9b84c3f4ed8209159"
value:
  usd: 101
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
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  line: 237
  has: require(isSigner(ecrecover(toEthSignedMessageHash(hash), sig.v, sig.r, sig.s)), "Incorrect Signer");
  says: the payout signature is recovered with ecrecover and must come from a signer
  for:
  - what
  - evidence-1
  - justification
- id: add
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  lines:
  - 62
  - 64
  has: function addSigner(address account) public onlySigner {
  says: any signer can add a signer by a direct call
  for:
  - evidence-3
  - notes
- id: signer
  call: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  fn: isSigner(address)(bool)
  args:
  - '0x40fc5ca16ef50951149a5eeeee08ba372b8142cd'
  is: 'true'
  says: the address recovered in the known payout holds the signer role at the block
  for:
  - what
  - evidence-1
- id: paytx
  tx: '0x7a3c656e2386b5c75843e5964d97012537e77a948c669490ce62a548d02f2529'
  to: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  ok: true
  says: a payout ran through this contract
  for:
  - notes
- id: pay
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  line: 214
  has: if (IERC20(pairs[last]).transfer(_user, amount)) {
  says: a signed payout sends the contract's tokens to the user named in the signed message
  for:
  - what
  - evidence-2
  - justification
- id: swapin
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  line: 165
  has: if (sourceToken.transferFrom(msg.sender, address(this), value)) {
  says: users' tokens enter the contract when they bridge out
  for:
  - whose
  - evidence-2
- id: ownerwd
  source: '0xb552deaeb776bf76c9e94c87bf2759cd90468ce7'
  file: contracts/topbridge.sol
  line: 189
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
  note: "tools/verify_card.py, another model, from --prepare: Settled by the checks: line 237 ecrecover against isSigner, line 214 pays the named user from held tokens, isSigner true at the block, owner sendToken at 189."
  claims: "1603b3b2de591bed263f8bab573750c9313f0e65299046c848cc0046f9527eda"
related: []
---

## What happens

This bridge pays bridged transfers out of the tokens it holds when a holder of its signer role signs the payout with ECDSA; the signed message names the user and amount. A quantum attacker who derives a signer key can sign payouts of everything it holds to itself.

## Evidence

- [payWithPermit](https://etherscan.io/address/0xb552deaeb776bf76c9e94c87bf2759cd90468ce7#code) recovers the payout signature with ecrecover and requires a holder of the signer role.
- It then [pays the user named in the message](https://etherscan.io/address/0xb552deaeb776bf76c9e94c87bf2759cd90468ce7#code) from the contract's tokens, which users' bridge-outs fill.
- Signers add signers, and the [contract](https://etherscan.io/address/0xb552deaeb776bf76c9e94c87bf2759cd90468ce7#code) has no upgrade; the owner can withdraw any token.

## Reviewer notes

### Mechanism

payWithPermit (topbridge.sol 220-250) hashes contract, user, tokens, amount, chains and source tx, refuses a hash used before, recovers the signature with ecrecover (237) and requires isSigner; a relayer other than the user must also be a signer. _payToAddress (204-218) sends the stable token to the user or swaps it through the router. swap (152-176) takes users' tokens in. The signer role is a set: addSigner is onlySigner (62), so a forged signer can also add itself. The owner can withdraw and sendToken (185-191) without a signature; there is no upgrade. Rated MEDIUM (exposure rubric, step 3): the fix is the owner moving the funds out and a new contract.

### Checks

- eth_getCode at block 26,600,000: 8,009 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x5e73a506f4c5f00845513ce9b84c3f4ed8209159
- Sourcify/Blockscout for 0xb552deaeb776bf76c9e94c87bf2759cd90468ce7: verified, name TopBridge
- value at block 26,600,000: 0.00 ETH + 1 priced token = $101
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings.
