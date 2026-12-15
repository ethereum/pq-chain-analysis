---
id: tokendistributor-3d6199c6-keeper-ecdsa-key
format: 2
title: A forged keeper key can pay out any token this distributor holds
status: candidate
severity: LOW
justification: A keeper's ECDSA key releases any token held; the owner can replace keepers, one known operator.
category: quantum-exposure
pattern: PQ-4
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  name: TokenDistributor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x1548c73d55e3d3000b5351852790b05fc67d2b28'
value:
  usd: 1039
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move keeper authority to post-quantum keys; the owner replaces keepers with setAuthorizedKeeper.
evidence_level: source
primitive: ecrecover
checks:
- id: claim
  source: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  file: src/token-distributor/TokenDistributor.sol
  line: 60
  has: external onlyKeeper {
  says: claimERC20 is open to keepers only
  for:
  - what
  - evidence-1
  - justification
- id: payout
  source: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  file: src/token-distributor/TokenDistributor.sol
  line: 67
  has: IERC20(_tokenAddress).safeTransfer(_account, _amount);
  says: a claim sends any token to the account named
  for:
  - what
  - evidence-1
  - justification
- id: keeper-gate
  source: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  file: src/access/KeeperManager.sol
  line: 46
  has: if (!authorizedKeepers[_ERC2771MsgSender()]) {
  says: a keeper is the sender, direct or relayed
  for:
  - what
  - notes
- id: setter
  source: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  file: src/access/KeeperManager.sol
  line: 61
  has: function setAuthorizedKeeper(address _keeper, bool _authorized) external onlyOwner {
  says: the owner adds and removes keepers
  for:
  - what
  - evidence-2
  - justification
  - action
- id: trusts
  call: '0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x884dbad85355edd71fac528fe613eb4cd1b4e3a9'
  is: true
  says: the Infinex forwarder is trusted at the block, a second route for a forged keeper
  for:
  - notes
- id: fwd-recover
  source: '0x884dbad85355edd71fac528fe613eb4cd1b4e3a9'
  file: src/forwarder/InfinexERC2771Forwarder.sol
  line: 219
  has: isValid && recovered ==
  says: the forwarder relays a request only on its ECDSA signature
  for:
  - notes
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- infinexerc2771forwarder-884dbad8-forwarder-ecdsa-only
---

## What happens

This distributor pays out any token it holds to any account when an authorized keeper calls claimERC20. A keeper is an ECDSA account, so whoever forges a keeper's key can pay its holdings to themselves. The owner decides who is a keeper.

## Evidence

- [claimERC20](https://etherscan.io/address/0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86#code) sends any amount of any token to the account named, and only checks that the caller is a keeper.
- [setAuthorizedKeeper](https://etherscan.io/address/0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86#code) lets the owner add or remove keepers.

## Reviewer notes

### Mechanism

claimERC20 (TokenDistributor.sol lines 60-68) checks onlyKeeper, an idempotency key and a non-zero amount, then sends _amount of _tokenAddress to _account. onlyKeeper reads authorizedKeepers[_ERC2771MsgSender()] (KeeperManager.sol line 46), so a keeper acts either directly or through a trusted forwarder. A forged keeper key pays out by a direct call; the Infinex forwarder, which checks only ECDSA, is a second route. The owner sets keepers (line 61) and trusted forwarders (line 77). claimERC721 and claimERC1155 are gated the same way.

### Checks

- eth_getCode at block 26,438,999: 5,963 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x1548c73d55e3d3000b5351852790b05fc67d2b28
- Sourcify/Blockscout/Routescan for 0x3d6199c6f6091fb215c1a1c906b08a4bfcc3ac86: verified, name TokenDistributor
- value at block 26,438,999: 0.00 ETH + 1 priced token = $1,039
- Read: isTrustedForwarder(Infinex forwarder) true at the block, the owner (scaffold), holdings $1,039 (scaffold). Keepers are a mapping and were not read.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.

### Questions

- Which addresses are authorized keepers at the block is not established; only KeeperUpdated-style logs show it.
