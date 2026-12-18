---
id: unidirectional-08e4f701-signature-rechecked
format: 2
title: Payment receivers lose unclaimed ETH if a channel sender moves to real code
status: candidate
severity: CRITICAL
justification: "No update path: a sender that moves to real code voids the payments it signed, and receivers cannot claim them."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  name: "Unidirectional"
  project: machinomy
  label:
  code: verified
  code_url: https://etherscan.io/address/0x08e4f70109ccc5135f50cc359d24cb7686247df4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 13703
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Receivers should claim open channels now; new channels belong on a version that also accepts ERC-1271 signatures.
evidence_level: source
checks:
- id: lib-recover
  source: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  file: Unidirectional.sol
  line: 94
  has: return ecrecover(hash, v, r, s);
  says: the ECRecovery library recovers the signer with ecrecover only
  for:
  - what
  - evidence-1
  - justification
  - action
- id: claim-check
  source: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  file: Unidirectional.sol
  line: 217
  has: bool isSigned = channel.sender == ECRecovery.recover(hash, signature);
  says: a claim needs the channel sender's signature on the payment
  for:
  - what
  - evidence-1
- id: claim-receiver
  source: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  file: Unidirectional.sol
  line: 215
  has: bool isReceiver = origin == channel.receiver;
  says: only the receiver claims, not the sender who signed
  for:
  - what
  - justification
- id: claim-pay
  source: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  file: Unidirectional.sol
  line: 235
  has: channel.receiver.transfer(payment);
  says: the claim pays the receiver from the channel's deposit
  for:
  - what
  - whose
- id: settle-wait
  source: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  file: Unidirectional.sol
  line: 181
  has: channel.settlingUntil = block.number + channel.settlingPeriod;
  says: a sender gets its deposit back only after a settling period it started
  for:
  - what
  - notes
- id: lib-linked
  bytecode: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  has: "73be7c52c9f88af54f3b29cd472c71a03c7863d1eb"
  says: the only DELEGATECALL target is the ECRecovery library at a fixed address
  for:
  - upgradeable
  - notes
- id: no-upgrade
  selector: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: upgradeTo(address)
  absent: true
  says: there is no upgradeTo function
  for:
  - upgradeable
- id: no-owner
  selector: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: channel
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  data: "0x7a7ebd7b6431643631643738353165613464346639623734326266636430653932346436"
  is: "0x000000000000000000000000dbb8e0adc7421677370396716fa0ed3379be3b71000000000000000000000000a46c736a5d7abce17deb3b1f065b063b6394a14c000000000000000000000000000000000000000000000000068fc12d27c2e8b500000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000000"
  says: one open channel holds about 0.47 ETH for its receiver, with a settling period of 4,294,967,295 blocks and no settling started
  for:
  - evidence-3
  - notes
- id: claim-tx
  tx: "0xb5a1372413e69c24bc02778c01fbeb7d8510b4c34cefa9498d74afd82a439ef3"
  ok: true
  says: a receiver's claim succeeded at block 9,665,217
  for:
  - evidence-2
- id: claim-log
  logs: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  topic: "0x3de43c9e481138453c3cfea2781e18a609abb6448556669b257edc7de710fd64"
  from: 9665217
  to: 9665217
  count: 1
  says: that transaction emitted DidClaim
  for:
  - evidence-2
- id: project
  ref: "https://github.com/interledgerjs/ilp-plugin-ethereum/blob/d963e7d69d567c102ebc4defd63b71db6ee2e986/src/utils/channel.ts#L21-L24"
  says: the Interledger Ethereum plugin lists this address as the mainnet contract of Machinomy's payment channels
  for:
  - project
sources:
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A sender locks ETH in a channel and signs payments to a receiver, who serves against them and later claims with the latest one. The claim checks the sender's signature with ecrecover only. If the sender's account has real code by then, the claim fails and the sender settles to take the deposit.

## Evidence

- [claim](https://repo.sourcify.dev/1/0x08e4f70109ccc5135f50cc359d24cb7686247df4) pays the receiver only when the ECRecovery library's ecrecover returns the channel's sender.
- [A receiver claimed a channel](https://etherscan.io/tx/0xb5a1372413e69c24bc02778c01fbeb7d8510b4c34cefa9498d74afd82a439ef3) through this path in March 2020.
- [The contract](https://etherscan.io/address/0x08e4f70109ccc5135f50cc359d24cb7686247df4) holds 9.57 ETH of open channels; one alone holds about 0.47 ETH.

## Reviewer notes

### Mechanism

open (lines 130-145) locks the sender's ETH for a receiver with a settling period in blocks. claim (lines 227-242), callable by the receiver only (line 215), requires canClaim: the sender must equal ECRecovery.recover of the payment digest (line 217), a public library function the contract reaches by DELEGATECALL to the linked library 0xbe7c52c9, which ends in a plain ecrecover (line 94), with no ERC-1271 path. The receiver is paid and the rest goes back to the sender (lines 232-237). The sender's own way out is startSettling (lines 177-185) and, once settlingPeriod blocks have passed, settle (lines 198-205). Under EIP-8151 a sender whose account has real code recovers to nothing, so payments the receiver served against stop paying, and the sender settles. The sender gains from that and will not vouch, and the receiver, who sends the claim, cannot vouch for it. A sender cannot take its deposit back at once: a channel's settling period must pass first, and most open channels use 34,560 or 4,294,967,295 blocks.

### Checks

- Header facts: this address alone, at block 26,650,000.
- Scan: not a row of review/ and no card or triage entry names it or its library (tools/find.py). The contract has no recovery in its own code: it reaches ecrecover through a linked public library, so a scan of each address's code for calls to the precompile flags only the library.
- Logs read through Blockscout for this address: 2,205 DidOpen, 2,030 DidClaim and 3 DidSettle events; 170 channels were never claimed or settled, and at the block 166 of them hold ETH, 8 of those with settling started. The last DidOpen is at block 21,539,382 and the last call, a failed settle, at block 22,732,641.
- Ruled out: a fix by an owner: no owner and no upgrade function; the only DELEGATECALL target is the library at a fixed address.
- Not part of this card: claim also returns the rest to the sender with a 2,300-gas transfer (line 236).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged for discover task #3424.
