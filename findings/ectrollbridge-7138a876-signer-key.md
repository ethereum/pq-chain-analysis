---
id: ectrollbridge-7138a876-signer-key
format: 2
title: ECTrollBridge pays deposits on its signer key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the signer key drains the pooled deposits once withdraw is on; the fix is a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x7138a87697d75e7014bcf9b6985f2ca053afeab4"
  name: "ECTrollBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7138a87697d75e7014bcf9b6985f2ca053afeab4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the pool and users to a new bridge that checks post-quantum signatures; the owner can move the tokens out.
evidence_level: source
checks:
- id: recover
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  line: 179
  has: digest.recover(param.sign) == signer,
  says: withdraw recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  line: 197
  has: function setSigner
  says: setSigner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  fn: signer()(address)
  is: '0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f'
  says: The signer it keeps in storage is 0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: shut-condition
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  lines:
  - 160
  - 163
  has: 'require( status, "Error: status is not available" );'
  says: withdraw reverts unless this condition holds
  for:
  - what
  - notes
- id: shut-flag
  call: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  fn: status()(bool)
  is: false
  says: 'status at the block: withdraw is shut'
  for:
  - what
  - notes
- id: shut-setter
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  lines:
  - 201
  - 202
  has: function setStatus(bool status_) public onlyOwner { status = status_;
  says: the owner can turn it on with setStatus
  for:
  - what
  - notes
- id: shut-owner
  call: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  fn: owner()(address)
  is: '0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f'
  says: the owner is an account without code
  for:
  - notes
- id: token
  call: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  fn: trollToken()(address)
  is: '0xf8ebf4849f1fa4faf0dff2106a173d3a6cb2eb3a'
  says: The one token it pays is 0xf8ebf4849f1fa4faf0dff2106a173d3a6cb2eb3a at the block
  for:
  - what
- id: dep
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  line: 154
  has: trollToken.transferFrom(msg.sender, address(this), amount);
  says: deposit pulls the user's own tokens into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: pay
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  line: 193
  has: trollToken.transfer(param.account, param.amount);
  says: a signed withdrawal pays the named account from the pool
  for:
  - what
  - evidence-2
- id: pool
  call: '0xf8ebf4849f1fa4faf0dff2106a173d3a6cb2eb3a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  is: 110000001039340107747619603
  says: The pool holds about 110,000,001 of the token at the block
  for:
  - what
  - notes
- id: pool-guard
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  line: 185
  has: param.amount <= balance,
  says: a withdrawal is capped by the token pool
  for:
  - what
- id: rescue
  source: '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  file: ECTrollBridge.sol
  lines:
  - 213
  - 222
  has: trollToken.transfer(msg.sender, amount);
  says: claimFee lets the owner move the pool's tokens, or the bridge's ETH, out
  for:
  - action
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7138a87697d75e7014bcf9b6985f2ca053afeab4'
  is: 0
  says: The bridge holds 0 ETH at the block
  for:
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "635ebc54b7f527350890dd96a6636b1aef9c32ccfb6e79a675d94f42b372960e"
related: []
---

## What happens

The bridge holds about 110,000,001 of its one token, pulled in by deposits. Withdraw is shut at the block; once the owner turns it on, it pays the token to the account a stored-signer signature names. Forging the signer key drains the pool.

## Evidence

- [withdraw](https://etherscan.io/address/0x7138a87697d75e7014bcf9b6985f2ca053afeab4#code) recovers the signature with ECDSA and requires the stored signer; it is shut while status is false.
- A signed withdrawal [transfers](https://etherscan.io/address/0x7138a87697d75e7014bcf9b6985f2ca053afeab4#code) the pool's tokens to the account the request names.
- [deposit](https://etherscan.io/address/0x7138a87697d75e7014bcf9b6985f2ca053afeab4#code) pulls the user's own tokens in.

## Reviewer notes

### Mechanism

deposit (ECTrollBridge.sol 149-157) pulls the token the constructor sets (116, 0xf8ebf484 at the block) from the user (154) and records the deposit. withdraw (159-195) requires the owner-set status flag true (161; false at the block), the caller to be the named account (170), a fresh txHash (165), the signature over (account, amount, txHash) recovered with ECDSA (179) to equal the stored signer (0xd4afb7e4, a plain account), and the pool to cover the amount (185), then pays (193). setSigner (197) and setStatus (201) are onlyOwner. claimFee (213-222) lets the owner move the pool's tokens, or the bridge's ETH, out — the way to fund a new deployment. At block 26,600,000 the pool holds about 110,000,001 of the token and no ETH. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): a new deployment, the owner moving the pool and the users.

### Checks

- eth_getCode at block 26,600,000: 5,221 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xd4afb7e4b3fc6c47077cf3f10aa502a58ded667f
- Sourcify/Blockscout for 0x7138a87697d75e7014bcf9b6985f2ca053afeab4: verified, name ECTrollBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The pool holds about 110,000,001 of its token at block 26,600,000; the token is unpriced, so value.usd stays 0. XATU transfer logs show no other token sent to it.
- setSigner installs another ECDSA key; it does not end the exposure. setStatus only opens or shuts withdraw.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; holdings and the owner's claimFee exit re-checked, correct as filed.
