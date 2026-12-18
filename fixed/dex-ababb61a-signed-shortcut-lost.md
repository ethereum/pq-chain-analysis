---
id: dex-ababb61a-signed-shortcut-lost
format: 2
title: Dex relayers whose accounts take real code lose signed instant withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a relayer moves to real code; it can still pay users out at once by a direct adminWithdraw.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  name: Dex
  code: verified
  code_url: https://etherscan.io/address/0xababb61a9f837aad53ed4320221737fc6e9dc84b#code
  copies: 2
  family: 2fb6b4271381111f7265fa62888a1ec5
  upgradeable: 'no'
  admin: '0x8b5b2063086c040de7d90d2205bab5cb8f691ef1'
value:
  usd: 592
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have relayers send instant withdrawals with adminWithdraw instead of signing them, before moving a relayer's
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  line: 488
  has: '!= relayer) {'
  says: authorizedWithdraw reverts unless the ECDSA-recovered address is the named relayer
  for:
  - evidence-1
  - justification
  - what
- id: relayerset
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  line: 478
  has: require(_relayers[relayer] == true,ONLY_RELAYER);
  says: the named relayer must be in the stored relayer set
  for:
  - evidence-1
  - what
- id: setrelayer
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  lines:
  - 287
  - 288
  has: function setRelayer(address relayer, bool isRelayer) public onlyOwner {
  says: the owner adds or removes a relayer
  for:
  - evidence-1
  - what
- id: owner
  call: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  fn: owner()(address)
  is: '0x8b5b2063086c040de7d90d2205bab5cb8f691ef1'
  says: the owner that can call setRelayer
  for:
  - evidence-1
- id: ownereoa
  nonce: '0x8b5b2063086c040de7d90d2205bab5cb8f691ef1'
  is: 5
  says: the owner is an account that has sent transactions
  for:
  - notes
- id: relayer
  call: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  fn: isRelayer(address)(bool)
  args:
  - '0x8bd7cbf8026ebd9c212f1d0dd24fae747032bff2'
  is: true
  says: a relayer is registered at the block
  for:
  - notes
- id: relayercode
  code: '0x8bd7cbf8026ebd9c212f1d0dd24fae747032bff2'
  is: empty
  says: that relayer's account has no code
  for:
  - notes
- id: apply
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  lines:
  - 399
  - 400
  has: _withdrawalApplication[msg.sender] = block.timestamp;
  says: any user can file a withdrawal application by a direct call
  for:
  - what
- id: approved
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  lines:
  - 263
  - 264
  has: block.timestamp - _withdrawalApplicationPeriod > _withdrawalApplication[msg.sender]
  says: withdraw and withdrawAll open once the application period has passed
  for:
  - what
- id: period
  call: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  fn: _withdrawalApplicationPeriod()(uint256)
  is: '864000'
  says: the application period is 864,000 seconds, 10 days
  for:
  - what
- id: credit
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  line: 391
  has: _balances[token][user] = _balances[token][user].add(amount);
  says: deposits are credited to the depositing user's balance
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  is: '327940000000000000'
  says: the contract holds 0.32794 ETH
  for:
  - whose
- id: r-onlyrelayer
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  line: 249
  has: if (msg.sender != owner && !_relayers[msg.sender]) revert(ONLY_RELAYER);
  says: relayer-only functions check the caller, not a signature
  for:
  - action
  - justification
  - what
- id: r-adminwithdraw
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  lines:
  - 498
  - 501
  has: bytes32 hash = ecrecoverWithdraw(from,to,token,amount,nonce,v,rs,feeToken,feeWithdrawal,timestamp,signType);
  says: adminWithdraw, sent by a relayer, checks only the user's signature
  for:
  - action
  - justification
  - what
- id: r-adminwithdraw-pays
  source: '0xababb61a9f837aad53ed4320221737fc6e9dc84b'
  file: Dex.sol
  line: 509
  has: _transfer(from,to,token,amount,feeToken,feeWithdrawal,false);
  says: adminWithdraw pays out to an outside address in the same call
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
- who: r-ababb61a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''instant withdrawals stop'' is too broad: only relayer-signed authorizedWithdraw stops;
    the relayer''s own adminWithdraw (onlyRelayer, msg.sender) still pays out at once, and other relayers still
    sign. Say ''Dex''s relayer-signed withdrawals stop if that relayer''s account takes real code''.; what-2: ''A
    relayer whose account takes real code no longer counts'' is false as written: it still counts as a caller (adminWithdraw,
    adminTransfer, tradeOrder); say that its signatures for authorizedWithdra (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Dex: authorizedWithdraw pays a user at once only when the ECDSA recovery equals a registered relayer.
    The author and refuter had it as PQ-17; the refuter objected that the title and second sentence overstated it,
    since a relayer with real code still calls the onlyRelayer functions. A model check then rejected the PQ-17
    card: that relayer can still pay a user out at once by sending adminWithdraw itself (msg.sender check, on the
    user''s signature), the same act by a direct call. The reader moved it to PQ-19 (patterns.md rule 3), INFORMATIONAL,
    re-rated from the old LOW, and rewrote the title, What happens, justification, action and notes with the refuter''s
    checks. adminWithdraw, adminTransfer and tradeOrder recover the user''s own signature: a second issue, left
    for a row of its own.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorizedWithdraw needs a stored relayer's ECDSA signature (Dex.sol:478,488); onlyRelayer checks msg.sender (249), so the relayer still pays out at once via adminWithdraw (498-509)"
  claims: "687dc4e24ae109528db18324eda5500970d5e05f112dc2290b22c7d13488bac5"
related: []
---

## What happens

Dex pays a user out at once when a registered relayer signs the withdrawal with ECDSA; the owner sets relayers. If a relayer's account takes real code, its signatures stop counting; it can still pay a user out at once by sending adminWithdraw itself. Users can also exit after a 10-day notice.

## Evidence

- [authorizedWithdraw](https://etherscan.io/address/0xababb61a9f837aad53ed4320221737fc6e9dc84b#code) requires a stored relayer's ECDSA signature; the owner sets relayers with setRelayer.

## Reviewer notes

### Mechanism

authorizedWithdraw (lines 473-494) requires that the named relayer is in _relayers (line 478), recovers the eth_sign hash of (sender, to, token, amount, nonce, expiry) and reverts unless it equals that relayer (line 488), then pays the sender's balance out. setRelayer (lines 287-289, onlyOwner) writes _relayers. Under EIP-8151 a relayer account with real code recovers nothing, so its authorisations fail. onlyRelayer (line 249) checks msg.sender, so that relayer still sends adminWithdraw (lines 498-510), which pays a user out at once on the user's own signature: the same act by a direct call (patterns.md rule 3, PQ-19). The owner can also register another key. The direct exit stays: submitWithdrawApplication, then withdraw or withdrawAll once _withdrawalApplicationPeriod (864,000 s at the block) has passed. Ownership moves only by transferOwnership from the owner (msg.sender check, no signature).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for relayers: authorizedWithdraw compares ecrecover's result with the relayer only (line 488).
- Ruled out: an unset key: 0x8bd7cbf8026ebd9c212f1d0dd24fae747032bff2 is a registered relayer at the block and has no code; the owner 0x8b5b2063086c040de7d90d2205bab5cb8f691ef1 has no code and nonce 5.
- Ruled out: a fixed gas amount: the recoveries are Solidity ecrecover calls (pragma >=0.5) and the scanner found no constant gas for this code.
- Ruled out: user-signed paths beside it, separate issues for the reader: adminWithdraw and adminTransfer (relayer-sent, recover the named user, lines 791-810) and tradeOrder (recovers each order's user, lines 768-785); a user keeps the direct withdrawal after the notice, but internal transfers and trades have no direct path.
- Ruled out: dormancy: the study saw no call in the 90 days to the block and its recoveries ran from block 7,957,399 to 8,431,316; no state check covers the span, so the card does not call it dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
