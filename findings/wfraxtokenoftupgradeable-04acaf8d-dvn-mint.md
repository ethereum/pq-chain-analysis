---
id: wfraxtokenoftupgradeable-04acaf8d-dvn-mint
format: 2
title: "Wrapped Frax can be minted on forgeable LayerZero verifier signatures"
status: confirmed
severity: MEDIUM
justification: "Forged signatures of its five ECDSA verifiers mint WFRAX; the owner can switch verifiers by a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  name: "WFRAXTokenOFTUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x04acaf8d2865c0714f79da09645c13fd2888977f#code
  proxy_of: "0x7d412dfc7eef6b04d0af258830b203f05598a5a8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x223a681fc5c5522c85c96157c0efa18cd6c5405c"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close the route to Fraxtal before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: source
checks:
- id: credit
  source: "0x7d412dfc7eef6b04d0af258830b203f05598a5a8"
  file: "contracts/WFRAXTokenOFTUpgradeable.sol"
  line: 129
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints WFRAX"
  for:
  - what
  - evidence-1
- id: rate-line
  source: "0x7d412dfc7eef6b04d0af258830b203f05598a5a8"
  file: "contracts/WFRAXTokenOFTUpgradeable.sol"
  line: 128
  has: "_consumeInboundRateLimit(_srcEid, _amountLD);"
  says: "the only cap on a delivered mint is the inbound rate limit"
  for:
  - what
  - notes
- id: rate
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  fn: "inboundRateLimitAvailable(uint32)(uint256)"
  args: [30255]
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: "no inbound limit is set for Fraxtal"
  for:
  - what
  - evidence-1
  - notes
- id: self-token
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  fn: "token()(address)"
  is: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  says: "the application is the token itself, so it mints rather than releasing an escrow"
  for:
  - what
- id: supply
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  fn: "totalSupply()(uint256)"
  is: 15555342973845000000000000
  says: "15,555,343 WFRAX are in supply"
  for:
  - notes
- id: peer
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  fn: "peers(uint32)(bytes32)"
  args: [30255]
  is: "0x000000000000000000000000d86fbbd0c8715d2c1f40e451e5c3514e65e7576a"
  says: "a peer is set for Fraxtal, so deliveries from it are accepted"
  for:
  - what
  - notes
- id: received
  logs: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  topic: "0xefed6d3500546b29533b128a29e3a94d70788727f0507505ac12eaf2e578fd9c"
  from: 26723001
  min: 1
  says: "OFTReceived events in the 10,000 blocks to the block show the mint path in use"
  for:
  - notes
- id: lib
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x04acaf8d2865c0714f79da09645c13fd2888977f", 30255]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the receive library for Fraxtal is ReceiveUln302"
  for:
  - evidence-2
  - notes
- id: config
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000004acaf8d2865c0714f79da09645c13fd2888977f000000000000000000000000000000000000000000000000000000000000762f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "the ULN config for Fraxtal needs 5 confirmations and 5 required DVNs, no optional ones"
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  fn: "owner()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the owner, who sets the rate limits and peers"
  for:
  - justification
  - action
  - evidence-3
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x04acaf8d2865c0714f79da09645c13fd2888977f"]
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "the same Safe is the endpoint delegate that sets the receive config"
  for:
  - what
  - justification
  - action
  - evidence-3
- id: safe-threshold
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that needs 3 signatures"
  for:
  - what
  - evidence-3
  - notes
- id: safe-owners
  call: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  fn: "getOwners()(address[])"
  is: ["0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2", "0xcbc616d595d38483e6adc45c7e426f44bf230928", "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e", "0xc8de9f45601da8c76158b8caf3e56e8a037f2228", "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"]
  says: "of 5 owners"
  for:
  - what
  - evidence-3
  - notes
- id: owner-1-eoa
  code: "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - notes
- id: owner-2-eoa
  code: "0xcbc616d595d38483e6adc45c7e426f44bf230928"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - notes
- id: owner-3-eoa
  code: "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - notes
- id: owner-4-eoa
  code: "0xc8de9f45601da8c76158b8caf3e56e8a037f2228"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - notes
- id: owner-5-eoa
  code: "0x6e74053a3798e0fc9a9775f7995316b27f21c4d2"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - notes
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the contract on Fraxtal locks 19.1 million WFRAX and pays it out on a genuine message from here"
  for: [what, action, notes]
- id: route-owner
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  fn: "owner()(address)"
  is: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000762f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  is: "0x"
  says: "called by that account, it clears the route to Fraxtal"
  for: [action, notes]
