---
id: foreignbridgebtnt-d106d27f-authority-key
format: 2
title: ForeignBridgeBTNT would release BTNT on one authority key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: No authority is set today, but the owner can add only ECDSA authorities, so a safe release path needs a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd106d27f3c7ffbc9bb01f22517f6115e3893933a"
  name: "ForeignBridgeBTNT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb00e51a4c1caee5749aabd76cdcd3b07b77a2223"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add no ECDSA authority; to bridge again, drain the BTNT while paused and deploy one that checks post-quantum signatures.
evidence_level: source
checks:
- id: caller
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 37
  has: ) external onlyAuthority() {
  says: only an authority may call promiseUnlocking
  for:
  - what
  - evidence-1
- id: recover
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 41
  has: require(isAuthority[recoverSigner(authorityMessage, authoritySignature)] == true, "WRONG_AUTHORITY_SIGNATURE");
  says: the authority signature is recovered and must belong to an authority
  for:
  - what
  - evidence-1
  - justification
- id: pay
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 44
  has: btntToken.safeTransfer(recipient, amount);
  says: the call sends BTNT to the recipient named
  for:
  - what
  - evidence-2
  - justification
- id: held
  call: '0xc45dbdf28844fdb1482c502897d433ac08d6ccd0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  is: 33323688260000000000000000
  says: the bridge holds 33,323,688.26 BTNT
  for:
  - what
  - evidence-2
- id: paused
  call: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: setter
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 48
  has: function addAuthority(address authorityAddress) external onlyOwner returns(bool){
  says: the owner adds authorities, which are ECDSA keys
  for:
  - evidence-3
  - notes
- id: drain
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 86
  has: function drainTokens(uint _amount) external whenPaused onlyOwner(){
  says: the owner can drain BTNT while the bridge is paused
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 10
  has: contract ForeignBridgeBTNT is Ownable, Pausable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: noauthority
  call: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  fn: getauthorityList()(address[])
  is: []
  says: no authority has ever been added at the block, so no key can call or sign promiseUnlocking
  for:
  - what
  - evidence-1
  - justification
  - action
- id: onlysetter
  source: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  file: contracts/ForeignBridgeBTNT.sol
  line: 52
  has: authorityList.push(authorityAddress);
  says: addAuthority, the only setter of isAuthority, always appends to the list
  for:
  - what
  - notes
- id: token
  call: '0xd106d27f3c7ffbc9bb01f22517f6115e3893933a'
  fn: btntToken()(address)
  is: '0xc45dbdf28844fdb1482c502897d433ac08d6ccd0'
  says: the token the bridge pays out is the contract at 0xc45dbdf2
  for:
  - what
  - evidence-2
- id: symbol
  source: '0xc45dbdf28844fdb1482c502897d433ac08d6ccd0'
  file: BitNauticToken.sol
  line: 282
  has: string public constant symbol = "BTNT";
  says: that token's symbol is BTNT
  for:
  - what
- id: in-first
  logs: '0xc45dbdf28844fdb1482c502897d433ac08d6ccd0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000d855672736324edbf5b825f2e0f3f9e561afd9a9'
  - '0x000000000000000000000000d106d27f3c7ffbc9bb01f22517f6115e3893933a'
  from: 13735118
  to: 13735118
  count: 1
  says: in that block account 0xd8556727 transferred BTNT to the bridge, the first transfer in
  for:
  - whose
  - evidence-2
  - notes
- id: in-largest
  logs: '0xc45dbdf28844fdb1482c502897d433ac08d6ccd0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000579ee4a2445191033bfde6519decdd603b18a3b1'
  - '0x000000000000000000000000d106d27f3c7ffbc9bb01f22517f6115e3893933a'
  from: 14119748
  to: 14119748
  count: 1
  has: '0x495e5d1b5c5456c9a0000'
  says: in that block account 0x579ee4a2 transferred 5,543,575.3 BTNT to the bridge, the largest transfer in
  for:
  - whose
  - evidence-2
  - notes
- id: in-last
  logs: '0xc45dbdf28844fdb1482c502897d433ac08d6ccd0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000005268fea5c595218840edd14e65b0a18dbd1d6366'
  - '0x000000000000000000000000d106d27f3c7ffbc9bb01f22517f6115e3893933a'
  from: 16172927
  to: 16172927
  count: 1
  says: in that block account 0x5268fea5 transferred BTNT to the bridge, the last transfer in
  for:
  - whose
  - notes
- id: owner-key
  code: '0xb00e51a4c1caee5749aabd76cdcd3b07b77a2223'
  is: empty
  says: the owner is an account without code, so a key that can still add an authority, pause and drain
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2637f-c709-71e5-91c0-11c8f64aabde, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: promiseUnlocking is onlyAuthority, recovers an authority with ecrecover and pays BTNT (lines 37-44); the authority list reads empty, so the path is dormant; only the owner's drain pays elsewhere"
  claims: "2510f13c1588e796440a4b4017df548523c47d9e9ceaf1e9a395fd7bc9a82534"
related: []
---

## What happens

Holders sent BTNT to this bridge, and it pays BTNT to a recipient when an authority calls promiseUnlocking with an authority's ECDSA signature. No authority is set, so the path is dormant; if the owner adds one, a quantum attacker who derives that key can pay out all the BTNT held.

## Evidence

- [promiseUnlocking](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) takes calls only from an authority and recovers an authority's signature; the authority list is empty.
- It then [sends BTNT](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) to the recipient named; it holds about 33.3 million BTNT, which [holders sent in](https://etherscan.io/token/0xc45dbdf28844fdb1482c502897d433ac08d6ccd0?a=0xd106d27f3c7ffbc9bb01f22517f6115e3893933a).
- The [bridge](https://etherscan.io/address/0xd106d27f3c7ffbc9bb01f22517f6115e3893933a#code) has no upgrade; the owner adds ECDSA authorities and can drain BTNT while paused.

## Reviewer notes

### Mechanism

promiseUnlocking (ForeignBridgeBTNT.sol 36-46) is onlyAuthority (37), recovers the signer of the prefixed hash of recipient, amount, transaction hash, bridge and block value and requires isAuthority (41), refuses a repeat, and transfers BTNT to the recipient (44). One authority key both sends and signs, so forging it alone suffices. addAuthority (48) is onlyOwner and is the only way to set isAuthority, and it always appends to authorityList; getauthorityList() returns an empty list at the block, so no address is an authority and promiseUnlocking cannot run. The path reopens only if owner 0xb00e51a4 calls addAuthority. promiseUnlocking does not check the pause. drainTokens (86-89) lets the owner move BTNT out while paused; the contract inherits Ownable and Pausable, with no upgrade. The BTNT is holders' own: the bridge has no deposit function, and accounts sent it in by plain transfers, from the first in block 13,735,118 to the last in block 16,172,927 (the largest, 5,543,575.3 BTNT, in block 14,119,748). Rated MEDIUM (exposure rubric, step 3): addAuthority can only install another ECDSA key, and no other path pays recipients (drainTokens pays only the owner), so the fix is a new deployment.

### Checks

- eth_getCode at block 26,600,000: 5,605 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xb00e51a4c1caee5749aabd76cdcd3b07b77a2223
- Sourcify/Blockscout for 0xd106d27f3c7ffbc9bb01f22517f6115e3893933a: verified, name ForeignBridgeBTNT
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The explorer's token-transfer list for the bridge: 47 BTNT transfers in, from 39 accounts, none of them the owner, and none out; they add up to the balance at the block. Three are pinned as checks.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: second reader (task #1578): path found dormant (the authority list is empty); MEDIUM kept (step 3), since the only setter installs another ECDSA key and no other path pays recipients.
- 2026-12-11: third reader (task #1694): the BTNT is holders' own (plain transfers in from 39 accounts, none out), so the question is closed; MEDIUM kept.
