---
id: crosschainv3-118475ce-node-signatures
format: 2
title: CrosschainV3 pays withdrawals on three of five nodes' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Forging three node keys pays withdrawals; the fix is an upgrade by the proxy admin.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x118475cebe775092149fed7a3f71e7f268cf0db4"
  name: "CrosschainV3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x118475cebe775092149fed7a3f71e7f268cf0db4#code
  proxy_of: "0xa13ca56c0853943d68828688a70d5837dc3dbb02"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd99a4d39fd865068da0e7018c1bb22eaff41c7d1"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge through the proxy to check post-quantum node signatures.
evidence_level: source
checks:
- id: rec
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 494
  has: address _nodeAddr = ecrecover(hash, _sig.v, _sig.r, _sig.s);
  says: verifySign recovers each signature with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: in-list
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 496
  has: return (nodeAddrSta[_nodeAddr],nodeAddrIndex[_nodeAddr]);
  says: only addresses on the stored node list count as valid signers
  for:
  - what
  - evidence-1
- id: thr
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 418
  has: counter > nodeNum/2,
  says: the withdrawal needs more than half the nodes' signatures
  for:
  - what
  - evidence-2
  - justification
- id: nodenum
  call: '0x118475cebe775092149fed7a3f71e7f268cf0db4'
  fn: nodeNum()(uint256)
  is: 5
  says: the bridge keeps five node addresses, so three signatures are needed
  for:
  - what
  - evidence-2
  - justification
- id: unpaused
  call: '0x118475cebe775092149fed7a3f71e7f268cf0db4'
  fn: pause()(bool)
  is: false
  says: the bridge is live, not paused
  for:
  - notes
- id: pay
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 421
  has: _transferToken(addrs, uints, strs);
  says: enough signatures pay the withdrawal out to the named recipient
  for:
  - what
  - evidence-2
- id: stake
  source: '0xa13ca56c0853943d68828688a70d5837dc3dbb02'
  file: CrosschainV3.sol
  line: 368
  has: require(token.transferFrom(_sender,address(this),_amount), "Token transfer failed");
  says: stakes pull the user's own tokens into the bridge
  for:
  - whose
- id: impl-slot
  storage: '0x118475cebe775092149fed7a3f71e7f268cf0db4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a13ca56c0853943d68828688a70d5837dc3dbb02'
  says: the proxy's implementation slot holds the code, so the proxy admin can upgrade it
  for:
  - action
  - justification
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: transferToken needs more than half of 5 unique node ecrecover signatures and is open to anyone; pays luca or agt; proxy admin can upgrade"
  claims: "ac61933f4e67237858fcfb0d16274cee4583dacc3d09bf861a7253b25eaea407"
related: []
---

## What happens

The live bridge takes deposits in. transferToken, open to anyone, pays a withdrawal in luca or agt tokens to the recipient the data names when more than half the five nodes' ECDSA signatures verify — three today. Forging three node keys drains what the bridge holds and can mint.

## Evidence

- [verifySign](https://etherscan.io/address/0xa13ca56c0853943d68828688a70d5837dc3dbb02#code) recovers each signature with ecrecover and accepts it only from an address on the stored node list.
- [transferToken](https://etherscan.io/address/0xa13ca56c0853943d68828688a70d5837dc3dbb02#code) pays out once more than half the nodes signed, transferring or minting to the recipient.
- The bridge sits behind a [TransparentUpgradeableProxy](https://etherscan.io/address/0x118475cebe775092149fed7a3f71e7f268cf0db4#code) whose implementation slot holds the code.

## Reviewer notes

### Mechanism

stakeToken (CrosschainV3.sol 339-375) pulls the user's tokens into the bridge and burns luca stakes. transferToken (386-422) is open to any caller while not paused: it needs counter > nodeNum/2 valid node signatures (418), each recovered with ecrecover (494) and counted only when nodeAddrSta[signer] is true (496), all distinct (416). _transferToken (437-466) then pays luca (minted when short of wluca backing, 444) or agt (topped up through the trader when short, 461) to addrs[0]. At block 26,600,000 the bridge is live (pause false) and keeps 5 nodes, so three signatures pass. The code sits behind a TransparentUpgradeableProxy (implementation slot 0xa13ca56c, admin 0xd99a4d39). Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade by the proxy admin.

### Checks

- eth_getCode at block 26,600,000: 991 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xa13ca56c0853943d68828688a70d5837dc3dbb02
- EIP-1967 admin slot at block 26,600,000: 0xd99a4d39fd865068da0e7018c1bb22eaff41c7d1
- Sourcify/Blockscout for 0x118475cebe775092149fed7a3f71e7f268cf0db4: verified, name CrosschainPorxy
- Sourcify/Blockscout for 0xa13ca56c0853943d68828688a70d5837dc3dbb02: verified, name CrosschainV3
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- pause() false and value $0 at block 26,600,000; the deposits stakes pull in are the exposure.
- addNodeAddr installs other ECDSA keys; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
