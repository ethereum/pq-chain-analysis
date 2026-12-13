---
id: ethbridge-3ac315c8-signer-key
format: 2
title: ETHBridge mints bridged tokens on its signer key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the signer key mints unbacked bridged tokens that dilute holders; the fix is a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x3ac315c8b725a15af035141b9aaf383518c684ab"
  name: "ETHBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ac315c8b725a15af035141b9aaf383518c684ab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8e7855258e37914f661ad8f83bee0e10f8eb6f99"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new bridge that checks post-quantum signatures and move users to it.
evidence_level: source
checks:
- id: recover
  source: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  file: contracts/ETHBridge.sol
  line: 75
  has: require(ECDSA.recover(signature, _signature) == signer, "invalid signature");
  says: portBack recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  file: contracts/ETHBridge.sol
  line: 86
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  fn: signer()(address)
  is: '0x22736b736f206723f98963b6275fbb1b9f8043b4'
  says: The signer it keeps in storage is 0x22736b736f206723f98963b6275fbb1b9f8043b4 at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0x22736b736f206723f98963b6275fbb1b9f8043b4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: burn
  source: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  file: contracts/ETHBridge.sol
  line: 46
  has: Token(_ercToken).burnFrom(msg.sender, _amount);
  says: port-out burns the user's tokens rather than holding them
  for:
  - what
  - evidence-3
- id: mint
  source: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  file: contracts/ETHBridge.sol
  line: 78
  has: Token(ercToken).mint(msg.sender, _amount);
  says: a signed port-back mints the registered token to the caller
  for:
  - what
  - evidence-2
- id: rescue
  source: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  file: contracts/ETHBridge.sol
  lines:
  - 32
  - 38
  has: TransferHelper.safeTransfer(_token, _to, _amount);
  says: withdrawFee lets the owner move the bridge's ETH and token balances out
  for:
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  is: 0
  says: The bridge holds 0 ETH at the block
  for:
  - notes
- id: no-proxy
  storage: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'The EIP-1967 implementation slot is empty, so the address is not a proxy'
  for:
  - action
- id: no-upgrade
  selector: '0x3ac315c8b725a15af035141b9aaf383518c684ab'
  fn: upgradeTo(address)
  absent: true
  says: 'The code has no upgrade function, so a fix is a new deployment'
  for:
  - action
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
  claims: "0b5602a55a54758287d7df90da62416f8c72c14f132d6563b2a6ee53ef0d3218"
related: []
---

## What happens

The bridge burns a user's tokens on port-out and mints the registered token to a caller on its signer key's ECDSA signature. Forging the signer key mints unbacked tokens that dilute holders.

## Evidence

- [portBack](https://etherscan.io/address/0x3ac315c8b725a15af035141b9aaf383518c684ab#code) recovers the signature with ECDSA and requires the stored signer.
- A signed port-back then [mints](https://etherscan.io/address/0x3ac315c8b725a15af035141b9aaf383518c684ab#code) the registered token to the caller.
- [portTo](https://etherscan.io/address/0x3ac315c8b725a15af035141b9aaf383518c684ab#code) burns the user's own tokens.

## Reviewer notes

### Mechanism

portTo (contracts/ETHBridge.sol 40-48) burns the user's tokens (46) on a pair the owner registers (90-93). portBack (62-80) is open to any caller: it refuses a reused port hash (63), recovers the signature over (chainId, this, bepToken, amount, sender, portTxHash) with ECDSA (75) and requires the stored signer (0x22736b73, a plain account), then mints the registered ERC token to the caller (78). changeSigner (86-88) is onlyOwner and installs another ECDSA key; withdrawFee (32-38) moves the bridge's ETH and token balances out. At block 26,600,000 the bridge holds no ETH and has seen no calls in 90 days. The code is immutable: no proxy, no upgrade selector. The only forgeable path is portBack, so the fix is a new deployment. Rated MEDIUM (exposure rubric, step 3): a new deployment, users moving.

### Checks

- eth_getCode at block 26,600,000: 5,278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x8e7855258e37914f661ad8f83bee0e10f8eb6f99
- Sourcify/Blockscout for 0x3ac315c8b725a15af035141b9aaf383518c684ab: verified, name ETHBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The mint target is whatever pair the owner registers (addToken, 90-93).
- XATU transfer logs show no ERC-20 ever sent to the bridge: it burns and mints, holding nothing by design.
- changeSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; holdings re-checked against its transfer history, correct as filed.
