---
id: l1-erc20-bridge-22b1cbb8-amb-validator-signatures
format: 2
title: "Hop MATIC bridge pays Gnosis transfer roots that Gnosis bridge validators sign"
status: confirmed
severity: MEDIUM
justification: "Four forged AMB keys fake a Gnosis root; two governance keys, after one day, can take other chains' shares too."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  name: "L1_ERC20_Bridge"
  project: "hop"
  label:
  code: verified
  code_url: https://etherscan.io/address/0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2#code
  proxy_of:
  copies: 2
  family: '0x21ce46f668c6d18befbd724f3f2c42527b610fc87cedacb4ae5049ee74a20cff'
  upgradeable: "no"
  admin: "0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7"
value:
  usd: 0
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
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/Accounting.sol"
  line: 10
  has: " * @dev Accounting is an abstract contract that encapsulates the most critical logic in the Hop contracts."
  says: "the verified source names the Hop contracts"
  for:
  - project
- id: confirm-gate
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/L1_Bridge.sol"
  line: 217
  has: "onlyL2Bridge(originChainId)"
  says: "confirmTransferRoot runs only when the origin chain's wrapper accepts the caller"
  for:
  - what
  - evidence-1
- id: confirm-verify
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/L1_Bridge.sol"
  line: 84
  has: "messengerWrapper.verifySender(msg.sender, msg.data);"
  says: "the gate asks the chain's messenger wrapper to verify the sender"
  for:
  - what
  - evidence-1
- id: confirm-cap
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/L1_Bridge.sol"
  line: 223
  has: 'chainBalance[originChainId] = chainBalance[originChainId].sub(totalAmount, "L1_BRG: Amount exceeds chainBalance. This indicates a layer-2 failure.");'
  says: "a confirmed root cannot exceed what the origin chain has deposited"
  for:
  - what
  - evidence-3
- id: confirm-unbonded
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/L1_Bridge.sol"
  line: 227
  has: "if (transferBond.createdAt == 0) {"
  says: "a root nobody bonded is distributed at once, with no challenge period"
  for:
  - what
  - evidence-1
- id: confirm-distribute
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/L1_Bridge.sol"
  line: 244
  has: "_setTransferRoot(rootHash, totalAmount);"
  says: "a root destined for Ethereum is set on this bridge"
  for:
  - what
  - notes
- id: withdraw-pay
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/Bridge.sol"
  line: 211
  has: "_fulfillWithdraw(transferId, recipient, amount, uint256(0));"
  says: "withdraw pays any transfer proven against a set root"
  for:
  - what
  - evidence-1
- id: wrapper
  call: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  fn: "crossDomainMessengerWrappers(uint256)(address)"
  args: [100]
  is: "0xcc0aceb13a902d0bfba37ad5d876320c7b590099"
  says: "the wrapper for Gnosis Chain (100) is XDaiMessengerWrapper 0xcc0aceb1"
  for:
  - what
  - evidence-2
- id: wrapper-amb
  call: "0xcc0aceb13a902d0bfba37ad5d876320c7b590099"
  fn: "ambBridge()(address)"
  is: "0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e"
  says: "the wrapper accepts calls from the Gnosis AMB 0x4c36d291"
  for:
  - what
  - evidence-2
- id: wrapper-messenger
  call: "0xcc0aceb13a902d0bfba37ad5d876320c7b590099"
  fn: "l1MessengerAddress()(address)"
  is: "0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e"
  says: "and asks the same AMB who sent the message"
  for:
  - what
  - evidence-2
- id: amb-impl
  storage: "0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e"
  slot: "0x8"
  is: "0x000000000000000000000000098f51bdfb5d6d319dd4fdf06b64773d25bd1316"
  says: "the AMB proxy runs ForeignAMB 0x098f51bd"
  for:
  - what
- id: amb-threshold
  call: "0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e"
  fn: "requiredSignatures()(uint256)"
  is: 4
  says: "the AMB needs 4 validator signatures for a message"
  for:
  - what
  - justification
