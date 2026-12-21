---
id: contract-66e7eac0-signature-rechecked
format: 2
title: Channel counterparties lose settled balances if the closer takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: a closer that takes real code voids the newer transfer its counterparty must submit."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x66e7eac0bb9bb55356a8594ea8a1a1e97ce20267"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2dd2925ccaeea8351dea7f42d9f7f69d5528526eadc3b9cbc5147d8a0b9c5826.sol
  proxy_of:
  copies: 3
  family: "0x2dd2925ccaeea8351dea7f42d9f7f69d5528526eadc3b9cbc5147d8a0b9c5826"
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Counterparties should settle open channels with the latest signed transfer before the closer migrates."
evidence_level: bytecode
checks:
- id: library
  bytecode: '0x66e7eac0bb9bb55356a8594ea8a1a1e97ce20267'
  has: 737ce1cef50c3c72952e851af7e6787d7d19a740e9
  says: the shell delegatecalls a fixed NettingChannel library
  for:
  - what
  - evidence-1
  - upgradeable
- id: library-code
  code: '0x7ce1cef50c3c72952e851af7e6787d7d19a740e9'
  is: contract
  says: the library is deployed code
  for:
  - evidence-1
- id: close
  source: '0x7ce1cef50c3c72952e851af7e6787d7d19a740e9'
  file: NettingChannelLibrary.sol
  line: 152
  has: self.closing_address = msg.sender;
  says: a participant closes in its own call and may set the counterparty's transfer from a signature
  for:
  - what
  - evidence-1
- id: update
  source: '0x7ce1cef50c3c72952e851af7e6787d7d19a740e9'
  file: NettingChannelLibrary.sol
  line: 217
  has: require(transfer_address == self.closing_address);
  says: the counterparty's only answer must carry the closer's signature
  for:
  - what
  - evidence-1
  - justification
  - evidence-2
- id: recover
  source: '0x7ce1cef50c3c72952e851af7e6787d7d19a740e9'
  file: NettingChannelLibrary.sol
  line: 250
  has: return ecrecover(signed_hash, v, r, s);
  says: the transfer signer is recovered with ecrecover only
  for:
  - what
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0x66e7eac0bb9bb55356a8594ea8a1a1e97ce20267'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
  - evidence-2
- id: no-owner
  selector: '0x66e7eac0bb9bb55356a8594ea8a1a1e97ce20267'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
  - evidence-2
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
  - action
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: close (library L134) sets the counterparty's transfer; updateTransfer (L184), the only answer, needs ecrecover == closing_address (L210-217); shell hardcodes the library, no owner"
  claims: "3a21a329d0086f827e48a55d1c1b494d328eeac47209a4e48d24bee267286ff6"
related: []
---

## What happens

A NettingChannel participant can close with an old transfer signed by its counterparty. The counterparty's only answer is updateTransfer, which must carry the closer's signature. If the closer takes real code, that answer fails and the old transfer settles.

## Evidence

- [The channel shell](code/2dd2925ccaeea8351dea7f42d9f7f69d5528526eadc3b9cbc5147d8a0b9c5826.sol) delegatecalls the fixed NettingChannel library at 0x7ce1cef50c3c72952e851af7e6787d7d19a740e9.
- [updateTransfer](https://etherscan.io/address/0x7ce1cef50c3c72952e851af7e6787d7d19a740e9#code) recovers the closer's signature with ecrecover; the shell has no owner or upgrade.

## Reviewer notes

### Mechanism

close (library line 134) lets a participant set the counterparty's transferred amount from a signature and starts the settle timeout. updateTransfer (line 184) is the counterparty's one answer: it recovers the closer's signature on a newer transfer (line 217) and updates the closer's state. settle pays after the timeout. A closer whose account has real code gains by not vouching for its transfer in updateTransfer; the counterparty loses.

### Checks

- Header facts: this address alone, at block 26,660,000; the shell runs the verified library at 0x7ce1cef50c3c72952e851af7e6787d7d19a740e9.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by an owner or upgrade: the shell has neither, and the library address is fixed in its code.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
