---
id: unidirectional-08e4f701-signature-rechecked
format: 2
title: Payment receivers lose unclaimed ETH if a channel sender moves to real code
status: confirmed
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
- id: open
  source: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  file: Unidirectional.sol
  line: 130
  has: function open(bytes32 channelId, address receiver, uint32 settlingPeriod) public payable {
  says: open locks the sender's ETH for a receiver with a settling period in blocks
  for:
  - notes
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
- id: settle-pay
  source: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  file: Unidirectional.sol
  line: 201
  has: channel.sender.transfer(channel.value);
  says: settle returns the whole deposit to the sender with a 2,300-gas transfer
  for:
  - what
  - notes
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  is: "9569940257059267443"
  says: the contract holds 9.57 ETH
  for:
  - evidence-3
  - whose
- id: lib-call
  bytecode: "0xbe7c52c9f88af54f3b29cd472c71a03c7863d1eb"
  has: "6001868285856040516000815260200160405260006040516020015260405193845260ff90921660208085019190915260408085019290925260608401929092526080909201915160208103908084039060008661646e5a03f1"
  says: the library's only CALL ends solc's ecrecover sequence, which starts with PUSH1 1, the precompile's address
  for:
  - what
  - evidence-1
  - notes
- id: past-1
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbabbbbbba0000000000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbabbbbbba000 is past its settling period
  for:
  - notes
- id: past-2
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbbbabbbab0000000000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbbbabbbab000 is past its settling period
  for:
  - notes
- id: past-3
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbbbabbbbbabc0000000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbbbabbbbbabc is past its settling period
  for:
  - notes
- id: past-4
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbbbbbbbbb0000000000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbbbbbbbbb000 is past its settling period
  for:
  - notes
- id: past-5
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbbbbbbbbba000000000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbbbbbbbbba00 is past its settling period
  for:
  - notes
- id: past-6
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbbbbbbbbbaba0000000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbbbbbbbbbaba is past its settling period
  for:
  - notes
- id: past-7
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbbbbbbbbbabc0000000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbbbbbbbbbabc is past its settling period
  for:
  - notes
- id: past-8
  call: "0x08e4f70109ccc5135f50cc359d24cb7686247df4"
  fn: canSettle(bytes32)(bool)
  args:
  - "0xbbbbbbbbbabcaa00000000000000000000000000000000000000000000000000"
  is: "true"
  says: channel 0xbbbbbbbbbabc is past its settling period
  for:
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
- id: project-team
  ref: "https://github.com/machinomy/machinomy/blob/192c924c7cb228950e23fc5dd6958a903aff996f/packages/contracts/build/contracts/Unidirectional.json"
  says: the machinomy team's own contracts package records this address as Unidirectional's mainnet deployment (networks "1")
  for:
  - project
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs sender == ECRecovery.recover (Unidirectional.sol:217); library 0xbe7c52c9's only CALL goes to 0x01 (lib-call, disassembled); no owner/upgrade; one open channel 0.47 ETH not settling"
  claims: "3e70ec92613b5c4ff85688803cde947468f8c638f87fee113c09ddf50812a625"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Receiver-only claim (215) needs the sender's signature (217) via a library CALL with gas minus 0x646e, not fixed; the sender gains from failing, so the receiver gets no vouch."
  claims: "cd97d53292b4037610654df0b4dd37f347ffe66d0a69efce9264b6fca9958f81"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A claims re-check of the card as it now stands: a new ref check (project-team) was added to back contract.project: machinomy with the team's own contracts package. I read every claim and its checks in brief.md against rules.md. Every node-backed check re-ran ok at the pinned block; the three ref checks are written records of the right kind. The project rule in AGENTS.md allows a ref to the team's own repository or documentation, and the machinomy/machinomy repo's packages/contracts/build/contracts/Unidirectional.json records 0x08e4f701... as the networks \"1\" deployment of the team's own Unidirectional contract, which backs the field more strongly than the existing third-party interledgerjs ref alone. The rest of the card's claims are unchanged and were already accepted by earlier reviews; the new check supports the project claim and nothing else moved."
  claims: "39f24ba573bd6770a4129b7931c8efa1e1fceeb0d3704acb9e4445757260866c"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: the runnable checks pass; a receiver's claim rechecks the sender signature, so a sender with real code stops unclaimed ETH."
  claims: "39f24ba573bd6770a4129b7931c8efa1e1fceeb0d3704acb9e4445757260866c"
related: []
---

## What happens

A channel's sender signs payments to a receiver, who serves against them and claims with the latest one. If the sender then takes real code, the claim fails; after its settling period the sender takes the deposit back. Only the sender's own code could vouch, which the receiver cannot make it do.

## Evidence

- [claim](https://repo.sourcify.dev/1/0x08e4f70109ccc5135f50cc359d24cb7686247df4) pays the receiver only when the ECRecovery library's ecrecover returns the channel's sender.
- [A receiver claimed a channel](https://etherscan.io/tx/0xb5a1372413e69c24bc02778c01fbeb7d8510b4c34cefa9498d74afd82a439ef3) through this path at block 9,665,217.
- [The contract](https://etherscan.io/address/0x08e4f70109ccc5135f50cc359d24cb7686247df4) holds 9.57 ETH of open channels; one alone holds about 0.47 ETH.

## Reviewer notes

### Mechanism

open (lines 130-145) locks the sender's ETH for a receiver with a settling period in blocks. claim (lines 227-242), callable by the receiver only (line 215), requires canClaim: the sender must equal ECRecovery.recover of the payment digest (line 217), a public library function the contract reaches by DELEGATECALL to the linked library 0xbe7c52c9, which ends in a plain ecrecover (line 94) that its deployed code sends to the precompile with a CALL, with no ERC-1271 path. The receiver is paid and the rest goes back to the sender (lines 232-237). The sender's own way out is startSettling (lines 177-185) and, once settlingPeriod blocks have passed, settle (lines 198-205). Under EIP-8151 a sender whose account has real code recovers to nothing, so payments the receiver served against stop paying, and the sender can settle once its settling period passes. The sender gains from that and will not vouch, and the receiver, who sends the claim, cannot vouch for it. A sender cannot take its deposit back at once: a channel's settling period must pass first, and the open channel read here uses 4,294,967,295 blocks.

### Checks

- Header facts: this address alone, at block 26,650,000.
- Scan: not a row of review/ and no card or triage entry names it or its library (tools/find.py). The contract has no recovery in its own code: it reaches ecrecover through a linked public library, so a scan of each address's code for calls to the precompile flags only the library.
- Ruled out: a fix by an owner: no owner and no upgrade function; the only DELEGATECALL target is the library at a fixed address.
- Not part of this card: claim also returns the rest to the sender, and settle the whole deposit (line 201), with a 2,300-gas transfer, so a migrated sender settles only if its code takes one.
- Ruled out: a migration notice for the contract: settling opens a window in which the receiver can still claim (lines 177-185, 198-205), and the open channel read here has not started settling. Eight channels are already past their period (canSettle true): their senders can settle without migrating, so for those eight this is a migration notice.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged for discover task #3424.
- 2026-12-18: confirmed by a second reader; CRITICAL kept, with eight channels past their settling period noted.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-19: backed `project` with the team's own repository (the `@machinomy/contracts` build, networks "1", committed by Sergey Ukustov, the package's author), per task #3604: the verified source names no team (its only header is `@title Unidirectional Ether payment channels contract.`) and the contract has no on-chain name, so the check is a `ref`, not a `source` or `call`.