- id: route-close-other
  call: "0x04acaf8d2865c0714f79da09645c13fd2888977f"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000762f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0x7d412dfc7eef6b04d0af258830b203f05598a5a8"
  file: "node_modules/@fraxfinance/layerzero-v2-upgradeable/oapp/contracts/oapp/OAppCoreUpgradeable.sol"
  line: 90
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000004acaf8d2865c0714f79da09645c13fd2888977f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000762f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb1748c79709f4ba2dd82834b8c82d4a505003f27"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000004acaf8d2865c0714f79da09645c13fd2888977f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000762f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-owner-1
  code: "0x6933bcc3e96f1c4d2cb73cb391d854b18ab7a4f2"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0xcbc616d595d38483e6adc45c7e426f44bf230928"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0x17e06ce6914e3969f7bd37d8b2a563890ca1c96e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-38654142
  call: "0x38654142f5e672ae86a1b21523aafc765e6a1e08"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint on delivery is capped only by an unlimited Fraxtal inbound limit; the ULN config needs 5 required DVNs and no optional ones; a 3-of-5 Safe can switch them: MEDIUM, nothing to switch to."
  claims: "8a2ba62f5a2cfef5620816601cbe0652764590646033b6b8b8eea1428fcbf048"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only route is Fraxtal: 5 required verifiers, quorums 2+2+2+1+1 = 8 keys; owner Safe 3 of 5 (plain, exposed, no module or guard) switches first. setPeer(0) by owner works; others revert."
  claims: "cfd803c42736dff881abfda81b5ebc24b7e8240fc3bc36112b638223c5370034"
related: []
---

## What happens

WFRAX is a LayerZero token, minted on transfers from Fraxtal. One counts once five verifiers sign it with ECDSA keys. With eight keys, or three of the Safe that can first switch the verifiers, a quantum attacker mints at will, sends WFRAX home, and takes the 19.1 million locked there.

## Evidence

- Its [verified source](https://etherscan.io/address/0x7d412dfc7eef6b04d0af258830b203f05598a5a8#code) mints on delivery, capped only by an inbound rate limit (line 128) that is unlimited for Fraxtal.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) accepts a message from Fraxtal once all 5 required verifiers approve it.
- Its [owner](https://etherscan.io/address/0xb1748c79709f4ba2dd82834b8c82d4a505003f27), a Safe that needs 3 of 5, sets the verifiers and the rate limits.

## Reviewer notes

### Mechanism

The proxy delegates to WFRAXTokenOFTUpgradeable 0x7d412dfc. _credit (lines 123-131) consumes the inbound rate limit for the source endpoint, then mints. For Fraxtal (eid 30255) the peer is set and inboundRateLimitAvailable returns the maximum, so a mint has no cap. ReceiveUln302 commits a packet once DVNs 0x38027580, 0x38654142, 0x589dedbd, 0xa4fe5a5b and 0xa59ba433 have all verified it, with 5 confirmations; each has a card of its own for its ECDSA signers. The owner Safe 0xb1748c79 (3 of 5, owners with no code) is also the endpoint delegate: it can set other verifiers, set an inbound limit or clear the peer. Rated MEDIUM (exposure rubric, step 3, a setting with nothing to switch to): the fix is a setting once a post-quantum verifier exists. A forger could also take over the owner Safe with 3 keys.

### Checks

- eth_getCode at block 26,733,000: 1,945 bytes
- EIP-1967 implementation slot at block 26,733,000: 0x7d412dfc7eef6b04d0af258830b203f05598a5a8
- EIP-1967 admin slot at block 26,733,000: 0x223a681fc5c5522c85c96157c0efa18cd6c5405c
- Sourcify for 0x04acaf8d2865c0714f79da09645c13fd2888977f: verified, name TransparentUpgradeableProxy
- Sourcify for 0x7d412dfc7eef6b04d0af258830b203f05598a5a8: verified, name WFRAXTokenOFTUpgradeable
- value at block 26,733,000: 0.00 ETH + 0 priced tokens = $0
- WFRAX has no approved price, so value.usd is 0. Supply: 15,555,343 WFRAX.
- OFTReceived events from Fraxtal in blocks 26,088,000 to the block: 624. The Solana peer (eid 30168) was set and cleared at block 26,142,317; only Fraxtal is a live route seen in PeerSet events.
- deployer 0x0990be6db8c785fbbf9ded8baec612a10cae814b; found among the creations of a bridge card's deployer (#6288). An earlier review of this address under the signed-shortcut pattern removed it; it did not judge the LayerZero route.
- Ruled out: a delivery that passes without every required verifier.
- Where forged WFRAX can go: the contract on Fraxtal locks 19.1 million WFRAX and pays them out when WFRAX is sent home (home-lock, run on 2 January 2027). That message is genuine, so it needs no further key.
- What it is worth: about $5.0 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $0.9 million. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the route: 0xb1748c79 can clear it in one call (route-owner, route-close). Honest WFRAX can't go home either until it is reopened.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000.
- 2026-12-29: judgment written for #6288; proposed MEDIUM.
- 2027-01-02: names the WFRAX locked on Fraxtal that forged WFRAX takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
