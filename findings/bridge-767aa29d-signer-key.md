---
id: bridge-767aa29d-signer-key
format: 2
title: OnePool bridge pays claims on its stored signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the stored signer drains the deposited tokens; the fix is a new bridge the owner or the key moves them to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x767aa29d35e008667540a6c2dbd37b57f6afaa8e"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x767aa29d35e008667540a6c2dbd37b57f6afaa8e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe2954d089f5de1a8b0d8a30dbe2dbbe182e7a908"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  file: Bridge.sol
  line: 484
  has: address src = verifySignature(messageHash, signature);
  says: claimOnePool recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  file: Bridge.sol
  line: 485
  has: 'require(signer == src, " BridgeEthToBsc: unauthorized");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  file: Bridge.sol
  line: 539
  has: function setSigner
  says: setSigner changes the signer
  for:
  - justification
  - notes
  - action
  - evidence-3
- id: pay
  source: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  file: Bridge.sol
  line: 489
  has: IERC20(onePool).transfer(msg.sender, _amount);
  says: a valid claim pays the onePool token out to the caller
  for:
  - what
  - evidence-2
- id: dep
  source: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  file: Bridge.sol
  line: 474
  has: function claimOnePool(uint256 deadline,uint256 _amount, bytes32 txs, bytes calldata signature) external isLock
  says: claims are the only signed payout path, fed by deposits into the bridge
  for:
  - whose
- id: no-upgrade
  selector: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function, so it cannot be swapped for a post-quantum verifier
  for:
  - action
  - justification
- id: owner-exit
  source: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  file: Bridge.sol
  line: 522
  has: function withdraw(address tokenAddr, address receiver) external onlyOwner
  says: the owner can sweep the bridge's whole balance of any token to any address
  for:
  - justification
  - notes
- id: held
  call: '0xac4d8b8b0682880dfd20015fb0e5dd9a30fcebb6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  is: 400250000000000000000000
  says: The bridge holds 400,250 onePool tokens at the block
  for:
  - what
  - notes
- id: unlocked
  call: '0x767aa29d35e008667540a6c2dbd37b57f6afaa8e'
  fn: pause()(bool)
  is: false
  says: The bridge's pause flag is false at the block
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimOnePool (Bridge.sol 474-489) pays on ECDSA recovery against the stored signer; withdraw (522) is the only other exit, onlyOwner; pause false, 400,250 tokens held."
  claims: "3a7e405d0393af63522f53177d9e15167e399a538b72b0304502f0a61b45ec12"
related: []
---

## What happens

The bridge holds deposited onePool tokens and pays claims on its stored signer's ECDSA signature. It holds 400,250 of them at the block. The bridge is not locked. Forging the stored signer drains them.

## Evidence

- [claimOnePool](https://etherscan.io/address/0x767aa29d35e008667540a6c2dbd37b57f6afaa8e#code) recovers the signature with ECDSA and requires the stored signer.
- A valid claim [pays](https://etherscan.io/address/0x767aa29d35e008667540a6c2dbd37b57f6afaa8e#code) the onePool token out to the caller.
- [setSigner](https://etherscan.io/address/0x767aa29d35e008667540a6c2dbd37b57f6afaa8e#code) is onlyOwner, so only the owner rotates the key.

## Reviewer notes

### Mechanism

deposit (Bridge.sol 467) takes the onePool token 0xac4d8b8b into the bridge. claimOnePool (474-) recovers the claim signature with ECDSA (484) and requires the stored signer (485), then pays the caller (489). setSigner (539) is onlyOwner and installs another ECDSA key. At block 26,600,000 the bridge holds 400,250 of the token (unpriced here, so the header value is $0). The code is immutable: no proxy, no upgrade selector. The owner can also sweep the pool's balance of any token to any address (withdraw, 522), so the fix is a new deployment the owner or the signer key moves the funds to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the owner or the signer key's holder acting.

### Checks

- eth_getCode at block 26,600,000: 4,359 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xe2954d089f5de1a8b0d8a30dbe2dbbe182e7a908
- Sourcify/Blockscout for 0x767aa29d35e008667540a6c2dbd37b57f6afaa8e: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds 400,250 onePool tokens at block 26,600,000 (not a priced token, so the header value reads $0); tokens deposited later are exposed the same way.
- setSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
