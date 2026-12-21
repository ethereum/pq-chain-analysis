---
id: contract-6780af77-signature-rechecked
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
  address: "0x6780af77b99e22264563d70ce55090ceedd01515"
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
  bytecode: '0x6780af77b99e22264563d70ce55090ceedd01515'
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
  selector: '0x6780af77b99e22264563d70ce55090ceedd01515'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
  - evidence-2
- id: no-owner
  selector: '0x6780af77b99e22264563d70ce55090ceedd01515'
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
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6780af77b99e22264563d70ce55090ceedd01515'
  at: 26670000
  is: '0'
  says: the contract's ETH at block 26,670,000
  for:
  - notes
- id: stake-parties
  call: '0x6780af77b99e22264563d70ce55090ceedd01515'
  data: '0x6d2381b3'
  at: 26670000
  is: '0x00000000000000000000000004408105b2e4fe93f8e82bff44d9c81c6c5e72e4000000000000000000000000000000000000000000000000000000000000000600000000000000000000000034cbea9c1046391f2c2c6188a7017a7c765256690000000000000000000000000000000000000000000000000000000000000000'
  says: addressAndBalance() gives the channel's two participants and their deposits
  for:
  - notes
- id: stake-open
  call: '0x6780af77b99e22264563d70ce55090ceedd01515'
  data: '0x597e1fb5'
  at: 26670000
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: closed() is 0, so the channel is not closed
  for:
  - notes
- id: stake-held
  call: '0x31aee9c4774f61143a8a4b80e20c67c25f8834fd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6780af77b99e22264563d70ce55090ceedd01515'
  at: 26670000
  is: '6'
  says: what the channel holds of its token
  for:
  - notes
- id: stake-p1-code
  code: '0x04408105b2e4fe93f8e82bff44d9c81c6c5e72e4'
  at: 26670000
  is: empty
  says: the first participant has no code
  for:
  - notes
- id: stake-p2-code
  code: '0x34cbea9c1046391f2c2c6188a7017a7c76525669'
  at: 26670000
  is: empty
  says: the second participant has no code
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: updateTransfer (NettingChannelLibrary.sol:184-217) requires ecrecover to return the closer; the shell's library address is fixed and it has no owner or upgrade; CRITICAL fits."
  claims: "ed5842d4bc74fa87e644c100dce607d2932873b398907eec1558afd78264b4c7"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake bullet now backed: stake-parties decodes to 0x04408105 6 / 0x34cbea9c 0, stake-open 0, stake-held 6 of 0x31aee9c4; updateTransfer needs the closer's ecrecover (lib :217, :250)."
  claims: "a96165d5502e12bc21516f2f5c92e5eff66bfd1c75a28949946e92c81e225408"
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

- Stake (block 26,670,000): this contract is one open channel (not closed: stake-open) between 0x04408105 (deposit 6) and 0x34cbea9c (deposit 0) (stake-parties); it holds 6 units of token 0x31aee9c4 (stake-held), and neither participant has code (stake-p1-code, stake-p2-code).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
