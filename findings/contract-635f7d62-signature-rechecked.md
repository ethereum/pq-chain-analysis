---
id: contract-635f7d62-signature-rechecked
format: 2
title: Channel hub loses its balance if the user's account takes real code
status: confirmed
severity: MEDIUM
justification: "No update path, and on the chain's record what is left is the hub's own money: only the operator's funds are at stake."
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  name:
  project: connext
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x635f7d626942afe186a66156ce8b7df5d4681f73#code
  proxy_of: "0x1239fc3a33c443f78ad87a38f58de744ba49d4ea"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 84
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Withdraw the channel's balance with both owners' signatures before either account takes real code; the code cannot change."
evidence_level: onchain
checks:
- id: proxy
  storage: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  slot: "0x0"
  is: "0x0000000000000000000000001239fc3a33c443f78ad87a38f58de744ba49d4ea"
  says: "the proxy's first slot, the master copy it delegates every call to, is 0x1239fc3a"
  for: [proxy_of, upgradeable, what]
- id: proxy-code
  code: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  is: contract
  bytes: 119
  says: "the address runs a fixed proxy that only forwards to the address in slot 0, with no function of its own"
  for: [proxy_of, upgradeable]
- id: exec-selector
  selector: "0x1239fc3a33c443f78ad87a38f58de744ba49d4ea"
  fn: "execTransaction(address,uint256,bytes,uint8,bytes[])"
  says: "the master copy has the multisig's execTransaction"
  for: [what, evidence-1]
- id: indra-prefix
  bytecode: "0x1239fc3a33c443f78ad87a38f58de744ba49d4ea"
  has: "496e647261205369676e6564204d6573736167653a"
  says: "the master copy signs over the prefix Indra Signed Message:"
  for: [what, project, notes]
- id: indra-replay
  bytecode: "0x1239fc3a33c443f78ad87a38f58de744ba49d4ea"
  has: "5472616e7361636174696f6e2068617320616c7265616479206265656e206578"
  says: "the master copy carries Indra's revert reason Transacation has already been executed, typo included"
  for: [project, notes]
- id: indra-source
  ref: https://github.com/connext/indra/blob/92a0d619ad4302eb171843f878a60a259077260d/modules/contracts/contracts/funding/state-deposit-holders/MinimumViableMultisig.sol
  says: "Connext's Indra source (solc 0.5.11, as deployed): execTransaction needs each owner's ECDSA signature; setup runs once"
  for: [project, what, notes]
- id: owners
  call: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  fn: "getOwners()(address[])"
  is: ["0x101dc51f91e724ea173c05b4869e8c28c28b7fff", "0x08bf06f90638e35aa648715e9775dd4ada5095cd"]
  says: "the two owners are the hub 0x101dc51f and the user 0x08bf06f9"
  for: [what, whose, evidence-3]
- id: setup-locked
  call: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  fn: "setup(address[])()"
  args: [["0x1111111111111111111111111111111111111122"]]
  from: "0x1111111111111111111111111111111111111122"
  reverts_with: Contract has been set up before
  says: "the owners cannot be set again"
  for: [upgradeable, notes]
- id: exec-refused
  call: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  data: "0x58cb5e5a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000415b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415b8478db7aca5ce61cb05a96ae1a82f63d3cf68e74012dfe74f8379aee6f2e1e0fa6b21ba8c6d03e4877ccb11f3abfdbbe033d9594eb8c2b4055807ee1964b1d1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x101DC51f91E724EA173C05b4869E8C28c28B7ffF"
  reverts_with: Invalid signature
  says: "a payout signed by another key is refused even when the hub sends it"
  for: [what, evidence-1, justification]
- id: hub-eoa
  code: "0x101dc51f91e724ea173c05b4869e8c28c28b7fff"
  is: empty
  says: "the hub's account has no code"
  for: [evidence-3, action]
- id: user-eoa
  code: "0x08bf06f90638e35aa648715e9775dd4ada5095cd"
  is: empty
  says: "the user's account has no code"
  for: [evidence-3, action]
- id: user-nonce
  nonce: "0x08bf06f90638e35aa648715e9775dd4ada5095cd"
  is: 1
  says: "the user's account has sent one transaction, its deposit, so it never opened a dispute itself"
  for: [notes]
- id: hub-nonce
  nonce: "0x101dc51f91e724ea173c05b4869e8c28c28b7fff"
  min: 1
  says: "the hub's key has sent transactions"
  for: [action, notes]
- id: user-deposit
  tx: "0x431bdc31781eded678c0bc386bc017bb2b54114be8681ff9964461aafdad3931"
  to: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  ok: true
  says: "the user's one transaction deposited 0.04987 ETH into the channel"
  for: [evidence-2, whose]
