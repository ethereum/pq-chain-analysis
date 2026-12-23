---
id: contract-9b11d8ff-signature-rechecked
format: 2
title: 'Channel user cannot get its DAI out if the hub''s account takes real code'
status: confirmed
severity: CRITICAL
justification: 'No update path: the user relies on the hub''s signatures for the DAI it paid in, and the hub can void them by migrating.'
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f"
  name:
  project: connext
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f#code
  proxy_of: "0x1239fc3a33c443f78ad87a38f58de744ba49d4ea"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 25
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay out the channel''s balance with both owners'' signatures before either account takes real code; the code cannot change.'
evidence_level: onchain
checks:
- id: proxy
  storage: "0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f"
  slot: "0x0"
  is: "0x0000000000000000000000001239fc3a33c443f78ad87a38f58de744ba49d4ea"
  says: "the proxy's first slot, the master copy it delegates every call to, is 0x1239fc3a"
  for: [proxy_of, upgradeable, what]
- id: proxy-code
  code: "0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f"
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
  call: "0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f"
  fn: "getOwners()(address[])"
  is: ["0x101dc51f91e724ea173c05b4869e8c28c28b7fff", "0x9ff36d9c0b2cdb68c55945d5bbc1fd1d3afc34d7"]
  says: "the two owners are the hub 0x101dc51f and the user 0x9ff36d9c"
  for: [what, whose, evidence-3]
- id: setup-locked
  call: "0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f"
  fn: "setup(address[])()"
  args: [["0x1111111111111111111111111111111111111122"]]
  from: "0x1111111111111111111111111111111111111122"
  reverts_with: Contract has been set up before
  says: "the owners cannot be set again"
  for: [upgradeable, notes]
- id: exec-refused
  call: "0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f"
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
  code: "0x9ff36d9c0b2cdb68c55945d5bbc1fd1d3afc34d7"
  is: empty
  says: "the user's account has no code"
  for: [evidence-3, action]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price"
  for: [what]
- id: challenge-registry
  ref: https://github.com/connext/indra/blob/92a0d619ad4302eb171843f878a60a259077260d/modules/contracts/contracts/adjudicator/ChallengeRegistry.sol
  says: "the dispute registry records challenges and outcomes and has no function that moves ETH or tokens"
  for: [what, notes]
- id: conditional-target
  ref: https://github.com/connext/indra/blob/92a0d619ad4302eb171843f878a60a259077260d/modules/contracts/contracts/funding/ConditionalTransactionDelegateTarget.sol
  says: "a dispute's outcome is paid only when the multisig delegatecalls this target, which reads the registry's outcome"
  for: [what, notes]
- id: eth-usd
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestAnswer()(int256)
  is: '149940000000'
  says: "the ETH/USD feed reads $1,499.40 at the block"
  for: [whose, notes]
- id: dai-usd
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: latestAnswer()(int256)
  is: '99970255'
  says: "the DAI/USD feed reads $0.9997 at the block"
  for: [whose, notes]
- id: user-deposit
  tx: '0x403beda08352f223b54fb5264c5e9b1b7b646092bb70311e2296269ae1479fa5'
  to: '0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f'
  ok: true
  says: 'the user deposited 0.003252 ETH into the channel'
  for: [evidence-2, whose, notes]
- id: hub-dai-in
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x000000000000000000000000101dc51f91e724ea173c05b4869e8c28c28b7fff', '0x0000000000000000000000009b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f']
  from: 9925717
  to: 9925717
  count: 1
  has: '000000000000000000000000000000000000000000000001158e460913d00000'
  says: 'the hub moved 20 DAI into the channel'
  for: [evidence-2, whose, notes]
- id: payout
  tx: '0xf1e422c4ef46748a89ec586feba420bb0adb7fcbafc4b3b008b847f4e1a969af'
  to: '0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f'
  ok: true
  says: 'the hub sent an execTransaction with both owners'' signatures, and it succeeded'
  for: [evidence-2, action, notes]
