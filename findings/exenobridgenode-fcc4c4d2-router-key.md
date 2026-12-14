---
id: exenobridgenode-fcc4c4d2-router-key
format: 2
title: ExenoBridgeNode pays and mints on its router key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the router key mints, unfreezes and releases once unpaused; the fix is a new node the owner funds.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016"
  name: "ExenoBridgeNode"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa190d367c57f35eb50327803599e5d139b98a045"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the funds and users to a new node that checks post-quantum signatures; the owner can release the funds.
evidence_level: source
checks:
- id: recover
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 1950
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(payload)), signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 1951
  has: require(signer == router,
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 2341
  has: function setRouter
  says: setRouter changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  fn: router()(address)
  is: '0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a'
  says: The signer it keeps in storage is 0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xba136f7c09a8803d65a141ac023ce5a9ffa43f4a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: shut-condition
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 1762
  has: external payable nonReentrant whenNotPaused
  says: deposit reverts unless this condition holds
  for:
  - what
  - notes
- id: shut-flag
  call: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  fn: paused()(bool)
  is: true
  says: 'paused at the block: deposit is shut'
  for:
  - what
  - notes
- id: shut-setter
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  lines:
  - 2388
  - 2391
  has: function unpause() external onlyOwner { _unpause();
  says: the owner can unpause it with unpause
  for:
  - what
  - notes
- id: shut-owner
  call: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  fn: owner()(address)
  is: '0xa190d367c57f35eb50327803599e5d139b98a045'
  says: the owner is an account without code
  for:
  - notes
- id: dep
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 1980
  has: require(IERC20(d.token[0]).transferFrom(msg.sender, address(this), d.amount[0]),
  says: a deposit pulls the user's own tokens into the node
  for:
  - whose
  - what
  - evidence-3
- id: mint
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 2100
  has: Mintable(d.token[1]).mint(d.beneficiary[1], d.amount[1]);
  says: a signed withdraw mints the core token to the beneficiary
  for:
  - what
- id: pay
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  line: 2108
  has: require(IERC20(d.token[1]).transfer(d.beneficiary[1], d.amount[1]),
  says: a signed withdraw unfreezes or releases tokens to the beneficiary
  for:
  - what
  - evidence-2
- id: rescue
  source: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  file: ExenoBridgeNode.sol
  lines:
  - 2325
  - 2336
  has: require(IERC20(token).transfer(wallet, amount),
  says: releaseAvailableTokens and releaseAvailableCash let the owner move the node's funds to its wallet
  for:
  - action
  - notes
- id: no-exn
  call: '0x0c9b3ab1bd0cf0745625381f5c3aa1cd9bbc7abb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  is: 0
  says: The node holds no EXN at the block
  for:
  - what
  - notes
- id: frozen-zero
  call: '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  fn: frozenTokens()(uint256)
  is: 0
  says: No EXN is frozen in the node at the block
  for:
  - what
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016'
  is: 0
  says: The node holds 0 ETH at the block
  for:
  - what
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
  claims: "4c6831dd076206a25b747306e9aa60838c8d123c57906c16eecd29fcf3f613ca"
related: []
---

## What happens

The node is paused and holds nothing. Once unpaused, its deposit pulls tokens or cash in on a router-signed payload and its withdraw mints, unfreezes or releases them on the router key's ECDSA signature. Forging the router key drains whatever is deposited.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016#code) recovers the payload's signature with ECDSA and requires the stored router.
- A signed [withdraw](https://etherscan.io/address/0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016#code) then mints, unfreezes or releases to the beneficiary.
- [deposit](https://etherscan.io/address/0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016#code) pulls the user's own tokens or cash in.

## Reviewer notes

### Mechanism

deposit (ExenoBridgeNode.sol 1750-1788) validates a router-signed payload (_verifySignature, 1941-1953, recovers with ECDSA (1950) and requires the stored router, 0xba136f7c, a plain account (1952)) and pulls the user's tokens or cash in (1980, 2009). withdraw (1790-1822) refuses a reused id (2090), checks the network and time window (2093-2096), then mints the core token (2100), unfreezes frozen EXN (2108), or releases cash (2115) or tokens (2119) to the beneficiary. setRouter (2341) is onlyOwner and installs another ECDSA key. Every entry is shut while paused; the owner can unpause. releaseAvailableTokens and releaseAvailableCash (2271-2336) let the owner move the node's available funds to its wallet — the way to fund a new node. At block 26,600,000 the node holds no EXN, no ETH and has nothing frozen. The code is immutable: no proxy, no upgrade selector. Rated MEDIUM (exposure rubric, step 3): a new deployment, the owner acting.

### Checks

- eth_getCode at block 26,600,000: 17,529 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xa190d367c57f35eb50327803599e5d139b98a045
- Sourcify/Blockscout for 0xfcc4c4d24ada106cf7ac8b7a6efec610619c5016: verified, name ExenoBridgeNode
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- XATU transfer logs show EXN as the only token ever sent to the node, and it holds none of it.
- Paused and empty at block 26,600,000; deposits after unpause are exposed the same way.
- setRouter installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; holdings and the owner's release exit re-checked, correct as filed.
