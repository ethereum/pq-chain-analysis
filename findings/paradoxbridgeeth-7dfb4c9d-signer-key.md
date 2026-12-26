---
id: paradoxbridgeeth-7dfb4c9d-signer-key
format: 2
title: Paradox bridge releases locked PRDX on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged key takes the 524,870 PRDX held; an owner contract with a post-quantum check can prevent it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667"
  name: "ParadoxBridgeETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Hand ownership to a contract that checks a post-quantum signature and approves a one-time signer for each payout.
evidence_level: source
checks:
- id: recover
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 206
  has: messageHash.toEthSignedMessageHash().recover(signature) ==
  says: the claim signature is recovered with ECDSA and compared with the stored signer
  for:
  - what
  - evidence-1
  - justification
- id: verifyuse
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 130
  has: verify(
  says: claim requires that signature check
  for:
  - what
  - evidence-1
- id: release
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 143
  has: require(paradox.transfer(_sender, _amount));
  says: a claim the signer signed pays out the locked token; nothing else pays out what is held
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 74
  has: require(paradox.transferFrom(msg.sender, address(this), _amount));
  says: users lock their tokens to bridge them
  for:
  - whose
  - evidence-2
- id: setter
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 148
  has: function updateBridgeSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: noupgrade
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 8
  has: contract ParadoxBridgeETH is Ownable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: balance
  call: '0xa4bf9cee4ca4a870b922da7c76848c3eb222d942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  is: '524870881297214651000000'
  says: the bridge holds 524,870.88 PRDX (18 decimals)
  for:
  - what
  - justification
  - evidence-2
- id: decimals
  call: '0xa4bf9cee4ca4a870b922da7c76848c3eb222d942'
  fn: decimals()(uint8)
  is: '18'
  says: PRDX has 18 decimals
  for:
  - justification
  - evidence-2
- id: token
  call: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  fn: paradox()(address)
  is: '0xa4bf9cee4ca4a870b922da7c76848c3eb222d942'
  says: the bridge releases the PRDX token
  for:
  - what
  - evidence-2
- id: symbol
  call: '0xa4bf9cee4ca4a870b922da7c76848c3eb222d942'
  fn: symbol()(string)
  is: PRDX
  says: the token's symbol is PRDX
  for:
  - what
- id: open
  call: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  fn: bridgeOpen()(bool)
  is: true
  says: the bridge is open, so claim can run
  for:
  - what
  - notes
- id: signer
  call: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  fn: bridgeSigner()(address)
  is: '0xcff393258a4838d87f98b0c14da064dc86402e71'
  says: the stored signer is 0xcff39325
  for:
  - what
  - notes
- id: signer-then
  call: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  fn: bridgeSigner()(address)
  at: 19117251
  is: '0xcff393258a4838d87f98b0c14da064dc86402e71'
  says: the same key was the signer when the last claim ran
  for:
  - notes
- id: signer-eoa
  code: '0xcff393258a4838d87f98b0c14da064dc86402e71'
  is: empty
  says: the signer is a plain key with no code
  for:
  - notes
- id: signer-nonce
  nonce: '0xcff393258a4838d87f98b0c14da064dc86402e71'
  is: 0
  says: the signer key has never sent a transaction; it only signs claims
  for:
  - notes
- id: claimtx
  tx: '0xa2705599ec21f87786db57079d86148b9ece95c60f7430acd23eb81376e8a7a1'
  to: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  ok: true
  says: a claim carrying the signer's signature succeeded, so its public key is on chain
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc'
  min: 1
  says: the owner, who can replace the signer, is a live key (52 transactions at the block)
  for:
  - notes
  - action
- id: toggle
  source: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  file: contracts/Bridge/ParadoxBridgeETH.sol
  line: 157
  has: function manageBridge() external onlyOwner {
  says: the owner opens and closes the bridge
  for:
  - action
  - notes
- id: liquidity
  logs: '0xa4bf9cee4ca4a870b922da7c76848c3eb222d942'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000003db7c6aa9e0bdbfb85355097369c8fe2c8810dc'
  - '0x0000000000000000000000007dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  from: 18632366
  to: 18632366
  count: 1
  says: the owner sent 400,000 PRDX to the bridge by a plain transfer, beside users' deposits
  for:
  - whose
- id: handover
  call: '0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667'
  fn: transferOwnership(address)()
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  from: '0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc'
  is: ''
  says: the owner can hand its role to a contract
  for:
  - justification
  - action
  - notes
- id: owner-key
  nonce: '0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc'
  min: 1
  says: the owner has sent transactions, so its public key is known
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2645f-38a7-776c-81bc-869cc4cded5d, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ECDSA against bridgeSigner (206), claim pays the signed PRDX (143), the bridge is open and holds 524,870.88 PRDX; no upgrade, only onlyOwner settings (148-168)."
  claims: "b449fb99b09e878f8c5613208c91f0d72492ec31e464638e9feee3dd4949f869"
- who: "skylenet:T-01a2645f-38a7-776c-81bc-869cc4cded5d, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ECDSA against bridgeSigner (206), claim pays out PRDX (143), the bridge is open and holds 524,870.88 PRDX; no upgrade, only onlyOwner settings (148-168)."
  claims: "d7b9acb11b1eeb3727a0470b9abe64e8a58e32cd7fd3ea3a0160572603dae894"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (143) pays on one stored ECDSA signer (206) with no other payout; 524,870 PRDX matches balance check; no upgrade; owner route is the one-time signer fix"
  claims: "cca34a587beb708b5463cd1ff99fc90ec49d8e7b870f62f7af1e35be3fbc7f33"
related: []
---

## What happens

Users lock the Paradox token (PRDX) here to bridge it, and the open bridge releases it to the sender named in a claim one stored signer signs with ECDSA. That signer's signatures are on chain, so a quantum attacker who derives its key can release all 524,870 PRDX it holds.

## Evidence

- [verify](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) recovers the claim signature with ECDSA and compares it with the stored bridge signer.
- [claim](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) then pays out the signed amount of the 524,870.88 PRDX the bridge holds.
- The [bridge](https://etherscan.io/address/0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667#code) has no upgrade; updateBridgeSigner installs only another ECDSA key.

## Reviewer notes

### Mechanism

claim (ParadoxBridgeETH.sol 113-146, when the bridge is open) checks the signature with verify (189-208): the message hash of sender, chains, amount and nonce, recovered with ECDSA, must equal bridgeSigner (206), and then pays out the token (143). deposit (63-80) locks users' tokens. updateBridgeSigner (148) is onlyOwner; the contract inherits only Ownable. At the block it holds 524,870.88 PRDX (balanceOf on paradox(), 18 decimals) and no ETH; PRDX is not priced, so value.usd is 0. The PRDX came from users' deposits and a 400,000 PRDX plain transfer from the owner (whose: mixed). The bridge is open, so claim can run. The signer 0xcff39325 is a codeless key set in the constructor (57), still the signer at the last claim (block 19,117,251); its claim signatures in calldata reveal its public key. The owner 0x03db7c6a, a live EOA, can replace it (148) and close the bridge (157); the other owner functions set the fee, fee wallet and chains (153-168). Rated MEDIUM (exposure rubric, step 3; the owner, 2026-12-26, #5330): no upgrade, but the owner can make the check unforgeable with a new contract.

The fix: the owner hands its role to a contract that first checks a post-quantum signature, then approves a made-up ECDSA signer for one payout and removes it. Nobody holds that signer's key. Run on a fork at block 26,700,000: behind a hash-based one-time signature, it set a made-up signer, paid out all the PRDX and cleared the signer, in one transaction. It helps only while the owner still controls its key: 0x03db7c6a is a key-held account with 52 transactions, so its public key is known, and a forger who recovers it first takes the role.

### Checks

- eth_getCode at block 26,600,000: 5,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x03db7c6aa9e0bdbfb85355097369c8fe2c8810dc
- Sourcify/Blockscout for 0x7dfb4c9d74c1f95d6270aecb3f8e114c75e4a667: verified, name ParadoxBridgeETH
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.
- Explorer token list (Blockscout) and token transfers: PRDX is the only token the bridge received; balances read with call checks.
- Run on a fork at block 26,700,000: the owner's and a stranger's calls moved nothing. With a test key as signer, one signature took all 524,870.88 PRDX; the same signature was refused before that key was the signer.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: second reading (#1836) holdings, signer and owner read; whose corrected to mixed; confirmed.
- 2026-12-26: read again for R1; MEDIUM kept by the owner's answer (#5330): the one-time-signer route is a fix. Exits, a signed payout and the route run on a fork.