- id: hub-dai-in
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000101dc51f91e724ea173c05b4869e8c28c28b7fff", "0x000000000000000000000000635f7d626942afe186a66156ce8b7df5d4681f73"]
  from: 9943978
  to: 9943978
  count: 1
  has: "000000000000000000000000000000000000000000000001158e460913d00000"
  says: "the hub moved 20 DAI into the channel"
  for: [evidence-2, whose, justification]
- id: payout
  tx: "0xbf179f9b53962a6d0f668e9db15480367cab8ef6e8b4de6ea9fc00f2aff5812f"
  to: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  ok: true
  says: "the hub sent an execTransaction carrying both owners' signatures, and it succeeded"
  for: [evidence-2, action]
- id: payout-dai
  logs: "0x6b175474e89094c44da98b954eedeac495271d0f"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000635f7d626942afe186a66156ce8b7df5d4681f73", "0x0000000000000000000000009b7b2b4f7a391b6f14a81221ae0920a9735b67fb"]
  from: 9943991
  to: 9943991
  count: 1
  has: "00000000000000000000000000000000000000000000000085031442d98c6fda"
  says: "that payout sent 9.5845 DAI from the channel to 0x9b7b2b4f, which is neither owner"
  for: [evidence-2, whose]
- id: withdrawn-record
  call: "0x635f7d626942afe186a66156ce8b7df5d4681f73"
  fn: "totalAmountWithdrawn(address)(uint256)"
  args: ["0x6b175474e89094c44da98b954eedeac495271d0f"]
  is: "9584526709324804058"
  says: "the channel records 9.5845 DAI withdrawn in all"
  for: [whose, notes]
- id: eth-worth
  call: "0x2a1530c4c41db0b0b2bb646cb5eb1a67b7158667"
  fn: "getEthToTokenInputPrice(uint256)(uint256)"
  args: ["49870000000000000"]
  at: 9943990
  is: "9555564798961551340"
  says: "in the block before the payout, Uniswap's DAI exchange gave 9.56 DAI for the ETH the user deposited"
  for: [evidence-2, whose]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x635f7d626942afe186a66156ce8b7df5d4681f73"]
  is: "49870000000000000"
  says: "the channel holds 0.04987 ETH"
  for: [evidence-3, whose]
- id: dai-held
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x635f7d626942afe186a66156ce8b7df5d4681f73"]
  is: "10415473290675195942"
  says: "the channel holds 10.4155 DAI, exactly the hub's 20 DAI less the 9.5845 paid out"
  for: [evidence-3, whose, justification]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price"
  for: [what]
- id: payout-real
  call: '0x635f7d626942afe186a66156ce8b7df5d4681f73'
  data: '0x58cb5e5a000000000000000000000000336f29f0a6b8ccf1a64111e1304c14132c7f0bea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000084bf66b4c50000000000000000000000009b7b2b4f7a391b6f14a81221ae0920a9735b67fb0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f00000000000000000000000000000000000000000000000085031442d98c6fda7fa6e9ce21fdf3ee77c0b2698eae1ef79cdaaeaf40145fc541e50d01df4f1451000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004168fbc2963638de77e8e40202661e4f355e78745f8d8987646dfb33b3de1caeaa5aee807ed73cb355f078cc12c01f271574f2d43ac896b92e38b3e677226917701b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e8b57368ce0e7542f82a306b597e165b8dad4d08104e5a4bfa92150c4d0c3aed72915fc818dceddb3b43f91ee8bf609999647df7253749322c0af4953ad1b0d21b00000000000000000000000000000000000000000000000000000000000000'
  at: 9943990
  from: '0x101dc51f91e724ea173c05b4869e8c28c28b7fff'
  is: 0x
  says: that payout passes one block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: payout-changed
  call: '0x635f7d626942afe186a66156ce8b7df5d4681f73'
  data: '0x58cb5e5a000000000000000000000000336f29f0a6b8ccf1a64111e1304c14132c7f0bea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000084bf66b4c50000000000000000000000009b7b2b4f7a391b6f14a81221ae0920a9735b67fb0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f00000000000000000000000000000000000000000000000085031442d98c6fda7fa6e9ce21fdf3ee77c0b2698eae1ef79cdaaeaf40145fc541e50d01df4f1451000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004168fbc2963638de77e8e40202661e4f355e78745f8d8987646dfb33b3de1caeaa5aee807ed73cb355f078cc12c01f271574f2d43ac896b92e38b3e677226917701b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e8b57168ce0e7542f82a306b597e165b8dad4d08104e5a4bfa92150c4d0c3aed72915fc818dceddb3b43f91ee8bf609999647df7253749322c0af4953ad1b0d21b00000000000000000000000000000000000000000000000000000000000000'
  at: 9943990
  from: '0x101dc51f91e724ea173c05b4869e8c28c28b7fff'
  reverts_with: Invalid signature
  says: with one digit of the user's signature changed it is refused, though the hub sends it
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: rate-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a1530c4c41db0b0b2bb646cb5eb1a67b7158667'
  at: 9943978
  is: 3414457948084006289258293
  says: the DAI held by Uniswap's exchange when the hub made its deposit
  for:
  - evidence-2
  - whose
  - justification
  - notes