- id: payout-dai
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000009b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f', '0x0000000000000000000000009ff36d9c0b2cdb68c55945d5bbc1fd1d3afc34d7']
  from: 9925778
  to: 9925778
  count: 1
  has: '0000000000000000000000000000000000000000000000000817697c6ea0b9d1'
  says: 'that payout sent 0.5831 DAI from the channel to the user'
  for: [evidence-2, whose, notes]
- id: user-dai-back
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000009ff36d9c0b2cdb68c55945d5bbc1fd1d3afc34d7', '0x0000000000000000000000009b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f']
  from: 9925782
  to: 9925782
  count: 1
  has: '0000000000000000000000000000000000000000000000000817697c6ea0b9d1'
  says: 'four blocks later the user sent the same 0.5831 DAI back into the channel'
  for: [what, evidence-2, whose, justification, notes]
- id: dai-held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f']
  is: '20000000000000000000'
  says: 'the channel holds 20 DAI: the 20 of the hub, less 0.5831 paid out, plus the 0.5831 the user put back'
  for: [what, evidence-3, whose, justification]
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f']
  is: '3252000000000000'
  says: 'the channel holds 0.003252 ETH'
  for: [evidence-3, whose]
- id: withdrawn-record
  call: '0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f'
  fn: 'totalAmountWithdrawn(address)(uint256)'
  args: ['0x6b175474e89094c44da98b954eedeac495271d0f']
  is: '583050659920656849'
  says: the channel records 0.5831 DAI withdrawn in all, so nothing left it after the user paid in
  for: [what, whose, justification, notes]
- id: no-eth-out
  call: '0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f'
  fn: 'totalAmountWithdrawn(address)(uint256)'
  args: ['0x0000000000000000000000000000000000000000']
  is: '0'
  says: and no ETH withdrawn
  for: [whose, notes]
- id: payout-real
  call: '0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f'
  data: '0x58cb5e5a000000000000000000000000336f29f0a6b8ccf1a64111e1304c14132c7f0bea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000084bf66b4c50000000000000000000000009ff36d9c0b2cdb68c55945d5bbc1fd1d3afc34d70000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000817697c6ea0b9d1a5d910635a029758c2bc4eec09ef82b43c9bf7d340d82e9ee45572b9a05ed5ea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bfa27ef640fb607ff9c9ca8d40388389f9c249ad63717bfaccb8e6f1c5eb6d0e5f6388ab12a34cdeae31df416987976f99152550a4a27306ebb531bfab52c66e1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fb4ce1403416b910988f18389f98c14fca5a4c07a49b51dbaab8a57677ba048f0405a1b03c571e60e69893885587a4a388707ed72715968eedd98c7409f2587e1c00000000000000000000000000000000000000000000000000000000000000'
  at: 9925777
  from: '0x101dc51f91e724ea173c05b4869e8c28c28b7fff'
  is: 0x
  says: that payout passes one block before it was sent
  for: [what, evidence-1, notes]
