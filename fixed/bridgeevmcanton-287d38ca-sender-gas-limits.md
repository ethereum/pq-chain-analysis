---
id: bridgeevmcanton-287d38ca-sender-gas-limits
format: 2
title: Validator votes sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Validators leave less spare gas than the dearer recovery needs; they can raise their limits.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  name: BridgeEvmCanton
  code: verified
  code_url: https://etherscan.io/address/0x5adbf610ec38e8113b87969aa4d698e708d0c5f9#code
  proxy_of: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  copies: 2
  family: a7051d1618cd23e8479e5d1d7504fafe
  upgradeable: 'yes'
value:
  usd: 107
  whose: users
  basis: held
activity:
  txs_90d: 137
impact: liveness
action: Have validators 0xb83a...db0a and 0x19a3...d35c re-estimate submitAttestation gas limits under EIP-8151;
  six sat under 200 above need.
evidence_level: executed
checks:
- id: proxy-gas
  bytecode: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  has: 366000845af4
  says: the proxy delegatecalls its implementation with no fixed gas amount
  for:
  - what
- id: submit
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 458
  - 468
  has: _verifyAttestationSignature(validator, dataHash, signature);
  says: submitAttestation checks the named validator's signature before recording its vote
  for:
  - evidence-1
  - what
- id: verify
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/SignatureVerifier.sol
  lines:
  - 55
  - 56
  has: require(recovered == validator, InvalidAttestationSignature());
  says: the recovered address must be the validator named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover with no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: exec-quorum
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 477
  - 480
  has: release.voteCount >= _quorumThreshold,
  says: executeRelease pays out only when the votes reach the quorum
  for:
  - what
- id: quorum
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: quorumThreshold()(uint256)
  args: []
  is: 2
  says: two votes are needed for a release
  for:
  - what
- id: vals
  call: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  fn: validators()(address[])
  args: []
  is:
  - '0xb83a0c8ff14fdd448da98fd45671c7d33f39db0a'
  - '0x19a301de39ab9b6966035b0f7103c5a2e8bed35c'
  says: the validator set is 0xb83a...db0a and 0x19a3...d35c
  for:
  - action
  - what
- id: v1-code
  code: '0xb83a0c8ff14fdd448da98fd45671c7d33f39db0a'
  is: empty
  says: validator 0xb83a...db0a has no code and sends its own votes
  for:
  - action
- id: v2-code
  code: '0x19a301de39ab9b6966035b0f7103c5a2e8bed35c'
  is: empty
  says: validator 0x19a3...d35c has no code and sends its own votes
  for:
  - action
  - evidence-2
- id: v1-start
  nonce: '0xb83a0c8ff14fdd448da98fd45671c7d33f39db0a'
  is: 0
  at: 26398000
  says: validator 0xb83a...db0a had sent nothing before block 26,398,000
  for:
  - what
- id: v2-start
  nonce: '0x19a301de39ab9b6966035b0f7103c5a2e8bed35c'
  is: 0
  at: 26398000
  says: validator 0x19a3...d35c had sent nothing before block 26,398,000
  for:
  - what
- id: tx1
  tx: '0xd830f6e3c42e775c928d873d435e0ba870caf02786cc222a6f40678488a4ce8f'
  to: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  ok: true
  says: a vote by 0x19a3...d35c, limit 83,028, used 82,119, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0xe273d1d30e9fe334d07756faa583d7697b4dc9210e618f8cc36775d9ff3a4bf7'
  to: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  ok: true
  says: a vote by 0xb83a...db0a, limit 77,786, used 76,898, succeeded
  for:
  - action
  - justification
  - what
- id: tx3
  tx: '0xe40c78963c821c4df649302a7d21a03d7a929f6583b2aed7f9a31ea117b5a938'
  to: '0x287d38ca1d89cd3c435a8279ac9a3528ddeb9131'
  ok: true
  says: the last tight vote found, 2026-11-17, limit 80,264, used 79,366
  for:
  - action
  - what
- id: r-today
  replay: '0xf2f5f0980feb59d7ab0f4725ef1a4adf75dee4354b93a16388384b48cbda994d'
  run: today
  ok: true
  says: a first vote by 0x19a3...d35c replays today with 115,420 gas
  for:
  - evidence-3
  - justification
  - what
- id: r-8151
  replay: '0xf2f5f0980feb59d7ab0f4725ef1a4adf75dee4354b93a16388384b48cbda994d'
  run: eip8151
  ok: true
  says: under EIP-8151 the same vote uses 115,620 gas, 200 more
  for:
  - evidence-3
  - justification
  - what
- id: lock-eth
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  lines:
  - 421
  - 422
  has: _collectSendFee(amount);
  says: ETH sent to Canton stays locked in the bridge
  for:
  - whose
