---
id: contract-55417145-rotate-signer-before-migrating
format: 2
title: ATP trading contract stops if its signing owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Trading stops once the owner's account takes real code; the owner can hand ownership over first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x554171450c175473766c11b23a1956474f0ee0a9'
  code: bytecode
  code_url: https://etherscan.io/address/0x554171450c175473766c11b23a1956474f0ee0a9#code
  copies: 2
  family: 16c31df7b7680a5eebd211dea5d3e4e9
  upgradeable: 'no'
  admin: '0x4490fdf63eb4e2e315ee614c96c00f0831654950'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Hand ownership to a new address with transferOwnership before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x554171450c175473766c11b23a1956474f0ee0a9'
  has: 6020604051602081039080840390855afa
  says: the code calls the ecrecover idiom with all remaining gas (GAS before STATICCALL)
  for:
  - what
- id: cmp
  bytecode: '0x554171450c175473766c11b23a1956474f0ee0a9'
  has: 6020604051035190506000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141515
  says: the recovered address is compared with the value in storage slot 0 and the result must match
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x554171450c175473766c11b23a1956474f0ee0a9'
  has: 496e76616c6964205f66726f6d2061646472657373
  says: the mismatch reverts with the text 'Invalid _from address'
  for:
  - evidence-1
- id: buy
  selector: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: buy(uint256,uint256,uint8,bytes32,bytes32)
  says: the code has buy with a signature in its arguments
  for:
  - what
- id: sell
  selector: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: sell(uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has sell with a signature in its arguments
  for:
  - what
- id: no1271
  selector: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function to ask a signer with code
  for:
  - justification
  - what
- id: owner
  call: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: owner()(address)
  is: '0x4490fdf63eb4e2e315ee614c96c00f0831654950'
  says: owner() gives the signer's address
  for:
  - evidence-1
  - what
- id: eoa
  code: '0x4490fdf63eb4e2e315ee614c96c00f0831654950'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0x4490fdf63eb4e2e315ee614c96c00f0831654950'
  is: 0
  says: the owner account has sent no transaction at the block
  for:
  - evidence-2
  - what
- id: xfer
  selector: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
- id: xfer-body
  bytecode: '0x554171450c175473766c11b23a1956474f0ee0a9'
  has: 6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614151561162757600080fd5b806000806101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the only write to slot 0 follows a check that the caller is the owner (transferOwnership's body)
  for:
  - action
  - justification
- id: xfer-auth
  call: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  is: []
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: another caller's transferOwnership reverts
  for:
  - action
- id: xfer-ok
  call: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  is: []
  from: '0x4490fdf63eb4e2e315ee614c96c00f0831654950'
  says: the owner's transferOwnership call goes through
  for:
  - action
- id: 'on'
  call: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: BuyTokenAllowed()(bool)
  is: true
  says: buying is switched on at the block
  for:
  - what
- id: sell-on
  call: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: SellTokenAllowed()(bool)
  is: true
  says: selling is switched on at the block
  for:
  - what
- id: bal
  call: '0x2aa9ea6ee2dc4a8688012ca8051ba746ca31b1d3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x554171450c175473766c11b23a1956474f0ee0a9'
  is: 999998870000000000000000000
  says: the contract holds 999,998,870 ATP
  for:
  - notes
- id: wd
  selector: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: manualWithdrawTokens(uint256)
  says: the code has an owner withdrawal of tokens
  for:
  - notes
- id: wd-auth
  call: '0x554171450c175473766c11b23a1956474f0ee0a9'
  fn: manualWithdrawTokens(uint256)()
  args:
  - 1
  is: []
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: another caller cannot withdraw tokens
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
- who: r-55417145, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ATP trading contract stops if its signing owner''s account takes real code. It sells ATP tokens for
    ETH and buys them back; each trade needs a signature that recovers to the owner''s address. The owner is a plain
    account with no transactions. If it takes real code, its signatures stop counting and trading stops; an EIP-7702
    delegation keeps working. Hand ownership to a new address with transferOwnership before moving the owner''s
    account to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

It sells ATP tokens for ETH and buys them back; each trade needs a signature that recovers to the owner's address. The owner is a plain account with no transactions. If it takes real code, its signatures stop counting and trading stops; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0x554171450c175473766c11b23a1956474f0ee0a9#code) requires the recovered address to equal the owner in storage slot 0, else it reverts with "Invalid _from address".
- [The owner account](https://etherscan.io/address/0x4490fdf63eb4e2e315ee614c96c00f0831654950) has no code and has sent no transactions at the block.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode (a local decompile agrees). buy(uint256,uint256,uint8,bytes32,bytes32) and sell(uint256,uint256,uint256,uint8,bytes32,bytes32) hash their arguments, recover the signer with the standard ecrecover staticcall (all gas) and compare the result with storage slot 0, the owner; on mismatch they revert with 'Invalid _from address'. Each signed hash can be used once. transferOwnership(address) is the only code that writes slot 0 and needs the owner as caller. Withdrawals (manualWithdrawTokens, manualWithdrawEther, destructContract) need only the owner as caller, no signature. Last use seen: tx 0xdd738cb375019bcb673dc323f0a55a88ab08c46e0c1c266b365321a42b93729e (2026-09-17), a contract creation whose constructor called buy and received 1,000 ATP from this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code, so a signer with real code is never asked.
- Ruled out: A second path: buy and sell have no unsigned variant; the owner's direct calls (withdrawals) do not depend on a signature, so a migrated owner can still withdraw ATP.
- Ruled out: Not dormant: buying and selling are both switched on at the block, and the tx above shows a purchase in 2026.
- Ruled out: The contract holds 1 wei of ETH, so sell can pay out almost nothing; ATP is not priced in the tool's list, so value is 0.
- Ruled out: One more address runs this code; it is not read here.
- Ruled out: The dossier's recovered-address trace for that tx is a lead only; I did not rely on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