- id: rate-price
  call: '0x2a1530c4c41db0b0b2bb646cb5eb1a67b7158667'
  fn: getEthToTokenInputPrice(uint256)(uint256)
  args:
  - '49870000000000000'
  at: 9943978
  is: '9555746386285967695'
  says: then Uniswap gave this much DAI for the user's ETH, after its 0.3% fee
  for:
  - evidence-2
  - whose
  - justification
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a245-62ad-7596-b9cc-9ec9b434cab8"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every exit needs both owners signatures, shown by running the real payout with one digit of the user signature changed; the user deposit left in full at Uniswap reserves of that block, so what remains is the hub money: MEDIUM."
  claims: "c8479020104cccb70afd2368a3d07f31991b0186dd49ce873e87ad24d8bf0185"
related: []
---

## What happens

This Connext Indra channel pays out only by a transaction both owners signed. The hub keeps the user's signatures to take its share out later; if the user's account takes real code, they stop counting and the hub's funds stay locked. The amended rules do not help: only the user's code could vouch.

## Evidence

- Every payout goes through [execTransaction](https://etherscan.io/address/0x1239fc3a33c443f78ad87a38f58de744ba49d4ea#code), which refuses it unless each owner's signature recovers to that owner.
- The [hub](https://etherscan.io/tx/0x6f68bb80537ba619a8645dcb683a35af57521469c1bcc9c63feac0560c27dc66) put in 20 DAI and the user 0.04987 ETH; a [payout](https://etherscan.io/tx/0xbf179f9b53962a6d0f668e9db15480367cab8ef6e8b4de6ea9fc00f2aff5812f) of 9.58 DAI, exactly that ETH's worth at Uniswap's rate, went out.
- The [channel](https://etherscan.io/address/0x635f7d626942afe186a66156ce8b7df5d4681f73) holds 0.04987 ETH and 10.42 DAI, the hub's 20 DAI less that payout; both owners are accounts without code.

## Reviewer notes

### Mechanism

The address is a fixed proxy that delegates to Indra's MinimumViableMultisig master copy 0x1239fc3a (unverified; the bytecode carries Indra's message prefix and revert reasons, and matches the solc 0.5.11 source at connext/indra 92a0d619). Its only state-changing functions are setup, refused once owners are set, and execTransaction, which marks the transaction hash used, then requires each owner's ECDSA signature over the hash with the Indra prefix, and only then runs the call or delegatecall. Indra pays every exit this way: a withdrawal, or after a dispute the conditional transaction both owners signed when the channel opened, so each owner relies on the other's signatures it already holds. A dispute (ChallengeRegistry 0x61ec23ff) moves no money itself: its result is paid by that same execTransaction, so the hub has no exit without the user's signature. There is no timeout path: neither owner can take anything out alone, whatever the dispute registry says. If the user's account takes real code, every held transaction carrying its signature fails and the 0.04987 ETH and 10.42 DAI stay locked. The proxy has no upgrade function; changing slot 0 would itself need a transaction both owners signed. State: the user deposited 0.04987 ETH (block 9,943,976), the hub 20 DAI (9,943,978); one payout of 9.5845 DAI went to 0x9b7b2b4f (9,943,991), about what Uniswap gave for 0.04987 ETH that block. What is left is the hub's 20 DAI less that payout, plus the ETH the payout matched, so on the chain's record it is the hub's money.

### Checks

- Header facts: this address alone, at block 26,680,000. The scaffold read no proxy; the slot-0 and code checks show it.
- Ruled out: taken back without migrating: no path pays out without both signatures, and refusing to co-sign does not void the commitments the hub holds (lead's ruling on #4769, under #3673).
- Ruled out: a user share on chain: the user's account sent only its deposit, and the 9.5845 DAI recorded withdrawn is, to the last digit, all of the user's ETH at Uniswap's reserves in block 9,943,978 (49870000000000000 × DAI reserve / ETH reserve).
- Four transactions touched the channel, all in April 2020 (Xatu).
- Dispute windows: none is running. The multisig has none, and the ChallengeRegistry of this Indra release has had no transaction since its deployment (Etherscan).
- Rating: no update path, and by the channel's own state all that is left is the hub's, the operator of these channels: MEDIUM. An in-channel payment to the user after that would leave no trace on chain; nothing points to one.

### History

- 2026-12-23: filed from study ecrecover-caller-census (#4769), as PQ-15 under the lead's ruling of 09:38 UTC; rated MEDIUM from its own state: no update path, and on the chain's record only the hub's money is left.
- 2026-12-23: #4828: confirmed by another agent; the payout run again, the user's share settled from Uniswap's reserves, the dispute path read. Rating kept.