- id: lock-erc20
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  line: 426
  has: _safeTransferFromExact(token, msg.sender, amount);
  says: tokens sent to Canton are pulled from the user into the bridge
  for:
  - whose
- id: pull
  source: '0x5adbf610ec38e8113b87969aa4d698e708d0c5f9'
  file: contracts/BridgeEvmCanton.sol
  line: 836
  has: IERC20(token).safeTransferFrom(from, address(this), amount);
  says: the bridge holds the users' locked tokens
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-287d38ca, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''6 of 22 votes'' is not every vote the bridge has had: transfer 0x2eb19a79... already
    held a vote by neither current validator at block 26,398,165, so a former validator voted before the 22. The
    22 are all votes of the two current validators. Write ''6 of their 22 votes had limits 149-184 above the least
    that passes; …'' (298 characters for What happens). The margins (149-184) and the +200 warm cost re-measure
    exactly; nothing else changes. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BridgeEvmCanton proxy: submitAttestation recovers the sending validator (warm, +200, confirmed by
    replay); 6 of the current validators'' 22 votes had limits 149-184 above the least that passes (both bisected),
    from both validators. LOW PQ-18, liveness, candidate, whose users. Refuter''s ''their 22 votes'' fix applied
    by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

This bridge counts a validator's vote for a release only with its signature, recovered by ecrecover with no fixed gas; both validators must vote. 6 of their 22 votes had limits 149 to 184 above the least that passes; under EIP-8151 recovering the sending validator costs 200 more, so they fail.

## Evidence

- [submitAttestation](https://etherscan.io/address/0x5adbf610ec38e8113b87969aa4d698e708d0c5f9#code) recovers the vote's signature with ecrecover and requires it to be the named validator.
- [This vote](https://etherscan.io/tx/0xd830f6e3c42e775c928d873d435e0ba870caf02786cc222a6f40678488a4ce8f) by 0x19a3...d35c had a limit of 83,028, 149 above the least that passes.
- [Another vote](https://etherscan.io/tx/0xf2f5f0980feb59d7ab0f4725ef1a4adf75dee4354b93a16388384b48cbda994d) by the same validator, replayed under EIP-8151, uses 200 more gas and passes within its wider limit.

## Reviewer notes

### Mechanism

The proxy delegates every call with all but 1/64 of the gas to BridgeEvmCanton 0x5adbf610. submitAttestation (BridgeEvmCanton.sol 458-468) requires the named validator to be in the set (465) and calls _verifyAttestationSignature (SignatureVerifier.sol 49-57): ECDSA.recover (a plain ecrecover, ECDSA.sol 190) must return the named validator. executeRelease pays out once votes reach the quorum, 2 of the 2 validators. In every vote the named validator is the transaction's sender, so the recovered account is warm: EIP-8151 adds 200 gas, one recovery per vote (the replay of 0xf2f5f098 uses 115,620 against 115,420 today). Both validators had nonce 0 at block 26,398,000; from there to the block the proxy emitted 22 AttestationSubmitted, all sent straight to it by the validators (0xb83a 12, 0x19a3 10), 2026-11-12 to 2026-11-17. Margins by eth_call bisect at the block before (same sender, calldata, value 0): the six second votes landing alone need gas used plus about 1/64 kept back by the proxy; least that passes and limit: 0xe273d1d3 77,602/77,786 and 0xfc9c1096 77,566/77,750 (0xb83a, 184 each); 0x1eb80f68 80,130/80,288, 0xe40c7896 80,106/80,264 (158), 0xd830f6e3 82,879/83,028, 0xd0ab7fde 82,855/83,004 (149) (0x19a3). All six fail by eth_call 200 below their limits. The other 16 pass by eth_call 200 below their limits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the proxy and ECDSA.recover forward all but 1/64 of the gas; only the senders' limits are short.
- Ruled out: a cold recovery (3,100 more): every vote names its own sender as validator, so the recovered account is warm; the replay shows 200 more.
- Ruled out: the dossier's replay 0xf2f5f098 passes under EIP-8151: a first vote with 2,083 spare; it is not one of the six tight votes.
- Ruled out: the six votes that landed second in a block with about 37,900 spare: not tight; they pass by eth_call 200 below their limits.
- Ruled out: the validators' migration notice is not this card: a validator whose account takes real code stops voting.
- Ruled out: copies: the study counts 2 addresses on this code; this one holds the family's value.

### Questions

- No EIP-8151 replay exists for the six tight votes (e.g. 0xd830f6e3c42e775c928d873d435e0ba870caf02786cc222a6f40678488a4ce8f): that they fail rests on eth_call margins below 200 and the 200 extra seen in the replay of 0xf2f5f098; that more gas fixes it rests on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
