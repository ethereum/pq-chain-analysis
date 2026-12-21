---
id: gnosissafe-02479bfc-sender-gas-limits
format: 2
title: Safe 1.2.0 transactions with gas limits estimated before EIP-8151 can revert
status: candidate
severity: LOW
justification: Transactions sent with a tight limit estimated before activation revert; a new estimate carries the
  cost.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0x6851d6fdfafd08c0295c392436245e5bc78b0185#code
  proxy_of: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  copies: 749
  family: f15632f51822929a9fbf0492ef338d70
value:
  usd: 344271
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Re-estimate execTransaction gas limits after EIP-8151 activates; limits estimated before it can fall short.
evidence_level: executed
checks:
- id: own-tx
  tx: '0xbc7b632342ac2b46812f21750e5c523fc20d7a1df67de2a01670d1c48f015743'
  to: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  ok: true
  says: this Safe's latest traced transaction is sent to it and succeeded
  for:
  - notes
- id: own-tx2
  tx: '0x81e4592e958ba754dcc18314acc4ec3d0f46d3e4ec1358e3418bdb3159ae342f'
  to: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  ok: true
  says: a second traced execTransaction of this Safe succeeded
  for:
  - notes
- id: copy-tx
  tx: '0x3c2cd1ec2ba214421015efd3f17840bf713e938d10b16acecebe8b9201b88f3c'
  to: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  ok: true
  says: the replayed transaction is sent to another Safe of this family and succeeded
  for:
  - evidence-2
  - justification
  - what
- id: copy-today
  replay: '0x3c2cd1ec2ba214421015efd3f17840bf713e938d10b16acecebe8b9201b88f3c'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-2
  - justification
  - what
- id: copy-8151
  replay: '0x3c2cd1ec2ba214421015efd3f17840bf713e938d10b16acecebe8b9201b88f3c'
  run: eip8151
  ok: false
  says: under EIP-8151 as sent, the transaction reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: copy-slot0
  storage: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000006851d6fdfafd08c0295c392436245e5bc78b0185'
  says: that other Safe runs the same singleton
  for:
  - evidence-2
  - what
- id: copy-threshold
  call: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the other Safe needs two owner signatures
  for:
  - notes
- id: copy-sender
  call: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  fn: isOwner(address)(bool)
  args:
  - '0x3f75779dc663941b9006278758f12b8348c63aa4'
  is: 'true'
  says: the replayed transaction's sender is an owner of the other Safe
  for:
  - notes
- id: copy-signer
  call: '0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0'
  fn: isOwner(address)(bool)
  args:
  - '0xa76903ab62cf4c034a60116f3455f48f76a7b22a'
  is: 'true'
  says: the recovered signer is an owner of the other Safe
  for:
  - notes
- id: copy-signer-eoa
  code: '0xa76903ab62cf4c034a60116f3455f48f76a7b22a'
  is: empty
  says: the recovered signer has no code
  for:
  - notes
- id: copy-sender-nonce
  nonce: '0x3f75779dc663941b9006278758f12b8348c63aa4'
  is: 2
  says: the sender has nonce 2 at the block
  for:
  - notes
- id: version
  call: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  fn: VERSION()(string)
  args: []
  is: 1.2.0
  says: this Safe runs Safe 1.2.0
  for:
  - notes
- id: threshold
  call: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  fn: getThreshold()(uint256)
  args: []
  is: '3'
  says: three owner signatures are required
  for:
  - what
  - whose
- id: owners
  call: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x52560053B2669C8579c7514b15CEE469969d8be2'
  - '0xa6e8772af29b29B9202a073f8E36f447689BEef6'
  - '0x46A6f15B5a5Cd0f1c93f87c4af0a0586fC9d07e8'
  - '0x7d7935EDd4b6cDB5f34B0E1cCEAF85a3C4A11254'
  - '0xe885814daF2c5A9F6Ade1cA08ECae793469e470E'
  - '0x93BC131E07c6a373601490B7CB50ec4237D99df1'
  - '0xbFc85Ba39fE772C75efEA0eb90a850F09A581cb6'
  says: the Safe has seven owners
  for:
  - what
  - whose
