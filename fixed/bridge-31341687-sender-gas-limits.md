---
id: bridge-31341687-sender-gas-limits
format: 2
title: HASHI bridge withdrawals with tight gas limits set before EIP-8151 fail
status: candidate
severity: LOW
justification: Withdrawals sent with a tight limit set before activation fail; ecrecover gets all gas, so a new
  estimate covers it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  name: Bridge
  project: sora
  code: verified
  code_url: https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 611607
  whose: users
  basis: held
activity:
  txs_90d: 472
impact: liveness
action: Tell users to re-estimate withdrawal gas limits set before EIP-8151; a real tight-limit withdrawal fails
  as sent.
evidence_level: executed
checks:
- id: hashi
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 12
  has: Provides functionality of the HASHI bridge
  says: the verified source names this contract the HASHI bridge
  for:
  - what
- id: needsigs
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 614
  has: uint256 needSigs = peersCount - (peersCount - 1) / 3;
  says: the signatures needed are 3 for 3 peers
  for:
  - what
- id: count3
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: peersCount()(uint256)
  args: []
  is: 3
  says: the bridge has three peers at the block
  for:
  - what
- id: loop
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 620
  has: address recoveredAddress = recoverAddress(hash, v[i], r[i], s[i]);
  says: each signature is recovered in a loop
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  line: 661
  has: address res = ecrecover(simple_hash, v, r, s);
  says: the recovery is a plain ecrecover with no gas amount set in code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  file: Bridge/Bridge.sol
  lines:
  - 546
  - 588
  has: tokenInstance.mintTokens(to, amount);
  says: receiveBySidechainAssetId mints to the user only after checkSignatures
  for:
  - evidence-1
  - what
  - whose
- id: xor
  call: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  fn: _sidechainTokens(bytes32)(address)
  args:
  - '0x0200000000000000000000000000000000000000000000000000000000000000'
  is: '0x1d03ebbd6be00b805702dde42313dcf44ac1a6eb'
  says: the withdrawal's asset is minted by the token 0x1d03ebbd6be00b805702dde42313dcf44ac1a6eb
  for:
  - evidence-2
- id: tx
  tx: '0xeef3d0efaff0dae679b64c91b0af6dde03bf9cba6ef81469ef860ee215ddeff7'
  to: '0x313416870a4da6f12505a550b67bb73c8e21d5d3'
  ok: true
  says: a real withdrawal sent directly to this address succeeds today
  for:
  - action
  - evidence-2
  - what
- id: minted
  logs: '0x1d03ebbd6be00b805702dde42313dcf44ac1a6eb'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000cee091bbcfcb3f92a51ee532fb25f29422591a70'
  from: 26429811
  to: 26429811
  count: 1
  says: in that block the token minted to 0xcee091bbcfcb3f92a51ee532fb25f29422591a70, the withdrawal's sender
  for:
  - evidence-2
  - whose
- id: sender
  code: '0xcee091bbcfcb3f92a51ee532fb25f29422591a70'
  is: empty
  says: the withdrawal's sender is an account without code, which sets its own gas limit
  for:
  - action
  - whose
- id: c1
  code: '0x6219d0ba6a0bafa69cd2b1b15633a3fd864dd371'
  is: empty
  says: the first peer has no code
  for:
  - what
- id: c2
  code: '0x6c9e8391a0444c739e7e2edd37a2c6e3381b1cbf'
  is: empty
  says: the second peer has no code
  for:
  - what
- id: c3
  code: '0xef22d478a53bc8bbe854cef8ba2eb79c49a1a171'
  is: empty
  says: the third peer has no code
  for:
  - what
