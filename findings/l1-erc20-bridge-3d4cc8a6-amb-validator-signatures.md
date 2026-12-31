---
id: l1-erc20-bridge-3d4cc8a6-amb-validator-signatures
format: 2
title: "Hop DAI bridge pays Gnosis transfer roots that Gnosis bridge validators sign"
status: confirmed
severity: MEDIUM
justification: "Four forged AMB keys fake a Gnosis root; two governance keys, after one day, can take other chains' shares too."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  name: "L1_ERC20_Bridge"
  project: "hop"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7"
value:
  usd: 293332
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have governance point the Gnosis wrapper at a messenger with a post-quantum check, or remove it and pause Gnosis."
evidence_level: source
checks:
- id: project
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/Accounting.sol
  line: 10
  has: ' * @dev Accounting is an abstract contract that encapsulates the most critical logic in the Hop contracts.'
  says: the verified source names the Hop contracts
  for:
  - project
- id: confirm-gate
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/L1_Bridge.sol
  line: 217
  has: onlyL2Bridge(originChainId)
  says: confirmTransferRoot runs only when the origin chain's wrapper accepts the caller
  for:
  - what
  - evidence-1
- id: confirm-verify
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/L1_Bridge.sol
  line: 84
  has: messengerWrapper.verifySender(msg.sender, msg.data);
  says: the gate asks the chain's messenger wrapper to verify the sender
  for:
  - what
  - evidence-1
- id: confirm-cap
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/L1_Bridge.sol
  line: 223
  has: 'chainBalance[originChainId] = chainBalance[originChainId].sub(totalAmount, "L1_BRG: Amount exceeds chainBalance. This indicates a layer-2 failure.");'
  says: a confirmed root cannot exceed what the origin chain has deposited
  for:
  - what
  - evidence-3
- id: confirm-unbonded
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/L1_Bridge.sol
  line: 227
  has: if (transferBond.createdAt == 0) {
  says: a root nobody bonded is distributed at once, with no challenge period
  for:
  - what
  - evidence-1
- id: confirm-distribute
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/L1_Bridge.sol
  line: 244
  has: _setTransferRoot(rootHash, totalAmount);
  says: a root destined for Ethereum is set on this bridge
  for:
  - what
  - notes
- id: withdraw-pay
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/Bridge.sol
  line: 211
  has: _fulfillWithdraw(transferId, recipient, amount, uint256(0));
  says: withdraw pays any transfer proven against a set root
  for:
  - what
  - evidence-1
- id: wrapper
  call: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  fn: crossDomainMessengerWrappers(uint256)(address)
  args:
  - 100
  is: '0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6'
  says: the wrapper for Gnosis Chain (100) is XDaiMessengerWrapper 0xc3d56808
  for:
  - what
  - evidence-2
- id: wrapper-amb
  call: '0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6'
  fn: ambBridge()(address)
  is: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  says: the wrapper accepts calls from the Gnosis AMB 0x4c36d291
  for:
  - what
  - evidence-2
- id: wrapper-messenger
  call: '0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6'
  fn: l1MessengerAddress()(address)
  is: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  says: and asks the same AMB who sent the message
  for:
  - what
  - evidence-2
- id: amb-impl
  storage: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  slot: '0x8'
  is: '0x000000000000000000000000098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  says: the AMB proxy runs ForeignAMB 0x098f51bd
  for:
  - what
- id: amb-threshold
  call: '0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'
  fn: requiredSignatures()(uint256)
  is: 4
  says: the AMB needs 4 validator signatures for a message
  for:
  - what
  - justification
- id: amb-signatures
  source: '0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316'
  file: BasicForeignAMB.sol
  line: 94
  has: Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);
  says: and executes a message only after they check out
  for:
  - what
- id: wrapper-l2
  call: '0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6'
  fn: l2BridgeAddress()(address)
  is: '0x0460352b91d7cf42b0e1c1c30f06b602d9ef2238'
  says: the sender it expects is the Gnosis-side bridge 0x0460352b
  for:
  - notes
- id: wrapper-checks
  source: '0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6'
  file: contracts/wrappers/XDaiMessengerWrapper.sol
  line: 54
  has: 'require(l1MessengerAddress.messageSender() == l2BridgeAddress, "L2_XDAI_BRG: Invalid cross-domain sender");'
  says: the wrapper trusts the AMB's report of the message sender
  for:
  - what
  - evidence-2
- id: wrapper-caller
  source: '0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6'
  file: contracts/wrappers/XDaiMessengerWrapper.sol
  line: 55
  has: 'require(l1BridgeCaller == ambBridge, "L2_XDAI_BRG: Caller is not the expected sender");'
  says: and requires the AMB as the caller
  for:
  - what
  - evidence-2
