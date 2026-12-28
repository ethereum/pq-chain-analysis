---
id: ownedupgradeabilityproxy-d1eeb2f3-rotate-signer-before-migrating
format: 2
title: "Sora VAL bridge users' money locks if one peer's account moves to real code"
status: confirmed
severity: HIGH
justification: "If one of three peers takes real code, payouts lock and so does replacing it; only the proxy owner's upgrade helps."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  name: OwnedUpgradeabilityProxy
  project: sora
  code: verified
  code_url: https://etherscan.io/address/0x9ae461e4039f23972bd3dfeb7a67ed58d0130795#code
  proxy_of: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe049aa816412d55100d28c5066bfebe536a8591e'
value:
  usd: 18
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Rotate a peer's key with addPeerByPeer and removePeerByPeer before it moves to real code; the proxy owner can also upgrade."
evidence_level: source
checks:
- id: peer-a
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  fn: "isPeer(address)(bool)"
  args: ["0x6219d0ba6a0bafa69cd2b1b15633a3fd864dd371"]
  is: true
  says: "0x6219…d371 is one of the three peers at the block"
  for: [notes]
- id: peer-a-code
  code: "0x6219d0ba6a0bafa69cd2b1b15633a3fd864dd371"
  is: empty
  says: "and its account has no code"
  for: [notes, justification]
- id: peer-b
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  fn: "isPeer(address)(bool)"
  args: ["0x6c9e8391a0444c739e7e2edd37a2c6e3381b1cbf"]
  is: true
  says: "0x6c9e…1cbf is one of the three peers at the block"
  for: [notes]
- id: peer-b-code
  code: "0x6c9e8391a0444c739e7e2edd37a2c6e3381b1cbf"
  is: empty
  says: "and its account has no code"
  for: [notes, justification]
- id: peer-c
  call: "0xd1eeb2f30016fffd746233ee12c486e7ca8efef1"
  fn: "isPeer(address)(bool)"
  args: ["0xef22d478a53bc8bbe854cef8ba2eb79c49a1a171"]
  is: true
  says: "0xef22…a171 is one of the three peers at the block"
  for: [notes]
- id: peer-c-code
  code: "0xef22d478a53bc8bbe854cef8ba2eb79c49a1a171"
  is: empty
  says: "and its account has no code"
  for: [notes, justification]
