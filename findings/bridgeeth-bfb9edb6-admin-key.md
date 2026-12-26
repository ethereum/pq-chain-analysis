---
id: bridgeeth-bfb9edb6-admin-key
format: 2
title: BridgeEth pays frozen deposits on its admin key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: "Forging the admin key drains the deposits; the owner can hand it to a post-quantum contract that pays users out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3"
  name: "BridgeEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x04661f3a34414e9ff6d935b365fd751747581364"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the signer setting to a contract that checks post-quantum signatures and approves a one-time signer for each payout."
evidence_level: source
checks:
- id: recover
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 81
  has: require(recoverSigner(message, signature) == admin , 'wrong signature');
  says: unFreeze recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 39
  has: function changeAdmin
  says: changeAdmin changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  fn: admin()(address)
  is: '0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd'
  says: The signer it keeps in storage is 0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: dep
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 56
  has: token.transferFrom(to, address(this), amount);
  says: freeze pulls the user's tokens into the bridge
  for:
  - whose
  - what
  - evidence-3
- id: pay
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 84
  has: token.transfer(to, amount);
  says: a signed unFreeze pays the tokens out to the named recipient
  for:
  - what
  - evidence-2
- id: holding
  call: '0xa31b1767e09f842ecfd4bc471fe44f830e3891aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  is: 5546340112656591356659
  says: 'The bridge holds 5,546.34 of its token at the block'
  for:
  - what
  - notes
- id: token
  call: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  fn: token()(address)
  is: '0xa31b1767e09f842ecfd4bc471fe44f830e3891aa'
  says: 'The bridge keeps the token 0xa31b1767'
  for:
  - notes
- id: remove
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  lines: [48, 51]
  has: 'balances[msg.sender].sub(amount);'
  says: 'removeLiquidity first subtracts the amount from a balance that addLiquidity never writes'
  for:
  - notes
- id: remove-reverts
  call: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  data: '0x9c8f9f230000000000000000000000000000000000000000000000000000000000000001'
  from: '0x04661f3a34414e9ff6d935b365fd751747581364'
  reverts_with: '0x4e487b710000000000000000000000000000000000000000000000000000000000000011'
  says: 'removeLiquidity reverts for the owner with an arithmetic underflow'
  for:
  - notes
- id: owner-code
  code: '0x04661f3a34414e9ff6d935b365fd751747581364'
  is: empty
  says: 'The owner has no code; an ECDSA key controls it'
  for:
  - notes
- id: no-proxy
  storage: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'The EIP-1967 implementation slot is empty, so the address is not a proxy'
  for:
  - action
- id: no-upgrade
  selector: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  fn: upgradeTo(address)
  absent: true
  says: 'The code has no upgrade function, so a fix is a new deployment'
  for:
  - action
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_bridgeeth_bfb9edb6 passes; the post-quantum batch pays the pool out and the other signatures are refused'
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de, GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card matches source and state at block 26,600,000: operator-key ECDSA path, holdings by balanceOf, exits read in source; MEDIUM by step 3"
  claims: "efb2f028065a7ef05fafde671e1060ae871075f04b22fdeb0e8fb69a89e6ff39"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unFreeze pays on the admin key's ECDSA signature (81-84) and changeAdmin is the owner's (39); my own fork run also paid out all 5,546.34 tokens by the one-time-signer route, so MEDIUM holds."
  claims: "bb6d55e629d375c3ca43c3b9d3dfac0032179f0599a6f094c6124d52eac6df70"
related: []
---

## What happens

The bridge holds deposited tokens and pays them out on its admin key's ECDSA signature. It holds 5,546 of its token now, which has no on-chain price. Forging the admin key drains the deposits.

## Evidence

- [unFreeze](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) recovers the signature with ECDSA and requires the stored admin key.
- A valid unFreeze then [transfers](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) the tokens to the named recipient.
- [freeze](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) pulls a user's tokens in.

## Reviewer notes

### Mechanism

freeze (contracts/BridgeBase.sol 53-66) pulls tokens from a user into the bridge (56). unFreeze (68-90) is external with no modifier: it recovers the signature over (from, to, amount, nonce) with ECDSA (81) and requires the stored admin, then pays the tokens to to (84). changeAdmin (39) is onlyOwner and installs another ECDSA key. At block 26,600,000 the bridge holds 5,546.34 of its token 0xa31b1767 (unpriced, so value.usd stays 0). The code is immutable: no proxy, no upgrade selector. The owner's removeLiquidity (48-51) reverts for any non-zero amount, because it subtracts from balances, which addLiquidity never writes (the result of add is dropped), so admin-signed unFreezes are the pool's only exit. Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the owner can hand its ownership, and with it changeAdmin, to a new contract that checks a post-quantum signature and, inside one payout, installs an address recovered from a made-up signature, then removes it. A fork run at the block shows it: all 5,546.34 held tokens are paid out, while an ordinary ECDSA key's signature, a batch with the receiver changed and the made-up signature sent straight to the bridge are refused.

### Checks

- eth_getCode at block 26,600,000: 6,900 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x04661f3a34414e9ff6d935b365fd751747581364
- Sourcify/Blockscout for 0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3: verified, name BridgeEth
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- balanceOf(bridge) on its token at block 26,600,000: 5,546.34; XATU transfer logs show no other token sent to it.
- removeLiquidity(1) called from the owner at block 26,600,000 reverts with an arithmetic underflow.
- changeAdmin installs only ECDSA keys, but run from a contract with a post-quantum check it sets a one-time signer for each payout (the fork run).
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: confirmed by parithosh:01a257b2-46d3; corrected the holdings (5,546 of an unpriced token, not none); the only exit holds, since removeLiquidity always reverts.
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-26: #5330: CRITICAL to MEDIUM at step 2 by the one-time-signer route (the owner, 2026-12-26): a fork run at the block shows the contract's own administration ending the forgery and paying the pool out.