- id: r-today
  replay: '0xeef3d0efaff0dae679b64c91b0af6dde03bf9cba6ef81469ef860ee215ddeff7'
  run: today
  ok: true
  says: replayed today the withdrawal reproduces its receipt (146,576 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xeef3d0efaff0dae679b64c91b0af6dde03bf9cba6ef81469ef860ee215ddeff7'
  run: eip8151
  ok: false
  says: under EIP-8151 it fails as sent, at its 183,227 limit, with the peers' accounts unchanged
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-31341687-gas, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SORA HASHI Bridge (166.42 ETH plus tokens). receiveBySidechainAssetId recovers three peer signatures
    with plain ecrecover, all gas. LOW PQ-18, impact liveness, candidate: the real XOR withdrawal 0xeef3... (sent
    directly by an EOA that sets its own limit, 183,227) succeeds today and fails under EIP-8151 as sent; before
    refunds it needed 183,220, so the limit looks estimated per transaction and the card covers tight limits set
    before activation. No more-gas replay exists, so the action gives no number. A reverted withdrawal does not
    mark its hash used, so it can be resent. Refuter agreed with no objection.'
related: []
---

## What happens

SORA's HASHI bridge pays or mints a withdrawal once all three peers' signatures recover with ecrecover, given all remaining gas. A real withdrawal sent with a tight limit fails under EIP-8151 as sent, so tight limits set before activation fail.

## Evidence

- [receiveBySidechainAssetId](https://etherscan.io/address/0x313416870a4da6f12505a550b67bb73c8e21d5d3#code) mints only after each peer signature is recovered with ecrecover, with no gas amount set in code.
- [A real withdrawal](https://etherscan.io/tx/0xeef3d0efaff0dae679b64c91b0af6dde03bf9cba6ef81469ef860ee215ddeff7) of XOR to its own sender succeeds today and fails replayed under EIP-8151 as sent.

## Reviewer notes

### Mechanism

receiveBySidechainAssetId (Bridge.sol 546-588) calls checkSignatures (598-642), which recovers each signature with a plain ecrecover given all remaining gas (recoverAddress, line 661) and needs peersCount - (peersCount - 1) / 3 distinct peers: 3 of the 3 peers at the block. It then mints through the token's mintTokens (586). Anyone may send it; the sender sets the gas limit. 0xeef3d0ef...ddeff7 (block 26,429,811) was sent by 0xcee091bbcfcb3f92a51ee532fb25f29422591a70 (no code; nonce 222 in that transaction, has nonce 225 at the block) and minted 1 XOR (token 0x1d03ebbd6be00b805702dde42313dcf44ac1a6eb, _sidechainTokens of asset 0x02...00) to that sender. Limit 183,227; receipt gas used 146,576. checkSignatures sets and clears _uniqueAddresses for each of the three peers, so the refund reaches the one-fifth cap: execution was 183,220, 7 gas below the limit, as an estimate gives. Replays (dossier): today reproduces the receipt; under EIP-8151 it reverts having used 182,895, and the same with the signer delegated; with code at the signer it reverts earlier at 113,351 (signatures rejected). In the plain EIP-8151 run the three peers have no code, so only the recovery's price changed (up to 3,100 more per recovery, three recoveries): the limit is what fails. No eip8151_more_gas run is in the dossier, so the gas used more is not measured.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code (fixed-gas-recovery): line 661 is a plain ecrecover given all gas; the scanner found no gas constant.
- Ruled out: a bundled step that checks the same signer: the transaction calls receiveBySidechainAssetId on this address directly; its receipt logs only the XOR mint and this address's Withdrawal.
- Ruled out: a lasting stop: the sender's limit was 7 gas above its execution, as an estimate gives, so estimates made after activation include the new price; only tight limits set before it fail.
- Ruled out: the old card's 'passes with more gas': no eip8151_more_gas run of this transaction is in the dossier; that rests on ecrecover getting all gas.
- Ruled out: the peers' migration notice is the separate card bridge-31341687-rotate-signer-before-migrating; not folded here.

### Questions

- Please replay 0xeef3d0efaff0dae679b64c91b0af6dde03bf9cba6ef81469ef860ee215ddeff7 with run eip8151_more_gas: does it pass, and how much gas does it use more than today's 146,576 (for the action's number)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
