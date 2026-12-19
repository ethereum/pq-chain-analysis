---
id: bridgemintertimelock-46b0ef86-sender-gas-limits
format: 2
title: Bridge calls to this dormant timelock run out of gas once it mints again
status: candidate
severity: LOW
justification: Tight limits set before activation run out of gas; the timelock is dormant now but the token's owner
  can set it back.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  name: BridgeMinterTimeLock
  code: verified
  code_url: https://etherscan.io/address/0x46b0ef8603fda297f16dc80742af4796dd747fa5#code
  copies: 6
  family: 4e1d6ba204b08c3a231d07c224161c29
  upgradeable: 'no'
  admin: '0xfebc542a0705bd51d82be9458d9c24fd27605bed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 198
impact: liveness
action: Re-estimate bridge gas limits under EIP-8151 before re-enabling this timelock as the token's issuer.
evidence_level: source
checks:
- id: bridge-sigs
  source: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 118
  - 119
  has: checkEncoding(approvedMessage, messageHash, hashToVerify, approver)
  says: bridge checks the approver's and the notary's signatures before it mints
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  line: 176
  has: address signer = ecrecover(hash, v, r, s);
  says: each signature is recovered with a plain ecrecover, no gas amount in code
  for:
  - evidence-1
  - what
- id: mint
  source: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  line: 122
  has: ERC20(tokenAddress).mint(sender, bridgedAmount);
  says: the bridged amount is minted to the address named in the call
  for:
  - evidence-1
  - what
- id: approver
  call: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  fn: approver()(address)
  is: '0x6f8d8a8af3754917e3791ad9225e5594e9a573b0'
  says: the approver key the code checks is set at the block
  for:
  - what
- id: notary
  call: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  fn: notary()(address)
  is: '0x6ca0e2383862478beec26e62c636caf731db9e99'
  says: the notary key the code checks is set at the block
  for:
  - what
- id: approver-eoa
  code: '0x6f8d8a8af3754917e3791ad9225e5594e9a573b0'
  is: empty
  says: the approver is an account without code, so its recovery still returns it
  for:
  - what
- id: notary-eoa
  code: '0x6ca0e2383862478beec26e62c636caf731db9e99'
  is: empty
  says: the notary is an account without code, so its recovery still returns it
  for:
  - what
- id: token
  call: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  fn: tokenAddress()(address)
  is: '0x19640000000ba88d36206beb10d0e86011c8d08c'
  says: the token it mints on is 0x1964...00d08c
  for:
  - what
- id: issuer
  storage: '0x19640000000ba88d36206beb10d0e86011c8d08c'
  slot: 2
  is: '0x000000000000000000000012b0b0e5717d7f87df3ab87e1b7819b96fe7b729c1'
  says: the token's issuer is 0xb0b0...29c1 (decimals 18), not this timelock
  for:
  - what
- id: token-owner
  storage: '0x19640000000ba88d36206beb10d0e86011c8d08c'
  slot: 0
  is: '0x00000000000000000000000050e4a510aa435fad86f425ea44077235b18e96c8'
  says: the token's owner, which alone may call setIssuer, is 0x50E4...96C8
  for:
  - notes
- id: safe
  call: '0x50e4a510aa435fad86f425ea44077235b18e96c8'
  fn: getThreshold()(uint256)
  is: 2
  says: the token's owner is a live Safe with threshold 2
  for:
  - notes
- id: set-issuer
  source: '0x19640000000ba88d36206beb10d0e86011c8d08c'
  file: Token.sol
  lines:
  - 92
  - 94
  has: function setIssuer(address newIssuer) external only(owner)
  says: the token's owner can set this timelock back as issuer
  for:
  - action
  - justification
- id: mint-reverts
  call: '0x19640000000ba88d36206beb10d0e86011c8d08c'
  from: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  data: '0x40c10f19000000000000000000000000eef6efe0c6481541d2e657ebf4da578d1c282e620000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: 'a mint from this timelock reverts at the block: it is no longer the token''s issuer'
  for:
  - action
  - what
- id: mint-then
  call: '0x19640000000ba88d36206beb10d0e86011c8d08c'
  from: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  at: 26127174
  data: '0x40c10f19000000000000000000000000eef6efe0c6481541d2e657ebf4da578d1c282e620000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the same mint from this timelock passed in the block of its last bridge call
  for:
  - notes
- id: copy-live
  call: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  from: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  data: '0x40c10f19000000000000000000000000eef6efe0c6481541d2e657ebf4da578d1c282e620000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the copy 0xfde0...1314 is still its own token's issuer and can mint at the block
  for:
  - notes
- id: tx-bridge
  tx: '0x0e3cf91078cda32ec3aea9f754900e41ab44e76dbf7ec32bf3fe6bcb6252a852'
  to: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  ok: true
  says: a real bridge call sent straight to this address succeeded
  for:
  - evidence-2
  - justification
  - what
- id: tx-bridge2
  tx: '0x2efce3ef2a911a8d647141414e0fdbe73879c6c054d5eaa4176184f30d830b1b'
  to: '0x46b0ef8603fda297f16dc80742af4796dd747fa5'
  ok: true
  says: a second real bridge call sent straight to this address succeeded
  for:
  - justification
  - what
- id: r-today
  replay: '0x941486a3ef00ca5525d0a4b75beff01949e8b83b31b2bcaf79e7c30b06f774f0'
  run: today
  ok: true
  says: the study's replay of the copy's bridge call reproduces its receipt today
  for:
  - notes
