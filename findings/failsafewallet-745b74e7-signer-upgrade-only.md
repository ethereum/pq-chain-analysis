---
id: failsafewallet-745b74e7-signer-upgrade-only
format: 2
title: FailSafe wallet withdrawals stop if its fleet keys move to real code
status: confirmed
severity: HIGH
justification: "If the fleet keys' accounts take real code, the user's tokens stay locked unless the live admin upgrades the wallet."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  name: FailSafeWallet
  code: verified
  code_url: https://etherscan.io/address/0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165#code
  proxy_of: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc5e9a48c7637002384a3355148c8687dad7fed7d'
value:
  usd: 994
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Upgrade the wallet so its key list can be replaced before any fleet key moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7c3efeae86f55ad4ea32f3d0298c9b5caad3bb94'
  file: project:/contracts/failsafe/SigUtil.sol
  line: 48
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the orchestrator code recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: enduser
  source: '0x7c3efeae86f55ad4ea32f3d0298c9b5caad3bb94'
  file: project:/contracts/failsafe/SigUtil.sol
  line: 6
  has: Enables withdraw from FaiSafeWallet while end user pays
  says: the signed withdrawal is meant to be sent by the end user
  for:
  - notes
- id: call-recover
  source: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  file: project:/contracts/failsafe/FailSafeWallet.sol
  line: 171
  has: address signer = fsf.recomputeAndRecoverSigner(erc20Addr,
  says: wrappedWithdraw asks the orchestrator to recover the signer
  for:
  - evidence-1
  - what
- id: authz
  source: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  file: project:/contracts/failsafe/FailSafeWallet.sol
  line: 179
  has: require(fsf.authzCheck(opsRoot, signer, fleetKeyProof)
  says: the signer must be in the key list whose Merkle root is opsRoot
  for:
  - evidence-1
  - what
- id: recipient
  source: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  file: project:/contracts/failsafe/FailSafeWallet.sol
  line: 172
  has: msg.sender, // emergency wallet
  says: the sender is part of the signed message
  for:
  - what
- id: pay
  source: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  file: project:/contracts/failsafe/FailSafeWallet.sol
  lines:
  - 149
  - 185
  has: underlying.safeTransfer(msg.sender, amount);
  says: wrappedWithdraw has no caller check and pays the sender
  for:
  - what
- id: setroot
  source: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  file: project:/contracts/failsafe/FailSafeWallet.sol
  lines:
  - 143
  - 146
  has: require(msg.sender == owner, "must be owner to set root");
  says: only the wallet's owner can write opsRoot
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  fn: owner()(address)
  is: '0x9bba00532d2359c00bdb33e4a8116d0f03b6d30a'
  says: the wallet's owner is the orchestrator proxy
  for:
  - notes
- id: orch-setroot
  source: '0x7c3efeae86f55ad4ea32f3d0298c9b5caad3bb94'
  file: project:/contracts/failsafe/FailSafeOrchestrator.sol
  lines:
  - 194
  - 195
  has: // Only set merkle root on new deployment
  says: the orchestrator sets a wallet's root only when it deploys the wallet
  for:
  - action
  - justification
  - what
- id: wbeacon-update
  source: '0x7c3efeae86f55ad4ea32f3d0298c9b5caad3bb94'
  file: project:/contracts/failsafe/FailSafeBeacon.sol
  line: 24
  has: function update(address _newBlueprint) public onlyOwner {
  says: the beacon's owner can swap the wallet code
  for:
  - action
  - justification
  - what
- id: wbeacon-owner
  call: '0x8aa6afdaccdbf546f8e8b373b0b8ebb79d252801'
  fn: owner()(address)
  is: '0xc5e9a48c7637002384a3355148c8687dad7fed7d'
  says: the wallet beacon's owner
  for:
  - action
- id: wbeacon-slot
  storage: '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000008aa6afdaccdbf546f8e8b373b0b8ebb79d252801'
  says: the wallet runs the code of beacon 0x8aa6
  for:
  - notes
- id: opsroot
  call: '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  fn: opsRoot()(bytes32)
  is: '0x497d687ff67612da3e55c2baa071236a4f8be0d86ff826ffa6829c7a8a16f3a9'
  says: the key list root is set
  for:
  - what
- id: counter
  call: '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  fn: withdrawCounter()(uint256)
  is: '1'
  says: one withdrawal has been made
  for:
  - notes
- id: skew
  call: '0x9bba00532d2359c00bdb33e4a8116d0f03b6d30a'
  fn: blockSkewDelta()(uint256)
  is: '800'
  says: a signed withdrawal can be valid for up to 800 blocks
  for:
  - notes
- id: gastoken
  call: '0x9bba00532d2359c00bdb33e4a8116d0f03b6d30a'
  fn: gasToken()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: payGasBill moves WETH
  for:
  - notes
- id: defend
  source: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  file: project:/contracts/failsafe/FailSafeWallet.sol
  line: 94
  has: underlying.safeTransferFrom(protectedAddr, address(this), bal);
  says: defend pulls the protected address's tokens into the wallet
  for:
  - what
  - whose
- id: protected
  call: '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  fn: protectedAddr()(address)
  is: '0xc2ca7c647c7959f14700d8fd5b6219b44ca56930'
  says: the protected address whose tokens the wallet holds
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  is: '994145547'
  says: the wallet holds 994.15 USDC
  for:
  - notes
- id: tx
  tx: '0xf991b8a0299423691f46b746c4d3775d9b9136ade780b15c077962fcf062e5bb'
  to: '0x745b74e7eebcd6c1c4347e26565e4456e16b53cd'
  ok: true
  says: a wrappedWithdraw from the protected address succeeded
  for:
  - evidence-2
- id: signer-in-list
  call: '0x9bba00532d2359c00bdb33e4a8116d0f03b6d30a'
  fn: authzCheck(bytes32,address,bytes32[])(bool)
  args:
  - '0x497d687ff67612da3e55c2baa071236a4f8be0d86ff826ffa6829c7a8a16f3a9'
  - '0x6500968337d6819afd3c31eca4cf0fe9fbcb7dcb'
  - - '0x89ca8f388dcdd47f4e3b008e10171865212fb808a1f52cea92e76b5db1ec39d8'
    - '0xad0beb3ea015e22c2a877176ad3a39e13b068ecab90369683f7658f9c254bbef'
  is: true
  says: the key that signed that withdrawal is in this wallet's list
  for:
  - evidence-2
- id: signer-recovered
  call: '0x9bba00532d2359c00bdb33e4a8116d0f03b6d30a'
  fn: recomputeAndRecoverSigner(address,address,uint256,uint256,uint256,bytes)(address)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xc2ca7c647c7959f14700d8fd5b6219b44ca56930'
  - '2579237613'
  - '19125591'
  - '0'
  - '0x04f6b0b3f70af390b9bccaefc66a2fbfc7a5a4571ee70f0aacafe82fe4684e0c7245c2870c61bcaed9ac016c0872bc523e11e63edcc9b32bd0338c2dd5649c5e1b'
  is: '0x6500968337d6819afd3c31eca4cf0fe9fbcb7dcb'
  says: the withdrawal's signature recovers key 0x6500
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x6500968337d6819afd3c31eca4cf0fe9fbcb7dcb'
  is: 0
  says: the fleet key has never sent a transaction
  for:
  - evidence-2
- id: signer-code
  code: '0x6500968337d6819afd3c31eca4cf0fe9fbcb7dcb'
  is: empty
  says: the fleet key has no code at the block
  for:
  - evidence-2
- id: fleet
  source: '0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165'
  file: project:/contracts/failsafe/FailSafeWallet.sol
  line: 178
  has: signer needs to be aauthorized member of key fleet
  says: the source calls the accepted signers a key fleet
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-745b74e7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-206, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FailSafe wallet; PQ-17, INFORMATIONAL, funds-locked, unfixed: third-party. The user sends the
    withdrawal and FailSafe''s key signs it; only a beacon upgrade replaces the key list. It holds 994.15 USDC.
    The refuter agreed. Reader''s correction: the author''s question on who holds the signing key is answered from
    FailSafe''s paper (it keeps the user''s key in its enclave), so the card is confirmed.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wrappedWithdraw recovers a fleet key and checks it against opsRoot (171-179), pays the sender (185); setRoot is the orchestrator's and runs only at deployment (194-195)."
  claims: "89a8c423b1b07dfbd4e26a18eb89ed3a0970e8b06df38d2b65de48d777444ea7"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: the user loses; only the live admin's upgrade prevents it. The checks were re-read at the card's block."
  claims: "4ac07286108e8e19d05920edef3b80df581b768a69664c31679df6c68b7c3391"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: the user's USDC locks; the live beacon owner can upgrade to replace the key list; checks re-ran at the block."
  claims: "4ac07286108e8e19d05920edef3b80df581b768a69664c31679df6c68b7c3391"
related: []
---

## What happens

This wallet holds tokens moved from a protected address and pays them out when a fleet key in its stored key list signs. Anyone may send that withdrawal; it pays the sender the signature names. If the fleet keys move to real code, the signature stops counting and the tokens stay until an upgrade.

## Evidence

- [wrappedWithdraw](https://etherscan.io/address/0xd88b246bcad6a5b4db4dfab7ac25d92944cd7165#code) recovers the signer with ecrecover and checks it against the stored key list.
- [A withdrawal](https://etherscan.io/tx/0xf991b8a0299423691f46b746c4d3775d9b9136ade780b15c077962fcf062e5bb) was sent by the protected address and signed by a key from the list that has never sent a transaction.

## Reviewer notes

### Mechanism

wrappedWithdraw (FailSafeWallet.sol 149-190) has no caller check. It asks the orchestrator's recomputeAndRecoverSigner (SigUtil.sol 48: ecrecover over token, msg.sender, amount, expiry, count) and requires authzCheck(opsRoot, signer, proof), a Merkle proof of the signer in opsRoot; then it pays msg.sender. opsRoot is written only by setRoot (143-146), callable by owner, the orchestrator proxy 0x9bba. The orchestrator calls a wallet's setRoot only when it deploys the wallet (FailSafeOrchestrator.sol 194-195, 284-285); its own setRoot (93) writes interceptRoot. So the wallet's key list changes only by upgrading the wallet beacon (FailSafeBeacon.update, owner 0xc5e9) or the orchestrator's beacon 0x1c38 (owner 0xc5e9). Guards at the block: opsRoot set, blockSkewDelta 800, withdrawCounter 1: the path is live. The only real withdrawal (block 19,124,793) was sent by the protected address and signed by 0x6500, a key in the list with nonce 0 and no code. The source calls the signers a key fleet (line 178). FailSafe's paper (arXiv 2304.03387v2, section 3) says that the key standing for a user is kept in FailSafe's enclave and key service, so the user, who sends the withdrawal, does not hold it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another exit for the USDC: payGasBill moves only the orchestrator's gasToken, which is WETH, and only to the orchestrator; defend, defendEP and defend721 pull tokens in.
- Ruled out: an orchestrator function that replaces this wallet's opsRoot: none, it calls setRoot only on deployment.
- Ruled out: a fault today: the signature binds the recipient, token, amount, expiry and counter; address 0 from a bad signature is not in the list.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): the user loses; only the live admin's upgrade prevents it.