- id: sender1
  call: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  fn: isOwner(address)(bool)
  args:
  - '0x46a6f15b5a5cd0f1c93f87c4af0a0586fc9d07e8'
  is: 'true'
  says: the sender of 0xbc7b6323 is an owner
  for:
  - whose
- id: sender2
  call: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  fn: isOwner(address)(bool)
  args:
  - '0x52560053b2669c8579c7514b15cee469969d8be2'
  is: 'true'
  says: the sender of 0x81e4592e is an owner
  for:
  - whose
- id: delegate
  source: '0x02479bfc7dce53a02e26fe7baea45a0852cb0909'
  file: Proxy.sol
  line: 35
  has: let success := delegatecall(gas, masterCopy, 0, calldatasize(), 0, 0)
  says: the proxy delegates with all gas
  for:
  - action
  - what
- id: check-sigs
  source: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  file: gnosis-safe/contracts/GnosisSafe.sol
  line: 141
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owner signatures before the gas check
  for:
  - evidence-1
- id: approved
  source: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  file: gnosis-safe/contracts/GnosisSafe.sol
  line: 245
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "Hash has not been approved");
  says: an approved-hash signature counts when its owner is the sender
  for:
  - notes
- id: ecrecover
  source: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  file: gnosis-safe/contracts/GnosisSafe.sol
  line: 255
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: 'owner signatures are recovered with Solidity''s ecrecover, which forwards all gas: no gas amount fixed
    in the code'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-match
  source: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  file: gnosis-safe/contracts/GnosisSafe.sol
  line: 258
  has: currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
  says: the recovered address must be an owner
  for:
  - notes
- id: gas-require
  source: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  file: gnosis-safe/contracts/GnosisSafe.sol
  line: 145
  has: require(gasleft() >= (safeTxGas * 64 / 63).max(safeTxGas + 2500) + 500, "Not enough gas to execute safe transaction");
  says: after the signature check, the gas left must cover the signed safeTxGas; the sender's limit sets it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inner-gas
  source: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  file: gnosis-safe/contracts/GnosisSafe.sol
  line: 151
  has: 'success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);'
  says: with gasPrice 0 the inner call gets the gas left minus 2,500
  for:
  - notes
