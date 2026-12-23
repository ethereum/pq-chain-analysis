---
id: contract-ff892745-signature-rechecked
format: 2
title: 'Channel hub loses its balance if the user''s account takes real code'
status: confirmed
severity: MEDIUM
justification: 'No update path, and on the chain''s record what is left is the hub''s own money: only the operator''s funds are at stake.'
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xff8927454c3796124e7f00121616b8c495c7f893"
  name:
  project: connext
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xff8927454c3796124e7f00121616b8c495c7f893#code
  proxy_of: "0x1239fc3a33c443f78ad87a38f58de744ba49d4ea"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 20
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the channel''s balance with both owners'' signatures before either account takes real code; the code cannot change.'
evidence_level: onchain
checks:
- id: proxy
  storage: "0xff8927454c3796124e7f00121616b8c495c7f893"
  slot: "0x0"
  is: "0x0000000000000000000000001239fc3a33c443f78ad87a38f58de744ba49d4ea"
  says: "the proxy's first slot, the master copy it delegates every call to, is 0x1239fc3a"
  for: [proxy_of, upgradeable, what]
- id: proxy-code
  code: "0xff8927454c3796124e7f00121616b8c495c7f893"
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
  call: "0xff8927454c3796124e7f00121616b8c495c7f893"
  fn: "getOwners()(address[])"
  is: ["0x101dc51f91e724ea173c05b4869e8c28c28b7fff", "0xd7562503a49245b4f99876b70f0aa3163bb0d08b"]
  says: "the two owners are the hub 0x101dc51f and the user 0xd7562503"
  for: [what, whose, evidence-3]
- id: setup-locked
  call: "0xff8927454c3796124e7f00121616b8c495c7f893"
  fn: "setup(address[])()"
  args: [["0x1111111111111111111111111111111111111122"]]
  from: "0x1111111111111111111111111111111111111122"
  reverts_with: Contract has been set up before
  says: "the owners cannot be set again"
  for: [upgradeable, notes]
- id: exec-refused
  call: "0xff8927454c3796124e7f00121616b8c495c7f893"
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
  code: "0xd7562503a49245b4f99876b70f0aa3163bb0d08b"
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
- id: user-deposit
  tx: '0xece70035d40c900684ae8ff6d4039ef65d8c20849b77054dc1ccfa5df8fe30de'
  to: '0xff8927454c3796124e7f00121616b8c495c7f893'
  ok: true
  says: 'the user deposited 0.04787 ETH'
  for: [evidence-2, whose, notes]
- id: payout-1
  tx: '0xd63d2297de7c7d2a86b1ff469727839d68cbd43a073a78e39113294a115bbdbb'
  to: '0xff8927454c3796124e7f00121616b8c495c7f893'
  ok: true
  says: 'a transaction both owners signed paid that ETH out'
  for: [evidence-2, whose, notes]
- id: user-deposit-2
  tx: '0x481aa6cb2df5409f2892e76b83edce256ed584e8c2cd92f861570c3982cb6c30'
  to: '0xff8927454c3796124e7f00121616b8c495c7f893'
  ok: true
  says: 'the user deposited 0.05366 ETH'
  for: [evidence-2, whose, notes]
- id: payout
  tx: '0xc1a66a7e0c17631965ef119a26cbb0bf5523c9227455f41f6f7a8a5a9dc878d3'
  to: '0xff8927454c3796124e7f00121616b8c495c7f893'
  ok: true
  says: 'a second co-signed transaction paid that ETH out'
  for: [evidence-2, whose, action, notes]
- id: hub-dai-in
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x000000000000000000000000101dc51f91e724ea173c05b4869e8c28c28b7fff', '0x000000000000000000000000ff8927454c3796124e7f00121616b8c495c7f893']
  from: 9961730
  to: 9961730
  count: 1
  has: '000000000000000000000000000000000000000000000001158e460913d00000'
  says: 'the hub moved 20 DAI into the channel'
  for: [evidence-3, whose, justification, notes]
- id: dai-held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: 'balanceOf(address)(uint256)'
  args: ['0xff8927454c3796124e7f00121616b8c495c7f893']
  is: '20000000000000000000'
  says: 'the channel holds 20 DAI, all of the hub''s'
  for: [what, evidence-3, whose, justification]
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0xff8927454c3796124e7f00121616b8c495c7f893']
  is: '6'
  says: 'the channel holds 6 wei of ETH'
  for: [evidence-3, whose]
- id: withdrawn-record
  call: '0xff8927454c3796124e7f00121616b8c495c7f893'
  fn: 'totalAmountWithdrawn(address)(uint256)'
  args: ['0x0000000000000000000000000000000000000000']
  is: '101532639708475486'
  says: "the channel records the user's two deposits withdrawn, less 6 wei"
  for: [evidence-2, whose, justification, notes]
- id: no-dai-out
  call: '0xff8927454c3796124e7f00121616b8c495c7f893'
  fn: 'totalAmountWithdrawn(address)(uint256)'
  args: ['0x6b175474e89094c44da98b954eedeac495271d0f']
  is: '0'
  says: and no DAI withdrawn
  for: [evidence-3, whose, notes]