- id: r-8151
  replay: '0x941486a3ef00ca5525d0a4b75beff01949e8b83b31b2bcaf79e7c30b06f774f0'
  run: eip8151
  ok: false
  says: under EIP-8151 that bridge call fails at the same limit
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes a cold successful recovery cost 3,100 gas more, 200 more warm
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-46b0ef86, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BridgeMinterTimeLock (GROW), verified. Two real bridge calls are sent with 135 and 748 gas of margin
    (limits 107,563 and 91,072; least that passes 107,428 and 90,324 by eth_call bisect), under the 6,200 two cold
    recoveries add under EIP-8151, so they run out of gas as sent. Dormant, not closed: the token''s issuer moved
    to 0xb0b0e571 at block 26,127,929 and a mint from this timelock reverts today, but the token''s owner, a 2-of-3
    Safe at 0x50e4, can call setIssuer back. The dossier''s only replay calls the copy 0xfde0ba8e, not this address;
    the copy''s card and this one rest on the same 6,882 bytes and the same limits. PQ-18, LOW, candidate: no replay
    of this address''s own call 0x0e3cf910 and no eip8151_more_gas run, so the margins are an eth_call bisect, not
    a card check. Refuter re-ran the bisects and agreed.'
- who: "reader-62"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified timelock: two real bridge calls carry 135 and 748 gas of margin (limits 107,563 and 91,072; least that passes 107,428 and 90,324) against the 6,200 two cold recoveries add, so they fail as sent; dormant because the token's issuer moved, and the token's owner Safe can set it back. LOW PQ-18, candidate."
  claims: "7359bc0149c0aebf5e6e02f23bbc03ee737ab58e43d39bd0deeb70247ee080a1"
- who: "skylenet:T-01a2610a-6145-744e-8049-cb395887034f, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The corrected card claims only what its checks show: bridge recovers the approver's and notary's signatures with a plain ecrecover given all gas (lines 118-119, 176) and mints at line 122; the token's issuer is another contract at the block, so a mint from here reverts, while the token's owner (2-of-3 Safe 0x50E4) can call setIssuer and reopen it; the cited call to this address set a 107,563 limit, and its two recoveries are what that limit has to cover under the change. The eth_call bisect margins and the copy's replay no longer appear in What happens or Evidence, so no displayed claim rests on a read nobody can re-run, and the open question keeps it a candidate."
  claims: "70e67e487aebc01a35f405262500fbed2320067db2a4447c9f7c8a6a9e1bae55"
related: []
---

## What happens

This timelock mints a bridged amount once its approver and notary sign, recovering each with ecrecover. The token's issuer is another contract now, so a bridge call reverts at the mint. If it mints again, each call costs 6,200 gas more, and the limits its callers set were chosen before the change.

## Evidence

- [bridge](https://etherscan.io/address/0x46b0ef8603fda297f16dc80742af4796dd747fa5#code) recovers the approver's and the notary's signatures with ecrecover, each given all the gas left, then mints to the address named in the call.
- [A bridge call](https://etherscan.io/tx/0x0e3cf91078cda32ec3aea9f754900e41ab44e76dbf7ec32bf3fe6bcb6252a852) sent to this address set a 107,563 limit, and its two recoveries are what the limit has to cover.

## Reviewer notes

### Mechanism

bridge (BridgeMinterTimeLock.sol 109-126) takes a sender, an amount, a nonce, a message hash and two signatures; checkEncoding (129-136) compares the recovered address with the immutable approver (line 118) and notary (line 119), and tryRecover (165-182) calls ecrecover with no gas amount set (line 176), then it mints on tokenAddress (line 122). Both signers are accounts without code at the block (0x6F8D...73B0, 0x6Ca0...e99), so each recovery still succeeds and costs 3,100 more, cold: 0x0e3cf910 has an empty access list and touches neither before its recovery. The token 0x1964...00d08c has issuer 0xb0b0...29c1 (slot 2) from block 26,127,929 and owner the 2-of-3 Safe 0x50E4...96C8, so a mint from this timelock reverts at the block, while the same mint from the copy 0xfde0...1314 on its own token passes. setIssuer is only(owner) (Token.sol 92-94). Its last two bridge calls, 0x2efce3ef (limit 91,072) and 0x0e3cf910 (limit 107,563), pass with a least of 90,324 and 107,428 gas by eth_call bisect at the block before, same calldata and sender: 748 and 135 to spare. The study's replay 0x941486a3 calls the copy at the same limit and the same least; it reproduces its receipt today and fails under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a gas amount fixed in the code (fixed-gas-recovery): line 176 is a plain ecrecover with no gas amount, and the least that passes for 0x0e3cf910 (107,428) sits below its 107,563 limit, so the sender's limit decides.
- Ruled out: a signer with code asked through ERC-1271: the source has no isValidSignature, and the approver and the notary are accounts without code at the block.
- Ruled out: a closed path: the token's owner, the 2-of-3 Safe 0x50E4...96C8, can call setIssuer, which is only(owner), and set this timelock back; nothing is renounced.
- Ruled out: another code at this address: it runs the verified BridgeMinterTimeLock (0x87334efc...); the replay calls the copy 0xfde0...1314 (0x7e46774d..., the same source, other immutables), which still mints and still takes bridge calls. This card is this address's own.
- Ruled out: a bundled step checking the same signer: 0x941486a3 calls the copy's bridge directly (selector 0x9e07f0db) and its receipt logs only the token's mint and Bridged.
- Ruled out: the old card's transaction 0xe1ec8abc... (block 26,395,437) goes to the copy 0xfde0...1314, not to this address.
- Ruled out: the approver's and notary's migration notice (fixed keys): a separate card, not folded here.

### Questions

- No replay of a call to this address under EIP-8151 or with 300,000 more gas is in the record: the study replayed the copy 0xfde0...1314, whose call has the same limit and least passing gas. Such a replay would show the failure here and that more gas carries it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