- id: no-revert
  source: '0x6851d6fdfafd08c0295c392436245e5bc78b0185'
  file: gnosis-safe/contracts/GnosisSafe.sol
  line: 159
  has: else emit ExecutionFailure(txHash, payment);
  says: a failed inner call emits ExecutionFailure instead of reverting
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
- who: r-02479bfc, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''transactions sent with tight gas limits before EIP-8151 revert'' literally says transactions
    sent before activation revert, which is false (they succeed today). It should read e.g. ''Safe 1.2.0 transactions
    with gas limits estimated before EIP-8151 can revert''. Everything else holds: the failing check is line 145
    (eth_call at the pinned state with the copy''s nonce restored reverts with ''Not enough gas to execute safe
    transaction'' at 3,100 less gas), and this Safe''s own latest transaction 0 (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: GnosisSafe 1.2.0 proxy (singleton 0x6851...0185; 3 of 7 owners; owners'' $344k). This row carries
    the card for the 749-Safe family (Safes get no per-copy rows). LOW PQ-18, impact liveness, candidate: the copy
    0x7ef0...02b0''s execTransaction 0x3c2c...8f3c (limit 247,735, safeTxGas 184,795) reverts under EIP-8151 at
    this code''s own line-145 check (gasleft must cover safeTxGas), not the signature check; the refuter reproduced
    it (passes at the sent limit, reverts 3,100 lower) and showed this Safe''s own latest transaction 0xbc7b...5743
    fails the same way 6,200 lower. Senders estimate per transaction, so the card covers limits estimated before
    activation. Reader''s ruling given to the author: a copy''s replay is evidence for the family card. The old
    card cited the copy''s transaction as this address''s own; noted in ruled_out. Refuter objected only to the
    title (''sent ... before EIP-8151 revert''); the reader changed it to ''with gas limits estimated before EIP-8151
    can revert'' and resubmitted ACCEPTED.'
related: []
---

## What happens

This Safe acts when three of its seven owners sign. It recovers owner signatures with ecrecover, given all gas, then checks that enough gas is left for the signed safeTxGas. Under EIP-8151 a real transaction of another Safe running this code reverts at that check with the limit it was sent with.

## Evidence

- [execTransaction](https://etherscan.io/address/0x6851d6fdfafd08c0295c392436245e5bc78b0185#code) recovers owner signatures with ecrecover, then requires gas left for the signed safeTxGas.
- [A real transaction](https://etherscan.io/tx/0x3c2cd1ec2ba214421015efd3f17840bf713e938d10b16acecebe8b9201b88f3c) of another Safe running this code succeeded; replayed under EIP-8151 as sent, it reverts.

## Reviewer notes

### Mechanism

execTransaction (GnosisSafe.sol 1.2.0, 114-161) bumps the nonce and calls checkSignatures (141). An approved hash (v = 1) counts when its owner is the sender (245); a v 27/28 signature goes to ecrecover (255), given all remaining gas, and must recover an owner (258). Line 145 then requires gasleft() to cover the signed safeTxGas times 64/63 plus 500. A failed inner call emits ExecutionFailure, no revert (159). The proxy delegates all gas (Proxy.sol 35). This Safe needs 3 of 7 owners; owners 0x46a6...07e8 and 0x5256...8be2 sent its latest traced transactions. Tx 0x3c2c...8f3c (block 26,385,195) is execTransaction on another Safe running this singleton, 0x7ef0...02b0 (threshold 2), sent by its owner 0x3f75...3aa4 with gas limit 247,735 and safeTxGas 184,795, carrying the sender's approved hash and one v=27 signature of owner 0xa769...b22a, which has no code. The dossier records 200,394 gas used today and, under EIP-8151, a revert after 57,519. With no code at the signer the recovery returns the same owner, and an inner failure would not revert, so the revert is the line-145 check: the higher recovery cost leaves less gas than the signed safeTxGas needs.

### Checks

- Header facts: this address alone, at block 26,438,999; 749 addresses run this code.
- Ruled out: this address's own recent transactions 0xbc7b...5743 and 0x81e4...342f had limits 144,172 and 144,184 and used 103,566 and 103,578, about 40,600 spare; that does not show room at the line-145 check, as the inner call gets gasleft() - 2500 (line 151) and returns what it does not spend. No replay of them exists.
- Ruled out: a gas amount fixed in the code: ecrecover is given all gas (line 255) and the proxy delegates all gas (line 35); the line-145 check needs the signed safeTxGas, which the sender's limit must cover.
- Ruled out: another signed step in 0x3c2c...8f3c: its inner MultiSend runs only after line 145, and an inner failure does not revert (line 159).
- Ruled out: a lasting stop: both owner-senders' limits sit 40,606 above the gas their transactions used, so they follow each transaction's estimate; estimates made after activation include the new cost.
- Ruled out: the old card cited 0x3c2c...8f3c as this address's transaction; it is sent to 0x7ef0...02b0, another Safe running this singleton.
- Ruled out: copies: 749 addresses run this code; Safes get no per-copy rows, so this card stands for the family.
- Ruled out: the owners' migration notice is the separate card proxy-02479bfc-signed-shortcut-lost; not folded here.

### Questions

- The dossier has no eip8151_more_gas run for 0x3c2cd1ec2ba214421015efd3f17840bf713e938d10b16acecebe8b9201b88f3c, so that a higher limit lets it pass rests on the code forwarding all gas (Proxy.sol line 35, GnosisSafe.sol lines 145 and 255) and gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