- id: payout-real
  call: '0xff8927454c3796124e7f00121616b8c495c7f893'
  data: '0x58cb5e5a000000000000000000000000336f29f0a6b8ccf1a64111e1304c14132c7f0bea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000084bf66b4c50000000000000000000000009b7b2b4f7a391b6f14a81221ae0920a9735b67fb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bea46937f97ac38b45efec6de7281ab6c1faee38b8b362466a5754ba7af986a7dfc40aed674b14000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bcc86984c0573119fae68baa49b0af19bd28fbef4167eb95e14567e00d0b4ae03c22f142810871a38373ee59cc9c78e44869a411434d224182dfeb7b6ab0ae941b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413cfed4e46baf1097114638667704d72efae87bf1465103b8b2c3e27dc373dde0430c8b6b5c26734ca975e93ee892a43df981a56d92e5791350b296e69022b0451b00000000000000000000000000000000000000000000000000000000000000'
  at: 9961791
  from: '0x101dc51f91e724ea173c05b4869e8c28c28b7fff'
  is: 0x
  says: that payout passes one block before it was sent
  for: [what, evidence-1, notes]
- id: payout-changed
  call: '0xff8927454c3796124e7f00121616b8c495c7f893'
  data: '0x58cb5e5a000000000000000000000000336f29f0a6b8ccf1a64111e1304c14132c7f0bea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000084bf66b4c50000000000000000000000009b7b2b4f7a391b6f14a81221ae0920a9735b67fb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bea46937f97ac38b45efec6de7281ab6c1faee38b8b362466a5754ba7af986a7dfc40aed674b14000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041bcc86984c0573119fae68baa49b0af19bd28fbef4167eb95e14567e00d0b4ae03c22f142810871a38373ee59cc9c78e44869a411434d224182dfeb7b6ab0ae941b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413cfe14e46baf1097114638667704d72efae87bf1465103b8b2c3e27dc373dde0430c8b6b5c26734ca975e93ee892a43df981a56d92e5791350b296e69022b0451b00000000000000000000000000000000000000000000000000000000000000'
  at: 9961791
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
  note: "tools/verify_card.py, another model, from --prepare: Both user deposits left in co-signed payouts and only the hub's 20 DAI remains; every exit, disputes included, needs both owners' signatures and the proxy cannot change."
  claims: "fb82be37edfb9a0dc1a472bc448f332f309f220a6b68d56ec6937f695937a253"
related:
- contract-635f7d62-signature-rechecked
---

## What happens

This Connext Indra channel pays out only by a transaction both owners signed. The hub needs the user's signature to take its 20 DAI out. If the user's account takes real code, signatures the hub holds stop counting and the DAI stays locked; only the user's own code could vouch.

## Evidence

- Every payout goes through [execTransaction](https://etherscan.io/address/0x1239fc3a33c443f78ad87a38f58de744ba49d4ea#code), which refuses it unless each owner's signature recovers to that owner.
- The user deposited 0.04787 and 0.05366 ETH, and two co-signed payouts, [the first](https://etherscan.io/tx/0xd63d2297de7c7d2a86b1ff469727839d68cbd43a073a78e39113294a115bbdbb) and [the second](https://etherscan.io/tx/0xc1a66a7e0c17631965ef119a26cbb0bf5523c9227455f41f6f7a8a5a9dc878d3), took both out again.
- The [channel](https://etherscan.io/address/0xff8927454c3796124e7f00121616b8c495c7f893) still holds the 20 DAI the hub [put in](https://etherscan.io/tx/0x6c27f36250d963f66cd83ef573e541000c9aa71537126a9a8674f744eba06495); both owners are accounts without code.

## Reviewer notes

### Mechanism

The address is a fixed proxy that delegates to Indra's MinimumViableMultisig master copy 0x1239fc3a (unverified; its bytecode carries Indra's message prefix and revert reasons, and matches the source at connext/indra 92a0d619). Its only state-changing functions are setup, refused once owners are set, and execTransaction, which requires each owner's ECDSA signature over the transaction hash and then runs the call or delegatecall. Indra pays every exit this way, so each owner relies on the other's signatures it already holds. A dispute's result is paid by that same execTransaction: the ChallengeRegistry only records challenges and outcomes, and the conditional-transaction target pays an outcome when the multisig delegatecalls it. There is no timeout path and no exit that avoids the other owner's signature. If either owner's account takes real code, every held transaction with its signature fails. The proxy has no upgrade function.

State: the user deposited 0.04787 ETH (block 9,961,726), the hub 20 DAI (9,961,730). Co-signed payouts sent that ETH to 0xcbec1558 (9,961,751) and a second deposit of 0.05366 ETH (9,961,788) to 0x9b7b2b4f (9,961,792), each less 3 wei. The withdrawn record is the user's two deposits less 6 wei, so the user's part is nothing and the hub's part is all 20 DAI and 6 wei: 100%, `whose` is operator.

### Checks

- eth_getCode at block 26,660,000: 119 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0xff8927454c3796124e7f00121616b8c495c7f893: not verified
- value at block 26,660,000: 0.00 ETH + 1 priced token = $20
- Ruled out: an exit the hub can make alone: execTransaction needs both signatures, and setup is refused.
- Ruled out: an exit through a dispute: the registry only records challenges and outcomes, and the multisig pays an outcome through execTransaction, so it needs both signatures too.
- Ruled out: a user share on chain: both of its deposits left again, and no DAI ever did.
- All calls and token transfers of the channel were read from Xatu, from its first in April 2020 to the block; the balances and the counters match them. The only one after April 2020 is an airdrop of 27,568 BTT (0xc6699281) in block 14,171,841, which neither owner paid in.
- Whose arithmetic: the withdrawn record 0.101532639708475486 ETH is the user's two deposits less 6 wei, so the hub's part is 100% of the 20 DAI and 6 wei left.
- Rating: as contract-635f7d62: only the operator's money is left. An off-chain payment to the user would leave no trace on chain; nothing points to one.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4844: filed as another channel of contract-635f7d62's master copy, rated from its own state.
- 2026-12-23: #4855: confirmed; the dispute path read, and no exit avoids the other owner's signature.
