---
id: crosschainvaultapp-7c71a87b-sgn-message-unlock
format: 2
title: Cross-chain vault releases locked tokens on forgeable Celer messages
status: confirmed
severity: HIGH
justification: Forged SGN signatures release the vault's tokens; the app cannot change, and users exit only while its operator allows.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  name: "CrossChainVaultApp"
  project: illuminex
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c71a87b3e4d5f02281815c137de90baa44cd0c6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x000000000000000000000000000000000000dead"
value:
  usd: 161549
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Tell depositors to bridge their tokens back out while the operator lets them; nobody can change the app's bus or senders.
evidence_level: source
primitive: ecrecover
checks:
- id: bus
  call: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  fn: messageBus()(address)
  is: "0x4066d196a423b2b3b8b054f4f40efb47a74e200c"
  says: "the app takes messages from Celer's MessageBus"
  for: [what]
- id: verify-message
  source: "0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8"
  file: contracts/message/messagebus/MessageBusReceiver.sol
  line: 225
  has: "IBridge(liquidityBridge).verifySigs(abi.encodePacked(domain, messageId), _sigs, _signers, _powers);"
  says: "the bus delivers a message once the Bridge's SGN signer set signs it"
  for: [what, justification]
- id: recover
  source: "0x5427fefa711eff984124bfbb1ab6fbf5e3da1820"
  file: Signers.sol
  line: 106
  has: "address signer = _hash.recover(_sigs[i]);"
  says: "each SGN signature is recovered with ECDSA"
  for: [what, justification]
- id: sender-check
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 83
  has: 'require(allowedSenders[srcContract][_srcChainId], "Unauthorised sender");'
  says: "the app checks only the sender and chain the bus passes, which the message names"
  for: [what, evidence-1]
- id: unlock
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 136
  has: "vault.unlock(srcAddress, amount);"
  says: "a BurnAndUnlock command unlocks the token and amount the message names"
  for: [what, evidence-1, justification]
- id: to-endpoint
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 88
  has: "ERC20(token).safeTransfer(address(endpoint), amount);"
  says: "the unlocked tokens go to the app's endpoint"
  for: [what, notes]
- id: endpoint
  call: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  fn: endpoint()(address)
  is: "0x0e10307df6f69298642b462a7c42fed19828298c"
  says: "the app's endpoint"
  for: [what, notes]
- id: receive
  source: "0x0e10307df6f69298642b462a7c42fed19828298c"
  file: contracts/illuminex/op/MultichainEndpoint.sol
  line: 270
  has: "_transferTokensTo(dstAddress, _token, _amount);"
  says: "a Receive command pays the tokens to the address the message names"
  for: [what, justification]
- id: vault
  call: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  fn: vault()(address)
  is: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  says: "the vault that holds the app's locked tokens"
  for: [evidence-2]
- id: vault-unlock
  source: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  file: contracts/illuminex/chainvault/CrossChainVault.sol
  line: 70
  has: 'require(lockedAssets[msg.sender][asset] >= amount, "Insufficient locked balance");'
  says: "the vault releases up to what the app has locked"
  for: [notes]