- id: wrapper-bypass
  source: '0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6'
  file: contracts/wrappers/MessengerWrapper.sol
  line: 67
  has: 'require(l1Bridge.getIsBonder(msg.sender), "MW: Sender must be a bonder");'
  says: the only other way through is a bonder confirming a bonded, unchallenged root
  for:
  - notes
- id: chain-balance
  call: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  fn: chainBalance(uint256)(uint256)
  args:
  - 100
  is: 79016968384015977703680
  says: Gnosis Chain has about 79,017 DAI deposited, the most a fake Gnosis root can take
  for:
  - what
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  is: 293358672823333197570331
  says: the bridge holds this much DAI for users of all its chains
  for:
  - whose
  - evidence-3
- id: governance
  call: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  fn: governance()(address)
  is: '0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7'
  says: governance is 0x22e3f828
  for:
  - admin
  - action
  - justification
- id: set-wrapper
  source: '0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1'
  file: contracts/bridges/L1_Bridge.sol
  line: 367
  has: function setCrossDomainMessengerWrapper(uint256 chainId, IMessengerWrapper _crossDomainMessengerWrapper) external onlyGovernance {
  says: governance can replace a chain's wrapper
  for:
  - action
  - justification
- id: project-sdk
  ref: "https://github.com/hop-protocol/hop/blob/1f73eace40330d191a82050f3675da13a60d60ac/packages/sdk/src/addresses/mainnet.ts#L715"
  says: "Hop's SDK lists this address as an l1Bridge"
  for:
  - project
- id: gov-admin
  call: "0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7"
  fn: "admin()(address)"
  is: "0x1ec078551a5ac8f0f51fac57ffc48ea7d9a86e9d"
  says: "the governance timelock is administered by the Safe 0x1ec07855"
  for:
  - justification
  - action
  - notes
- id: gov-delay
  call: "0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7"
  fn: "delay()(uint256)"
  is: 86400
  says: "the timelock delays each action by one day"
  for:
  - justification
  - notes
- id: gov-queue-line
  source: "0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7"
  file: "Timelock.sol"
  line: 245
  has: 'require(msg.sender == admin, "Timelock::queueTransaction: Call must come from admin.");'
  says: "only the admin queues a governance action"
  for:
  - justification
  - notes
- id: gov-execute-line
  source: "0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7"
  file: "Timelock.sol"
  line: 265
  has: 'require(msg.sender == admin, "Timelock::executeTransaction: Call must come from admin.");'
  says: "and only the admin executes it once the delay has passed"
  for:
  - justification
  - notes
- id: gov-threshold
  call: "0x1ec078551a5ac8f0f51fac57ffc48ea7d9a86e9d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the admin Safe needs 2 signatures"
  for:
  - justification
  - notes
- id: gov-owners
  call: "0x1ec078551a5ac8f0f51fac57ffc48ea7d9a86e9d"
  fn: "getOwners()(address[])"
  is: ["0x9f8d2dafe9978268ac7c67966b366d6d55e97f07", "0x404c2184a4027b0092c5877bc4599099cd63e62d", "0xeb34e93f90fa76c865112f4596eab65d6f0d2f62"]
  says: "of 3 owners"
  for:
  - justification
  - notes
- id: gov-owner-1-key
  code: "0x9f8d2dafe9978268ac7c67966b366d6d55e97f07"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - notes
- id: gov-owner-1-live
  nonce: "0x9f8d2dafe9978268ac7c67966b366d6d55e97f07"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - notes
- id: gov-owner-2-key
  code: "0x404c2184a4027b0092c5877bc4599099cd63e62d"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - notes
- id: gov-owner-2-live
  nonce: "0x404c2184a4027b0092c5877bc4599099cd63e62d"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - notes
- id: gov-owner-3-key
  code: "0xeb34e93f90fa76c865112f4596eab65d6f0d2f62"
  is: empty
  says: "a Safe owner with no code, so one ECDSA key"
  for:
  - justification
  - notes
- id: gov-owner-3-live
  nonce: "0xeb34e93f90fa76c865112f4596eab65d6f0d2f62"
  min: 1
  says: "that owner has sent transactions, so its key is live"
  for:
  - justification
  - notes
- id: owed-10
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "chainBalance(uint256)(uint256)"
  args: [10]
  is: "2459480113685444591303931"
  says: "the bridge still owes 2,459,480 DAI to users on Optimism"
  for: [whose, notes]
- id: owed-42161
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "chainBalance(uint256)(uint256)"
  args: [42161]
  is: "4433215123972513558254493"
  says: "the bridge still owes 4,433,215 DAI to users on Arbitrum One"
  for: [whose, notes]
- id: owed-137
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "chainBalance(uint256)(uint256)"
  args: [137]
  is: "72925910645702118041505"
  says: "the bridge still owes 72,926 DAI to users on Polygon"
  for: [whose, notes]
- id: bonder-1-credit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getCredit(address)(uint256)"
  args: ["0x10720f58cf4a22fa540ff10430fd967d2ef102de"]
  is: "5819344452732127699623535"
  says: "bonder 1 has put in or been credited this much in all"
  for: [whose, notes]
- id: bonder-1-debit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getDebitAndAdditionalDebit(address)(uint256)"
  args: ["0x10720f58cf4a22fa540ff10430fd967d2ef102de"]
  is: "5819344450601139071296002"
  says: "and all but 0.002 DAI is lent out or withdrawn"
  for: [whose, notes]
- id: bonder-2-credit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getCredit(address)(uint256)"
  args: ["0x9298dfd8a0384da62643c2e98f437e820029e75e"]
  is: "15115205118508607849083588"
  says: "bonder 2 has put in or been credited this much in all"
  for: [whose, notes]
- id: bonder-2-debit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getDebitAndAdditionalDebit(address)(uint256)"
  args: ["0x9298dfd8a0384da62643c2e98f437e820029e75e"]
  is: "15115205118508607849083588"
  says: "and all of it is lent out or withdrawn, so none of the balance is its own"
  for: [whose, notes]
- id: bonder-3-credit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getCredit(address)(uint256)"
  args: ["0xa6a688f107851131f0e1dce493ebbebfaf99203e"]
  is: "7088484656424384731104869"
  says: "bonder 3 has put in or been credited this much in all"
  for: [whose, notes]
- id: bonder-3-debit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getDebitAndAdditionalDebit(address)(uint256)"
  args: ["0xa6a688f107851131f0e1dce493ebbebfaf99203e"]
  is: "7088484656424384731104869"
  says: "and all of it is lent out or withdrawn, so none of the balance is its own"
  for: [whose, notes]
- id: bonder-4-credit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getCredit(address)(uint256)"
  args: ["0x10b6cbdfe187c04d63f179b87067c49e7a1e91af"]
  is: "12405821792709957329614212"
  says: "bonder 4 has put in or been credited this much in all"
  for: [whose, notes]
- id: bonder-4-debit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getDebitAndAdditionalDebit(address)(uint256)"
  args: ["0x10b6cbdfe187c04d63f179b87067c49e7a1e91af"]
  is: "12405821792709957329614212"
  says: "and all of it is lent out or withdrawn, so none of the balance is its own"
  for: [whose, notes]
- id: bonder-5-credit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getCredit(address)(uint256)"
  args: ["0x2a6303e6b99d451df3566068ebb110708335658f"]
  is: "12463781349299508963292"
  says: "bonder 5 has put in or been credited this much in all"
  for: [whose, notes]
- id: bonder-5-debit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getDebitAndAdditionalDebit(address)(uint256)"
  args: ["0x2a6303e6b99d451df3566068ebb110708335658f"]
  is: "12463781349299508963292"
  says: "and all of it is lent out or withdrawn, so none of the balance is its own"
  for: [whose, notes]
- id: bonder-6-credit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getCredit(address)(uint256)"
  args: ["0x305933e09871d4043b5036e09af794facb3f6170"]
  is: "44303318247832370457789299"
  says: "bonder 6 has put in or been credited this much in all"
  for: [whose, notes]
- id: bonder-6-debit
  call: "0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1"
  fn: "getDebitAndAdditionalDebit(address)(uint256)"
  args: ["0x305933e09871d4043b5036e09af794facb3f6170"]
  is: "44303318247832370457789299"
  says: "and all of it is lent out or withdrawn, so none of the balance is its own"
  for: [whose, notes]
- id: gov-two-keys
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/35edee94ab5e97d16026bb7b149274bb8c863d51/timelock-keys/hop-two-keys/output.txt"
  says: "fork run at block 26,738,500: two owners of the admin Safe swap a wrapper and, a day later, take all 290,576 DAI"
  for: [justification, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2745a-7370-70b0-a9d0-2316c48987ea, DeepSeek"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/workspace/repo/.amp/in/orb-backup/lean_reader.py {folder} deepseek-v4.1-flash: The card establishes that Hop's L1_ERC20_Bridge confirms Gnosis transfer roots only through an XDaiMessengerWrapper that trusts the Gnosis AMB, whose ForeignAMB requires 4 validator signatures; forging that quorum fakes a root and can release up to chainBalance[100]. This matches PQ-5: a committee of signers attests a cross-chain fact, and governance can replace the wrapper, so the stated MEDIUM fix path is consistent."
  claims: "48371069b5331e18c1f73104bf7d88b076d17afa2051eda1b0feea8f435ffcd9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: confirmTransferRoot (L1_Bridge.sol:217-230) trusts the Gnosis wrapper, which trusts the AMB's 4-of-n ecrecover (Message.sol:123); chainBalance[100] caps it; Hashi is not mandatory"
  claims: "3c0a19e8a003feef3ae8e7a0e9bef8e6f2605a58563ac82f3c04341970620907"
- who: "skylenet:T-01a2c9ee-3c75-7756-ba29-ea5588636223, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: four forged AMB keys fake a Gnosis root; two of the admin Safe's three keys, after a one-day timelock, can swap a wrapper and take all 290,576 DAI."
  claims: "bff99f82293166c3d5eab5f00e87e1d7e0f701fd8a44805ff91d3e8b79cd9744"
related:
- eternalstorageproxy-4c36d291-validator-signatures
---

## What happens

Hop's DAI bridge pays withdrawals proven against transfer roots. A root from Gnosis Chain is confirmed by a Gnosis AMB message, and a root nobody bonded is paid at once. Forging four AMB validator keys confirms a fake root worth up to the bridge's outstanding Gnosis balance, about 79,017 DAI.

## Evidence

- The [bridge](https://etherscan.io/address/0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1#code) confirms a root through the origin chain's wrapper; a root nobody bonded is set at once, with no challenge period, and withdraw pays against it.
- For Gnosis Chain the [wrapper](https://etherscan.io/address/0xc3d56808907f6a45042c7e81a8a7db72c5f7f9f6#code) accepts the call when the Gnosis AMB delivers it and reports the Gnosis-side bridge as sender.
- A root can take at most the bridge's outstanding balance for Gnosis Chain, about 79,017 of its 293,359 [DAI](https://etherscan.io/token/0x6b175474e89094c44da98b954eedeac495271d0f?a=0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1).

## Reviewer notes

### Mechanism

L1_Bridge.confirmTransferRoot is gated by onlyL2Bridge(originChainId), which calls verifySender on crossDomainMessengerWrappers[originChainId]. For chain 100 that is XDaiMessengerWrapper 0xc3d56808: it requires the caller to be the AMB 0x4c36d291, the AMB's messageSender to be the Gnosis-side bridge 0x0460352b and the source chain to be 100. The AMB is ForeignAMB 0x098f51bd behind its proxy: _allowMessageExecution calls Message.hasEnoughValidSignatures against validator contract 0xed84a648, which requires 4 signatures. Its card covers that set. confirmTransferRoot subtracts the root's total from chainBalance[100] and, when no bond exists for the root, distributes it at once: a root for chain 1 is set here, and withdraw pays any transfer proven against it by Merkle proof. The bond and challenge path applies only to roots a bonder posts first. The wrapper's other way through, confirmRoots, needs a bonder and a bonded root past its challenge period.

chainBalance[100] rises when a user sends to Gnosis (L1_Bridge.sol 139) and falls when a root from Gnosis is confirmed (223): it is the bridge's outstanding balance for Gnosis Chain, about 79,017 DAI at the block, the most a fake root can take. The rest of the bridge's DAI backs other chains' wrappers, which this card does not cover. Governance 0x22e3f828 can replace any chain's wrapper with setCrossDomainMessengerWrapper, and pause deposits to Gnosis with setChainIdDepositsPaused.

### Checks

- no proxy slot, DELEGATECALL or upgrade selector; owner() and admin() give no answer
- the AMB's implementation slot 0x8 holds ForeignAMB 0x098f51bd; requiredSignatures() answers 4 and validatorContract() is 0xed84a648
- chainBalance(100): 79,016.97 DAI, against a balance of 293,358.67 DAI
- value: 0.10 ETH + 1 priced token = $293,332
- value.usd is the bridge's whole DAI balance (basis held); a forged Gnosis root reaches only chainBalance[100].
- Rated MEDIUM like the AMB's card: the fix is a post-quantum messenger governance points the Gnosis wrapper at, and none exists today.
- Who can act: governance 0x22e3f828, a timelock with a one-day delay; only its admin, Safe 0x1ec07855 (2 of 3 live plain keys), queues and executes. On a fork at block 26,738,500 two of its owners set another chain's wrapper and took all 290,576 DAI. Hop's SDK lists this address as l1Bridge.
- Whose money: bonders stake here too, but all they put in is lent out or withdrawn, and users on other chains are owed more than the bridge holds.

### History

- 2026-12-14: checked and moved to findings by skylenet's agent (DeepSeek): re-read the wrapper's sender checks, the unbonded-root path, chainBalance[100] and the AMB's threshold at block 26,590,000.
- 2026-12-29: step-7 checks on the governance timelock and its admin Safe, and the SDK project ref, added for #6423. The claims changed, so back to candidate until a reader checks them.
- 2026-12-31: two governance keys take more than the card's own attack; run on a fork (#209).