- id: amb-signatures
  source: "0x098f51bdfb5d6d319dd4fdf06b64773d25bd1316"
  file: "BasicForeignAMB.sol"
  line: 94
  has: "Message.hasEnoughValidSignatures(_data, _signatures, validatorContract(), true);"
  says: "and executes a message only after they check out"
  for:
  - what
- id: wrapper-l2
  call: "0xcc0aceb13a902d0bfba37ad5d876320c7b590099"
  fn: "l2BridgeAddress()(address)"
  is: "0x7ac71c29fedf94bac5a5c9ab76e1dd12ea885ccc"
  says: "the sender it expects is the Gnosis-side bridge 0x7ac71c29"
  for:
  - notes
- id: wrapper-checks
  source: "0xcc0aceb13a902d0bfba37ad5d876320c7b590099"
  file: "contracts/wrappers/XDaiMessengerWrapper.sol"
  line: 54
  has: 'require(l1MessengerAddress.messageSender() == l2BridgeAddress, "L2_XDAI_BRG: Invalid cross-domain sender");'
  says: "the wrapper trusts the AMB's report of the message sender"
  for:
  - what
  - evidence-2
- id: wrapper-caller
  source: "0xcc0aceb13a902d0bfba37ad5d876320c7b590099"
  file: "contracts/wrappers/XDaiMessengerWrapper.sol"
  line: 55
  has: 'require(l1BridgeCaller == ambBridge, "L2_XDAI_BRG: Caller is not the expected sender");'
  says: "and requires the AMB as the caller"
  for:
  - what
  - evidence-2
- id: wrapper-bypass
  source: "0xcc0aceb13a902d0bfba37ad5d876320c7b590099"
  file: "contracts/wrappers/MessengerWrapper.sol"
  line: 67
  has: 'require(l1Bridge.getIsBonder(msg.sender), "MW: Sender must be a bonder");'
  says: "the only other way through is a bonder confirming a bonded, unchallenged root"
  for:
  - notes
- id: chain-balance
  call: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  fn: "chainBalance(uint256)(uint256)"
  args: [100]
  is: 18062630911247796264239
  says: "Gnosis Chain has about 18,063 MATIC deposited, the most a fake Gnosis root can take"
  for:
  - what
  - evidence-3
- id: held
  call: "0x7d1afa7b718fb893db30a3abc0cfc608aacfebb0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"]
  is: 371147358233908278684375
  says: "the bridge holds this much MATIC for users of all its chains"
  for:
  - whose
  - evidence-3
- id: governance
  call: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  fn: "governance()(address)"
  is: "0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7"
  says: "governance is 0x22e3f828"
  for:
  - admin
  - action
  - justification
- id: set-wrapper
  source: "0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2"
  file: "contracts/bridges/L1_Bridge.sol"
  line: 367
  has: "function setCrossDomainMessengerWrapper(uint256 chainId, IMessengerWrapper _crossDomainMessengerWrapper) external onlyGovernance {"
  says: "governance can replace a chain's wrapper"
  for:
  - action
  - justification
- id: project-sdk
  ref: "https://github.com/hop-protocol/hop/blob/1f73eace40330d191a82050f3675da13a60d60ac/packages/sdk/src/addresses/mainnet.ts#L678"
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
- id: gov-two-keys
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/35edee94ab5e97d16026bb7b149274bb8c863d51/timelock-keys/hop-two-keys/output.txt"
  says: "fork run at block 26,738,500: two owners of the admin Safe swap a wrapper and, a day later, take 353"
  for: [justification, notes]
sources:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both gaps closed: timelock 0x22e3f828 has the Safe 0x1ec07855 (2 of 3, live key owners) as sole queue/execute admin, 1-day delay; Hop's SDK lists this l1Bridge. MEDIUM, whose users, unchanged."
  claims: "5e10cd58b6e2d02ab610bb9c9f7c1d69a3d58474c38844e2eb716fa35ec73d59"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Diff vs main: justification, one `gov-two-keys` ref, the 'who can act' note and a History line. Delay 86,400, admin-only queue and run, 2-of-3 plain live keys re-ran ok. MEDIUM stands."
  claims: "12665f4b3b7078a39b8df31bb4dae4998abea7e6ccdcf5d626f0c5e2871b33fc"