- id: locked-usdt
  call: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  fn: lockedAssets(address,address)(uint256)
  args: ["0x7c71a87b3e4d5f02281815c137de90baa44cd0c6", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: 103572722114
  says: "103,572.72 USDT locked for the app"
  for: [evidence-2, justification]
- id: locked-usdc
  call: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  fn: lockedAssets(address,address)(uint256)
  args: ["0x7c71a87b3e4d5f02281815c137de90baa44cd0c6", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: 14094687530
  says: "14,094.69 USDC locked for the app"
  for: [evidence-2]
- id: locked-weth
  call: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  fn: lockedAssets(address,address)(uint256)
  args: ["0x7c71a87b3e4d5f02281815c137de90baa44cd0c6", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: 29398236837270314667
  says: "29.40 WETH locked for the app"
  for: [evidence-2]
- id: owner
  call: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  fn: owner()(address)
  is: "0x000000000000000000000000000000000000dead"
  says: "the app's owner is the dead address"
  for: [justification, action]
- id: no-bus-setter
  selector: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  fn: setMessageBus(address)
  absent: true
  says: "the app has no function to change its bus"
  for: [justification, action]
- id: sender-once
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 69
  has: 'require(!allowedSenderSetup[senders[i].srcChainId], "Sender is already setup");'
  says: "a chain's allowed sender is set once"
  for: [action, notes]
- id: sender-allowed
  call: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  fn: allowedSenders(address,uint64)(bool)
  args: ["0xf1b7f2a92bb1d5cc7434d871417df11b8e8837fd", "23294"]
  is: true
  says: "the sender on chain 23294 is allowed"
  for: [what, notes]
- id: unlock-tx
  tx: "0xf6505219887f066e790adae306606c156e63ba363de124d2df86979a8a46decb"
  to: "0x4066d196a423b2b3b8b054f4f40efb47a74e200c"
  ok: true
  says: "a message-only execution through the bus"
  for: [evidence-3]
- id: unlock-log
  logs: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  topic: "0xc1c90b8e0705b212262c0dbd7580efe1862c2f185bf96899226f7596beb2db09"
  from: 24570183
  to: 24570183
  topics: ["0x0000000000000000000000007c71a87b3e4d5f02281815c137de90baa44cd0c6"]
  min: 1
  has: "000000000000000000000000000000000000000000000000000000030e289fd2"
  says: "in that block the vault unlocked 13,124.41 USDT for the app"
  for: [evidence-3]
- id: project-path
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 159
  has: "function lockAndMint(address to, uint64 chainId, address token, uint256 amount, bytes memory message) public payable {"
  says: "the verified source sits under contracts/illuminex/"
  for: [project]
- id: lock-user
  source: "0x0e10307df6f69298642b462a7c42fed19828298c"
  file: contracts/illuminex/op/MultichainEndpoint.sol
  line: 178
  has: "IERC20(token).safeTransferFrom(msg.sender, address(this), amount);"
  says: "a user's proxyPass takes the user's own tokens"
  for: [whose, notes]
- id: lock-and-mint
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 165
  has: "amount = vault.lock(token, amount);"
  says: "the app locks those tokens in the vault"
  for: [whose, notes]
- id: vault-lock
  source: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  file: contracts/illuminex/chainvault/CrossChainVault.sol
  line: 62
  has: "lockedAssets[msg.sender][asset] += amountAfterFee;"
  says: "the vault books them as locked for the app"
  for: [whose, notes]
- id: fallback
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 100
  has: "status = endpoint.executeMessageWithTransferFallback("
  says: "a reverted delivery falls back to the endpoint's fallback, and a revert there reverts the release"
  for: [justification, notes]
- id: wrapper-setter
  source: "0x0e10307df6f69298642b462a7c42fed19828298c"
  file: contracts/illuminex/op/MultichainEndpoint.sol
  line: 96
  has: "function setNativeWrapper(address _wrapper) public onlyOwner {"
  says: "the endpoint's owner can set the native wrapper to any token"
  for: [justification, action, notes]
- id: wrapper-withdraw
  source: "0x0e10307df6f69298642b462a7c42fed19828298c"
  file: contracts/illuminex/op/MultichainEndpoint.sol
  line: 254
  has: "IWROSE(_token).withdraw(_amount);"
  says: "a payout of the wrapper token calls withdraw on it"
  for: [justification, action, notes]
- id: fallback-pays
  source: "0x0e10307df6f69298642b462a7c42fed19828298c"
  file: contracts/illuminex/op/MultichainEndpoint.sol
  line: 228
  has: "_transferTokensTo(sender, _token, _amount);"
  says: "the fallback pays through the same transfer, so it reverts the same way"
  for: [justification, notes]
- id: wrapper-now
  call: "0x0e10307df6f69298642b462a7c42fed19828298c"
  fn: nativeWrapper()(address)
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: "the wrapper is WETH today"
  for: [notes]
- id: usdt-no-withdraw
  selector: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: withdraw(uint256)
  absent: true
  says: "USDT has no withdraw, so setting it as wrapper makes USDT payouts revert"
  for: [justification, notes]
- id: endpoint-owner
  call: "0x0e10307df6f69298642b462a7c42fed19828298c"
  fn: owner()(address)
  is: "0x381869396aa346a1daa1ec8628eb1e70cdd06355"
  says: "the endpoint's owner"
  for: [justification, action, notes]
- id: owner-key
  code: "0x381869396aa346a1daa1ec8628eb1e70cdd06355"
  is: empty
  says: "the endpoint owner is a key, presumed live"
  for: [notes]
- id: bus-admin
  storage: "0x4066d196a423b2b3b8b054f4f40efb47a74e200c"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000520d812604e7b2ce71819fdbfe9ac40e56327f8f"
  says: "the MessageBus's proxy admin"
  for: [notes]
- id: bus-admin-owner
  call: "0x520d812604e7b2ce71819fdbfe9ac40e56327f8f"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: "that admin has no owner, so the bus cannot be upgraded"
  for: [notes]
sources:
- who: "misilva73:be0f9cfd-4db2-4f1f-9a15-9b1349508c67"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the bus verifies SGN ECDSA signatures, the app checks only the passed sender, unlocks what the message names from the vault's locked balance and pays the named address; the locked balances, the endpoint owner's wrapper lever, the renounced app owner and the bus admin's zero owner all read as stated at the block. No other card covers this address."
  claims: "8ca47f40c650c7baeea410eaaf361462e4868e0b488c935f78431e240852ce50"
related: [messagebus-4066d196-signer-quorum, bridge-5427fefa-signer-quorum]
---

## What happens

This app takes Celer messages from the MessageBus, which accepts them on ECDSA signatures of the SGN signer set. A message-only BurnAndUnlock from an allowed sender unlocks the vault's tokens and pays them to the address the message names, so forged signatures empty the vault.

## Evidence

- [executeMessage](https://etherscan.io/address/0x7c71a87b3e4d5f02281815c137de90baa44cd0c6#code) checks only the sender the bus passes, then unlocks the token and amount the message names.
- [The vault](https://etherscan.io/address/0xee6c6d360216f270bf9dacf85bed79c772cb9f4c#code) holds 103,572 USDT, 14,094 USDC and 29.4 WETH, about $161,549, locked for this app.
- [A message-only execution](https://etherscan.io/tx/0xf6505219887f066e790adae306606c156e63ba363de124d2df86979a8a46decb) through the bus unlocked 13,124 USDT from the vault.

## Reviewer notes

### Mechanism

MessageBus 0x4066d196 verifies the SGN signatures through Bridge 0x5427fefa (ECDSA, over two thirds of power) and calls executeMessage(srcContract, srcChainId, message, executor) here. The app requires allowedSenders[srcContract][srcChainId] (line 83), decodes (lockData, data), and for BurnAndUnlock calls vault.unlock(token, amount) (line 136); the vault 0xee6c6d36 releases up to lockedAssets[app][token] (line 70). The app sends the tokens to endpoint 0x0e10307d (line 88) and calls executeMessageWithTransfer; a Receive command pays dstAddress from the message (line 270), and on a revert the fallback pays the preprocessed sender. A message-only call needs no recorded transfer: the signatures are the only guard.

### Checks

- Not a proxy: proxy slots empty, no DELEGATECALL, no upgrade selector
- owner() at block 26,620,000: 0x000000000000000000000000000000000000dead
- Verified as CrossChainVaultApp; the app itself holds $0
- Found for #2719 from MessageBus's Executed logs, blocks 24,020,000 to 26,620,000: 13 executions, 11 message-only, all to this app and all successful; the other 2 carried transfers. No bus log in the last 600,000 blocks.
- Allowed senders (SetAuthorisedSender logs since creation at block 19,084,168): one per chain for 23294, 23295, 97, 5, 421613 and 56; each chain is set once (line 69) and the owner is 0x…dead, so none can change.
- No setMessageBus selector: the bus is fixed at construction.
- 100,000 USD0 sits in the vault unlocked; not counted.
- Value: what the vault holds locked for the app, priced on chain (WETH 1,494.19): about $161,549 escrow. Depositors lock their own tokens through the endpoint's proxyPass, lockAndMint and the vault's lock.
- Exit: depositors leave from Sapphire through the app 0xf1b7f2a9 there (proxyPass, then burnAndUnlock), which calls PrivateWrapperFactory 0xb539f1d0 functions guarded by whenNotPaused; its owner is 0x38186939, read on Sapphire, so not a check here. On Ethereum, the endpoint owner 0x38186939 (a key, nonce 0, presumed live) can set the native wrapper to USDT or USDC: the payout and its fallback then call withdraw, revert, and the release reverts. The vault owner's allowed assets do not gate unlock.
- MessageBus: its EIP-1967 admin is a ProxyAdmin whose owner() is zero, so the bus cannot be upgraded either.
- Rated HIGH by the #2719 ruling: users cannot exit alone while one operator can pause or block them, and nobody can change the app. CRITICAL was considered; it does not apply while users can still move.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: written for #2719 from MessageBus's Executed logs; three questions left open.
- 2026-12-15: checked for #2735: project from the source path, value $161,549 escrow (was $0 held), re-rated MEDIUM to HIGH at step 2: users exit only while operator 0x38186939 does not pause or block them.
