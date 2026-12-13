---
id: bridge-0cb602c7-signer-key
format: 2
title: Bridge pays token claims on its stored signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the stored signer drains the token deposits; the fix is a new bridge the owner or the key moves them to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x22093a04716634268c96823c4fb52e23c88b84c2"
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
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 452
  has: address src = verifySignature(messageHash, signature);
  says: claimToken recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 453
  has: 'require(signer == src, "BridgeETHtoBSC: unauthorized");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 515
  has: function setSigner
  says: setSigner changes the signer
  for:
  - justification
  - notes
  - action
- id: claim-payout
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 462
  has: IERC20(token).transfer(msg.sender, _amount);
  says: A claim admitted by signature ends by paying the claimed amount from the bridge's own token balance
  for:
  - what
  - evidence-2
- id: no-inventory
  call: '0xcaa9ed6d7502595b555113d4517668ae24038c8a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  is: 0
  says: The bridge holds none of the token at the block
  for:
  - notes
- id: deposit-open
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  lines:
  - 435
  - 436
  has: IERC20(token).transferFrom(msg.sender,address(this),amount);
  says: deposit has no owner gate and takes the token from any caller into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: no-upgrade
  selector: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function, so it cannot be swapped for a post-quantum verifier
  for:
  - action
  - justification
- id: owner-exit
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 498
  has: function withdraw(address tokenAddr, address receiver) external onlyOwner
  says: the owner can sweep the bridge's whole balance of any token to any address
  for:
  - justification
  - notes
- id: unlocked
  call: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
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
  note: "tools/verify_card.py, another model, from --prepare: Bridge.sol:452-453 claimToken pays on ECDSA vs stored signer; only exits are claimToken and owner withdraw (498); token fixed in constructor; balance 0 and pause false stated."
  claims: "1efb6ee2a83859d79db390488d7bcef42926870d522517f80e29542954f84779"
related: []
---

## What happens

The bridge holds deposits of its one token and pays claims on its stored signer's ECDSA signature. It holds none now; anyone can deposit to refill it. The bridge is not locked. Forging the stored signer drains whatever is deposited.

## Evidence

- [claimToken](https://etherscan.io/address/0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e#code) recovers the signature with ECDSA and requires the stored signer.
- A valid claim [pays](https://etherscan.io/address/0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e#code) the token out to the claimant.
- [deposit](https://etherscan.io/address/0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e#code) is open to anyone refilling the pool.

## Reviewer notes

### Mechanism

deposit (Bridge.sol 435) is open to anyone and pulls the token 0xcaa9ed6d into the bridge (set at 429). claimToken (442-) recovers the claim signature with ECDSA (452) and requires the stored signer (453), then pays the token out. setSigner (515) replaces the key. At block 26,600,000 the bridge holds none of the token, so every claim reverts at the payout. The code is immutable: no proxy, no upgrade selector. The owner can also sweep the pool's balance of any token to any address (withdraw, 498), so the fix is a new deployment the owner or the signer key moves the funds to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the owner or the signer key's holder acting.

### Checks

- eth_getCode at block 26,600,000: 9,261 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x22093a04716634268c96823c4fb52e23c88b84c2
- Sourcify/Blockscout for 0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds none of its token at block 26,600,000; tokens deposited later are exposed the same way.
- setSigner installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