related:
- l1-erc20-bridge-3666f603-amb-validator-signatures
- l1-erc20-bridge-3d4cc8a6-amb-validator-signatures
---

## What happens

Hop's MATIC bridge pays withdrawals proven against transfer roots. A root from Gnosis Chain is confirmed by a Gnosis AMB message, and a root nobody bonded is paid at once. Forging four AMB validator keys confirms a fake root worth up to the bridge's outstanding Gnosis balance, about 18,063 MATIC.

## Evidence

- The [bridge](https://etherscan.io/address/0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2#code) confirms a root through the origin chain's wrapper; a root nobody bonded is set at once, with no challenge period, and withdraw pays against it.
- For Gnosis Chain the [wrapper](https://etherscan.io/address/0xcc0aceb13a902d0bfba37ad5d876320c7b590099#code) accepts the call when the Gnosis AMB delivers it and reports the Gnosis-side bridge as sender.
- A root can take at most the bridge's outstanding balance for Gnosis Chain, about 18,063 of its 371,147 [MATIC](https://etherscan.io/token/0x7d1afa7b718fb893db30a3abc0cfc608aacfebb0?a=0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2).

## Reviewer notes

### Mechanism

L1_ERC20_Bridge is Hop's MATIC bridge on Ethereum, made by the deployer and run by the governance of the carded USDC and DAI bridges, with the same L1_Bridge code. L1_Bridge.confirmTransferRoot is gated by onlyL2Bridge(originChainId), which calls verifySender on crossDomainMessengerWrappers[originChainId]. For chain 100 that is XDaiMessengerWrapper 0xcc0aceb1: it requires the caller to be the AMB 0x4c36d291, the AMB's messageSender to be the Gnosis-side bridge 0x7ac71c29 and the source chain to be 100. The AMB runs ForeignAMB 0x098f51bd, whose _allowMessageExecution needs 4 validator signatures; the AMB validator set has its own card. confirmTransferRoot subtracts the root's total from chainBalance[100] and, when no bond exists for the root, distributes it at once, and withdraw pays any transfer proven against it. chainBalance[100] is the bridge's outstanding balance for Gnosis Chain, about 18,063 MATIC at the block, the most a fake root can take; the rest backs other chains' wrappers, which this card does not cover. Governance 0x22e3f828 can replace any chain's wrapper with setCrossDomainMessengerWrapper. Rated MEDIUM like the carded USDC bridge: the fix is a post-quantum messenger governance points the Gnosis wrapper at, and none exists today.

### Checks

- eth_getCode at block 26,733,000: 19,373 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,733,000: no answer
- Sourcify for 0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2: verified, name L1_ERC20_Bridge
- value at block 26,733,000: 0.00 ETH + 0 priced tokens = $0
- deployer 0x924ac9910c09a0215b06458653b30471a152022f, the deployer of the carded USDC and DAI bridges; its creations were all read for governance() 0x22e3f828 (#6288)
- value.usd is the bridge's whole MATIC balance, by basis held; the part a forged Gnosis root can reach is chainBalance[100], read above
- Who can act: governance 0x22e3f828, a timelock with a one-day delay; only its admin, Safe 0x1ec07855 (2 of 3 live plain keys), queues and executes. On a fork at block 26,738,500 two of its owners set another chain's wrapper and took 353,074 of 371,147 MATIC, through one chain's wrapper. Hop's SDK lists this address as l1Bridge.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000; found by listing the creations of the deployer of the carded Hop USDC and DAI bridges (#6288).
- 2026-12-29: step-7 checks on the governance timelock and its admin Safe, and the SDK project ref, added for #6423.
- 2026-12-31: two governance keys take more than the card's own attack; run on a fork (#209).
