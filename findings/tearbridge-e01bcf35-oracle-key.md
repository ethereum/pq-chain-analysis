---
id: tearbridge-e01bcf35-oracle-key
format: 2
title: TEARBridge pays out its token on one oracle key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged oracle key pays out the token users locked; no upgrade, so the owner must move funds and redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe01bcf35f80b626a4346b5ce6e1df4f58197b759"
  name: "TEARBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe01bcf35f80b626a4346b5ce6e1df4f58197b759#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Withdraw the token with the owner key and deploy a bridge that checks post-quantum oracle signatures.
evidence_level: source
checks:
- id: recover
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 81
  has: if (ECDSA.recover(message, signature) != oracleAddress) {
  says: the claim signature is recovered with ECDSA and must be the stored oracle
  for:
  - what
  - evidence-1
  - justification
- id: oracle
  call: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  fn: oracleAddress()(address)
  is: '0xCDF528D22c3b120f9df38b42ebdDb89B4F31FE00'
  says: the oracle key at the block
  for:
  - notes
- id: pay
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 86
  has: IERC20(tokenAddress).transfer(recipient, finalAmount);
  says: a signed claim sends the token to the signed recipient, less a fee
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 53
  has: IERC20(tokenAddress).transferFrom(msg.sender, address(this), amount);
  says: users send the token into the bridge to cross out
  for:
  - whose
  - evidence-2
- id: paused
  call: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: setter
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 127
  has: function setOracleAddress(address _oracleAddress) external onlyOwner {
  says: the owner replaces the oracle, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: withdraw
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 153
  has: function withdrawTokens(uint256 amount) external onlyOwner {
  says: the owner can withdraw the token without a signature
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 17
  has: contract TEARBridge is Ownable, Pausable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: tokensymbol
  call: '0x299a1503e88433c0fd1bd68625c25c5a703eb64f'
  fn: symbol()(string)
  is: TEAR
  says: the bridge's token 0x299a1503e88433c0fd1bd68625c25c5a703eb64f is TEAR
  for:
  - what
- id: token
  call: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  fn: tokenAddress()(address)
  is: '0x299a1503e88433c0fd1bd68625c25c5a703eb64f'
  says: the token the bridge pays out is 0x299a1503e88433c0fd1bd68625c25c5a703eb64f
  for:
  - what
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA against stored oracleAddress (TEARBridge.sol:81) then pays the token (86); swap locks users' tokens (53); no upgrade; paused false and oracle set, path live"
  claims: "1cc60ca955550bcc161fe392df1de0e6a7d131729cff0438bf700545306b278b"
related: []
---

## What happens

Users send the TEAR token into this bridge to cross out, and claim pays the token to a recipient when one stored oracle key signs the recipient, amount and block range with ECDSA. A quantum attacker who derives the oracle key can sign claims that pay out all the token it holds.

## Evidence

- [claim](https://etherscan.io/address/0xe01bcf35f80b626a4346b5ce6e1df4f58197b759#code) recovers the signature with ECDSA and reverts unless it is the stored oracle address.
- It then [sends the token](https://etherscan.io/address/0xe01bcf35f80b626a4346b5ce6e1df4f58197b759#code) to the signed recipient, less a fee; users' bridge-outs fill the bridge.
- The [bridge](https://etherscan.io/address/0xe01bcf35f80b626a4346b5ce6e1df4f58197b759#code) has no upgrade; setOracleAddress installs only another ECDSA key.

## Reviewer notes

### Mechanism

claim (TEARBridge.sol 70-90, whenNotPaused, nonce window per recipient) hashes recipient, amount, old and new block, recovers with ECDSA (81) and requires oracleAddress, then transfers the token less a fee to the recipient (86). The bridge-out function takes users' tokens in (53). setOracleAddress (127) and withdrawTokens (153) are onlyOwner; the contract inherits Ownable and Pausable, with no upgrade. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the owner moving the token out and a new bridge.

### Checks

- eth_getCode at block 26,600,000: 3,294 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b
- Sourcify/Blockscout for 0xe01bcf35f80b626a4346b5ce6e1df4f58197b759: verified, name TEARBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): token named from the chain; MEDIUM kept, confirmed.
