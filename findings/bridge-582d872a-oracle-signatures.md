---
id: bridge-582d872a-oracle-signatures
format: 2
title: Wrapped TON Coin mints on six of nine oracles' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forged oracle keys mint unbacked wrapped TON; the fix is a new token that holders reach by burning back to TON.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x582d872a1b094fc48f5de31d3b73f2d9be47def1"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x582d872a1b094fc48f5de31d3b73f2d9be47def1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 398
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a token that checks post-quantum oracle signatures and move holders to it through the TON side.
evidence_level: source
checks:
- id: name
  call: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  fn: name()(string)
  is: Wrapped TON Coin
  says: the token's name is Wrapped TON Coin
  for:
  - what
- id: quorum
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/Bridge.sol
  line: 19
  has: require(signatures.length >= 2 * oraclesSet.length / 3, "Not enough signatures");
  says: a vote needs 6 of the 9 oracles
  for:
  - what
  - evidence-1
- id: loop
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/Bridge.sol
  lines:
  - 23
  - 29
  has: checkSignature(digest, signatures[i]);
  says: every signature in the vote is checked, so each one costs a recovery
  for:
  - what
  - evidence-1
- id: mint-vote
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/Bridge.sol
  lines:
  - 34
  - 38
  has: generalVote(_id, signatures);
  says: a mint runs only after the oracle vote
  for:
  - what
  - evidence-2
  - justification
- id: recover-line
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/SignatureChecker.sol
  line: 41
  has: require(ecrecover(prefixedHash, v, r, s) == sig.signer, "Wrong signature");
  says: each signature is recovered with the plain ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: burn
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: /root/TONBridge/contracts/WrappedTON.sol
  lines:
  - 21
  - 23
  has: _burn(msg.sender, amount);
  says: a holder burns wrapped TON to receive TON on the TON side
  for:
  - justification
- id: allow-burn
  call: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  fn: allowBurn()(bool)
  is: true
  says: burning is enabled at the block
  for:
  - action
  - justification
- id: rotate
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: /root/TONBridge/contracts/Bridge.sol
  line: 43
  has: generalVote(_id, signatures);
  says: voteForNewOracleSet replaces the oracles on the same vote
  for:
  - evidence-3
- id: mint
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: /root/TONBridge/contracts/WrappedTON.sol
  line: 12
  has: _mint(sd.receiver, sd.amount);
  says: a mint creates the voted amount for the voted receiver, with no cap
  for:
  - what
  - evidence-2
  - justification
- id: supply
  call: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  fn: totalSupply()(uint256)
  is: 9261125498483562
  says: about 9.26 million wrapped TON exist at the block
  for:
  - whose
  - notes
- id: no-proxy
  storage: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-3
  - justification
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: generalVote needs two thirds of nine oracles' ecrecover signatures before minting any amount; no owner or upgrade"
  claims: "bd3f47599bc3adcc5fbfa584e428780953ab9b52bf6790a401fcb022c09af5b1"
related: []
---

## What happens

Wrapped TON Coin is the ERC-20 that stands for TON moved to Ethereum. It mints any amount to any address once six of its nine oracles sign, each signature checked with ecrecover. A quantum attacker who derives six oracle keys can mint unbacked tokens and sell them to those who trade wrapped TON.

## Evidence

- [voteForMinting](https://etherscan.io/address/0x582d872a1b094fc48f5de31d3b73f2d9be47def1#code) needs signatures of two thirds of the oracles, each recovered with ecrecover.
- The vote then [mints](https://etherscan.io/address/0x582d872a1b094fc48f5de31d3b73f2d9be47def1#code) the signed amount to the signed receiver, with no cap.
- The [token](https://etherscan.io/address/0x582d872a1b094fc48f5de31d3b73f2d9be47def1) has no owner and no upgrade; oracles change only by the same signed vote.

## Reviewer notes

### Mechanism

voteForMinting (Bridge.sol 34-38) is open to anyone. generalVote (18-32) needs 2n/3 signatures, six of nine, sorted, each from a stored oracle, each through checkSignature (SignatureChecker.sol 41), a plain ecrecover; it then marks the digest finished and mint (WrappedTON.sol 11-14) calls _mint for the voted receiver and amount. voteForNewOracleSet and voteForSwitchBurn take the same vote, so oracles can replace one another and switch burning on or off, but not change the scheme. Rated MEDIUM (exposure rubric, step 3): no upgrade, and a new oracle set is again ECDSA; the fix is a new token that holders move to by burning to TON (burn is enabled at the block). The token holds no pooled funds.

### Checks

- eth_getCode at block 26,600,000: 7,828 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x582d872a1b094fc48f5de31d3b73f2d9be47def1: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 3 priced tokens = $398
- The value field counts only what the token contract holds; what is exposed is the value of the 9.26 million wrapped TON in circulation, which was not priced.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1543 against verified source; tied the action to its checks.