- id: payout-changed
  call: '0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f'
  data: '0x58cb5e5a000000000000000000000000336f29f0a6b8ccf1a64111e1304c14132c7f0bea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000084bf66b4c50000000000000000000000009ff36d9c0b2cdb68c55945d5bbc1fd1d3afc34d70000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000817697c6ea0b9d1a5d910635a029758c2bc4eec09ef82b43c9bf7d340d82e9ee45572b9a05ed5ea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bfa27ef640fb607ff9c9ca8d40388389f9c249ad63717bfaccb8e6f1c5eb6d0e5f6388ab12a34cdeae31df416987976f99152550a4a27306ebb531bfab52c66e1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fb4c11403416b910988f18389f98c14fca5a4c07a49b51dbaab8a57677ba048f0405a1b03c571e60e69893885587a4a388707ed72715968eedd98c7409f2587e1c00000000000000000000000000000000000000000000000000000000000000'
  at: 9925777
  from: '0x101dc51f91e724ea173c05b4869e8c28c28b7fff'
  reverts_with: Invalid signature
  says: 'with one digit of the second signature changed it is refused, though the hub sends it'
  for: [what, evidence-1, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a34b-9375-727a-83da-89f3f105e675, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The user's returned 0.5831 DAI can only leave through execTransaction with both owners' signatures; the dispute path pays through it too, and neither the owners nor the proxy can change."
  claims: "10ebb88c1cda210e4dcaca59d48ce7854a147bdf3c0bc2578139c67623e48fb5"
- who: "skylenet:T-01a2a34b-9375-727a-83da-89f3f105e675, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The user's returned 0.5831 DAI can only leave through execTransaction with both owners' signatures; the dispute path pays through it too, and neither the owners nor the proxy can change."
  claims: "4f8056fa828e76754ca292cb0f299e5c0f07630891a24284f4fd1971ca6ecd04"
related:
- contract-635f7d62-signature-rechecked
---

## What happens

This Connext Indra channel pays out only by a transaction both owners signed. The user put 0.5831 DAI back into it and relies on the hub's signatures to take it out. If the hub's account takes real code, they stop counting and the DAI stays locked; only the hub's own code could vouch.

## Evidence

- Every payout goes through [execTransaction](https://etherscan.io/address/0x1239fc3a33c443f78ad87a38f58de744ba49d4ea#code), which refuses it unless each owner's signature recovers to that owner.
- After a [payout of 0.5831 DAI](https://etherscan.io/tx/0xf1e422c4ef46748a89ec586feba420bb0adb7fcbafc4b3b008b847f4e1a969af) to the user, the user [sent the same amount back](https://etherscan.io/tx/0xcaf8773901ffd0720bb208b948cb57ea65cfdee53fdcaed6049ff2fe476e57c4); nothing has left the channel since.
- The [channel](https://etherscan.io/address/0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f) holds 0.003252 ETH and 20 DAI; both owners are accounts without code.

## Reviewer notes

### Mechanism

The address is a fixed proxy that delegates to Indra's MinimumViableMultisig master copy 0x1239fc3a (unverified; its bytecode carries Indra's message prefix and revert reasons, and matches the source at connext/indra 92a0d619). Its only state-changing functions are setup, refused once owners are set, and execTransaction, which requires each owner's ECDSA signature over the transaction hash and then runs the call or delegatecall. Indra pays every exit this way, so each owner relies on the other's signatures it already holds. A dispute's result is paid by that same execTransaction: the ChallengeRegistry only records challenges and outcomes, and the conditional-transaction target pays an outcome when the multisig delegatecalls it. There is no timeout path and no exit that avoids the other owner's signature. If either owner's account takes real code, every held transaction with its signature fails. The proxy has no upgrade function.

State: the user deposited 0.003252 ETH (block 9,925,715) and the hub 20 DAI (9,925,717). A co-signed payout sent the user 0.5831 DAI (9,925,778), about that ETH's worth, so on the chain's record the ETH became the hub's. The user then sent the 0.5831 DAI back (9,925,782). So 0.5831 DAI is the user's, and the ETH and 19.4169 DAI are the hub's. At the block's feed prices the hub's part is about $24.29 of $24.87 (97.7%) and the user's 0.5831 DAI about $0.58: `whose` is mixed. It works both ways: if the user's account takes real code, the hub's share is locked.

### Checks

- eth_getCode at block 26,660,000: 119 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0x9b11d8ff55bcc4cad0166f9b4a6dc47b5ebf0f7f: not verified
- value at block 26,660,000: 0.00 ETH + 1 priced token = $25
- Ruled out: a refund the user can make alone: execTransaction needs both signatures, and setup is refused.
- Ruled out: an exit through a dispute: the registry only records outcomes, and the multisig pays one through execTransaction, so it needs both signatures too.
- Ruled out: money taken out since: totalAmountWithdrawn still reads the one payout.
- All calls and token transfers of the channel were read from Xatu, from its first in April 2020 to the block; the balances and the counters match them. The only one after April 2020 is an airdrop of 45,110 BTT (0xc6699281) in block 14,171,841, which neither owner paid in.
- Feed prices at the block: ETH/USD 1499.40, DAI/USD 0.9997; the hub's part is 97.7% of $24.87 and the user's 0.5831 DAI $0.58: `whose` is mixed.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4844: filed as another channel of contract-635f7d62's master copy, rated from its own state.
- 2026-12-23: #4855: confirmed at CRITICAL under the lead's 13:54 ruling on #4844; the dispute path read, and no exit avoids the other owner's signature.
