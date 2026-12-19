---
id: contract-2f5bfce9-signature-rechecked
format: 2
title: Channel counterparties lose settled balances if the closer takes real code
status: candidate
severity: CRITICAL
justification: "No update path: a closer that takes real code voids the newer transfer its counterparty must submit."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2f5bfce93049252b91c72e25ed76f5aadd58dd83"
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
  bytecode: '0x2f5bfce93049252b91c72e25ed76f5aadd58dd83'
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
  selector: '0x2f5bfce93049252b91c72e25ed76f5aadd58dd83'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0x2f5bfce93049252b91c72e25ed76f5aadd58dd83'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews: []
related: []
---

## What happens

A NettingChannel participant can close with an old transfer signed by its counterparty. The counterparty's only answer is updateTransfer, which must carry the closer's signature. If the closer takes real code, that answer fails and the old transfer settles.

## Evidence

- [The channel shell](code/2dd2925ccaeea8351dea7f42d9f7f69d5528526eadc3b9cbc5147d8a0b9c5826.sol) delegatecalls the fixed NettingChannel library at 0x7ce1cef50c3c72952e851af7e6787d7d19a740e9.
- [updateTransfer](https://etherscan.io/address/0x7ce1cef50c3c72952e851af7e6787d7d19a740e9#code) recovers the closer's signature with ecrecover; the shell has no owner or upgrade.

## Reviewer notes

### Mechanism

close (library line 134) lets a participant set the counterparty's transferred amount from a signature and starts the settle timeout. updateTransfer (line 184) is the counterparty's one answer: it recovers the closer's signature on a newer transfer (line 217) and updates the closer's state. settle pays after the timeout. A closer whose account has real code can vouch for its own close, but the counterparty submits the newer transfer, so the closer's code gains by refusing; the counterparty loses.

### Checks

- Header facts: this address alone, at block 26,660,000; the shell runs the verified library at 0x7ce1cef50c3c72952e851af7e6787d7d19a740e9.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Copies: three addresses run this code at the block; the other addresses with the code are empty at the block.
- Ruled out: a fix by an owner or upgrade: the shell has neither, and the library address is fixed in its code.
- The shell holds no ETH or priced token at the block; the issue applies to channels opened through it.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