- id: recover
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  line: 292
  has: address res = ecrecover(simple_hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: peer
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  line: 266
  has: if (isPeer[recoveredAddress] != true || uniqueAddresses[recoveredAddress] == true) {
  says: only a recovered address that is a stored peer counts
  for:
  - evidence-1
  - justification
  - what
- id: need
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  line: 252
  has: uint needSigs = peersCount - (peersCount - 1) / 3;
  says: the number of peer signatures needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: peers
  call: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  fn: peersCount()(uint256)
  is: '3'
  says: three peers at the block, so all three must sign
  for:
  - evidence-1
  - justification
  - what
- id: nullpeer
  call: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  fn: isPeer(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 'false'
  says: the zero address is not a peer, so an empty recovery does not count
  for:
  - notes
- id: enabled
  storage: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000101'
  says: 'initialized_ and enabled_ are both set: the payout functions are open'
  for:
  - what
- id: withdraw-sig
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  line: 217
  has: keccak256(abi.encodePacked(tokenAddress, amount, to, txHash, from)),
  says: withdraw checks the peers' signatures over the payout that any caller submits
  for:
  - what
- id: withdraw-eth
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  line: 226
  has: to.transfer(amount);
  says: withdraw pays the bridge's ETH to the recipient the peers signed
  for:
  - what
  - whose
- id: withdraw-token
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  line: 231
  has: coin.transfer(to, amount);
  says: withdraw pays out whitelisted tokens
  for:
  - what
- id: mint
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  line: 328
  has: tokenInstance.mintTokens(beneficiary, amount);
  says: mintTokensByPeers mints the bridge's token on the peers' signatures
  for:
  - what
- id: addpeer
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  lines:
  - 129
  - 147
  has: require(checkSignatures(keccak256(abi.encodePacked(newPeerAddress, txHash)),
  says: a peer is added only with the peers' signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removepeer
  source: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  file: Master.sol
  lines:
  - 150
  - 168
  has: keccak256(abi.encodePacked(peerAddress, txHash)),
  says: a peer is removed only with the peers' signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  call: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  fn: implementation()(address)
  is: '0x9ae461e4039f23972bd3dfeb7a67ed58d0130795'
  says: the proxy runs Master at this implementation
  for:
  - evidence-3
  - proxy_of
  - upgradeable
- id: upgrade
  source: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  file: OwnedUpgradeabilityProxy.sol
  line: 70
  has: function upgradeTo(address implementation) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - evidence-3
  - upgradeable
  - what
- id: powner
  call: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  fn: proxyOwner()(address)
  is: '0xe049aa816412d55100d28c5066bfebe536a8591e'
  says: the proxy owner at the block
  for:
  - admin
  - evidence-3
  - upgradeable
  - what
- id: powner-code
  code: '0xe049aa816412d55100d28c5066bfebe536a8591e'
  is: empty
  says: the proxy owner is an account without code
  for:
  - admin
  - upgradeable
- id: token
  call: '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  fn: tokenInstance()(address)
  is: '0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4'
  says: the token this bridge created and mints
  for:
  - project
  - what
- id: tokenname
  call: '0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4'
  fn: name()(string)
  is: Sora Validator Token
  says: the token is Sora's VAL
  for:
  - project
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  is: '10000000000000000'
  says: the bridge holds 0.01 ETH
  for:
  - whose
- id: val
  call: '0xe88f8313e61a97cec1871ee37fbbe2a8bf3ed1e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1eeb2f30016fffd746233ee12c486e7ca8efef1'
  is: '377618802956361240227'
  says: the bridge holds about 377.6 VAL
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1eeb2f3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sora VAL bridge proxy running Master 0x9ae4...0795: mints and payouts need all three peers'' ECDSA
    signatures, which users submit and cannot make a peer vouch: PQ-17 INFORMATIONAL, unfixed third-party; peers
    rotate by their own signatures or the proxy owner (live EOA) upgrades. Refuter recovered the three peers from
    a real mint (block 24,677,619): none has code at the block. Refuter agreed; no correction by the reader.'
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3 peers need all 3 signatures; proxy owner can upgradeTo; HIGH."
  claims: "d2006f195068cbea5762b677959d4c248c093eae280d5e70dcdb481290231eac"
related: []
---

## What happens

This bridge mints Sora's VAL token and pays out ETH or tokens only when all three of its peers sign with ECDSA. If one peer's account takes real code, payouts stop, and so does replacing the peer, which needs the same signatures. Users then wait for the proxy owner's upgrade.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x9ae461e4039f23972bd3dfeb7a67ed58d0130795#code) recovers each signature with ecrecover and counts only peers; with three peers it needs all three.
- [addPeerByPeer and removePeerByPeer](https://etherscan.io/address/0x9ae461e4039f23972bd3dfeb7a67ed58d0130795#code) change the peers only on the same peer signatures.
- The [proxy](https://etherscan.io/address/0xd1eeb2f30016fffd746233ee12c486e7ca8efef1#code) owner can upgrade the code with upgradeTo.

## Reviewer notes

### Mechanism

The address is an OwnedUpgradeabilityProxy whose implementation slot points at Master (0x9ae4...0795). withdraw (lines 201-234) and mintTokensByPeers (lines 306-331) require checkSignatures over the payout fields; submitProof enabled the contract (enabled_ set at the block). checkSignatures (lines 244-280) needs peersCount - (peersCount - 1) / 3 signatures; peersCount is 3, so all three peers. recoverAddress (line 292) calls ecrecover on the eth_sign hash and line 266 skips any recovered address that is not isPeer; isPeer(0) is false, so an empty recovery never counts. Peers change only through addPeerByPeer and removePeerByPeer (lines 129-170), which need the same quorum. Any caller submits withdraw or mintTokensByPeers with signatures the peers gave it, so the payee cannot make a peer's account vouch: a peer with real code makes every payout fail until the peers rotate it (the migrated peer vouching in their own transaction) or the proxy owner, an account without code, upgrades the implementation. owner_ can only add tokens to the whitelist. The three peers are 0x6219…d371, 0x6c9e…1cbf and 0xef22…a171. An update exists, the proxy owner's upgradeTo, and only it prevents the lock: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for peers with code: checkSignatures has none (lines 244-294).
- Ruled out: an empty recovery counting as a peer: isPeer(0x0) is false at the block.
- Ruled out: a fixed gas amount on the recovery: ecrecover is called from Solidity with all gas (line 292); the ETH payout uses transfer to a recipient the peers name, which they can choose.
- Ruled out: a rated signature-rechecked finding: the peers' signatures are a bridge message that users submit, which the owner's ruling of 2026-12-19 files as this notice with unfixed third-party.
- Ruled out: a direct path for the peers or the owner to pay out without signatures: owner_ has only addToken; the proxy owner can only upgrade.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: INFORMATIONAL to HIGH: one peer's migration locks payouts and the peers' own rotation, and only an upgrade frees the money; the open questions are answered (the census's rule on #6055, #6070).
