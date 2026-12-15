---
id: messagebus-4066d196-signer-quorum
format: 2
title: Celer's MessageBus trusts keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: A forged SGN signer set delivers any message to the apps; the bus cannot switch its verifier.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x4066d196a423b2b3b8b054f4f40efb47a74e200c"
  name: "MessageBus"
  project: celer
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4066d196a423b2b3b8b054f4f40efb47a74e200c#code
  proxy_of: "0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x520d812604e7b2ce71819fdbfe9ac40e56327f8f"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a MessageBus that checks post-quantum signatures and have the apps point at it.
evidence_level: source
checks:
- id: verify-message
  source: '0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8'
  file: contracts/message/messagebus/MessageBusReceiver.sol
  line: 225
  has: IBridge(liquidityBridge).verifySigs(abi.encodePacked(domain, messageId), _sigs, _signers, _powers);
  says: executeMessage checks the SGN signatures before it calls the receiver
  for:
  - what
  - evidence-1
  - justification
- id: receiver-call
  source: '0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8'
  file: contracts/message/messagebus/MessageBusReceiver.sol
  lines:
  - 451
  - 454
  has: 'address(_route.receiver).call{value: msg.value}( abi.encodeWithSelector( bytes4(keccak256(bytes("executeMessage(address,uint64,bytes,address)"))), _route.sender,'
  says: it calls the receiver the message names, with the sender the message names
  for:
  - what
  - evidence-1
  - justification
- id: verify-transfer
  source: '0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8'
  file: contracts/message/messagebus/MessageBusReceiver.sol
  line: 356
  has: require(IBridge(bridgeAddr).transfers(transferId) == true, "bridge relay not exist");
  says: a message with a transfer needs a transfer id the bridge already recorded
  for:
  - notes
- id: liquidity-bridge
  call: '0x4066d196a423b2b3b8b054f4f40efb47a74e200c'
  fn: liquidityBridge()(address)
  is: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  says: it verifies through cBridge's Bridge, which holds the signer set
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x4066d196a423b2b3b8b054f4f40efb47a74e200c'
  fn: owner()(address)
  is: '0x606d8cfd3f4ed07314f5a1f1802dd4663308b175'
  says: the owner is the MessageBusOwner vote contract
  for:
  - evidence-3
  - notes
- id: owner-fee
  source: '0x606d8cfd3f4ed07314f5a1f1802dd4663308b175'
  file: contracts/governed-owner/customized/MessageBusOwner.sol
  line: 99
  has: function proposeSetMsgFee(
  says: one external proposal kind sets the message fee
  for:
  - evidence-3
  - notes
- id: owner-gas
  source: '0x606d8cfd3f4ed07314f5a1f1802dd4663308b175'
  file: contracts/governed-owner/customized/MessageBusOwner.sol
  line: 118
  has: function proposeSetPreExecuteMessageGasUsage(address _target, uint256 _usage) external {
  says: the other external proposal kind sets the pre-execute gas usage
  for:
  - evidence-3
  - notes
- id: owner-hash
  source: '0x606d8cfd3f4ed07314f5a1f1802dd4663308b175'
  file: contracts/governed-owner/customized/MessageBusOwner.sol
  line: 141
  has: require(keccak256(abi.encodePacked(_type, _target, _data)) == p.dataHash, "data hash not match");
  says: an execution must match the data a proposal created
  for:
  - evidence-3
  - notes
- id: admin-owner
  call: '0x520d812604e7b2ce71819fdbfe9ac40e56327f8f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the proxy admin has no owner, so the proxy cannot be upgraded
  for:
  - notes
- id: nft-bus
  call: '0xfc6b18d694f2d137db762b152736ba098f9808d9'
  fn: messageBus()(address)
  is: '0x4066d196a423b2b3b8b054f4f40efb47a74e200c'
  says: Celer's NFT bridge delivers through this bus
  for:
  - evidence-2
  - notes
- id: nft-sender
  source: '0xfc6b18d694f2d137db762b152736ba098f9808d9'
  file: contracts/message/apps/NFTBridge.sol
  line: 147
  has: if (paused() || sender != destBridge[srcChid]) {
  says: the NFT bridge trusts the sender the bus passes it
  for:
  - what
  - evidence-2
- id: nft-release
  source: '0xfc6b18d694f2d137db762b152736ba098f9808d9'
  file: contracts/message/apps/NFTBridge.sol
  line: 154
  has: try INFT(nftMsg.nft).transferFrom(address(this), nftMsg.user, nftMsg.id) {
  says: it releases a locked NFT to the user the message names
  for:
  - what
  - evidence-2
  - justification
- id: nft-mint
  source: '0xfc6b18d694f2d137db762b152736ba098f9808d9'
  file: contracts/message/apps/NFTBridge.sol
  line: 161
  has: try INFT(nftMsg.nft).bridgeMint(nftMsg.user, nftMsg.id, nftMsg.uri) {
  says: it mints a bridged NFT to the user the message names
  for:
  - what
  - evidence-2
- id: nft-paused
  call: '0xfc6b18d694f2d137db762b152736ba098f9808d9'
  fn: paused()(bool)
  is: false
  says: the NFT bridge is not paused
  for:
  - notes
- id: signers
  logs: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  topic: '0xf126123539a68393c55697f617e7d1148e371988daed246c2f41da99965a23f8'
  from: 26616918
  to: 26616918
  count: 1
  has: '00000000000000000000000055f4a1bfc655cf55ed325f2338a1dee84f754df200000000000000000000000057c96a00f9ff7b25cb5cf964f1a191be9321b8c8000000000000000000000000954adc74481634b4d278c459853b4e6cc17ae8d200000000000000000000000098e9d288743839e96a8005a6b51c770bbf7788c00000000000000000000000009a66644084108a1bc23a9ccd50d6d63e53098db60000000000000000000000009ac5279013edfec74c5c2976fc831ad0527402e0000000000000000000000000a73b339c3fae27bedf7cb72d9d000b08fc899609000000000000000000000000bfa2f68bf9ad60dc3cfb1cef04730eb7fa251424000000000000000000000000c74acab8c0a340f585d008cb521d64d2554171a8000000000000000000000000cf12dd34d7597d06ff98f85d2b9483d9d5f7d952000000000000000000000000d10c833f4305e1053a64bc738c550381f48104ca000000000000000000000000f4151eebfa1b9c87dd92c8243a18b1baef8c1813'
  says: at block 26,616,918 the signer set became these 12 SGN keys
  for:
  - evidence-1
  - notes
- id: sshash
  call: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  fn: ssHash()(bytes32)
  is: '0x03162f941ef6ebe5fe83e505c304263662902594b92ed9a4fbab4c1986a1be57'
  says: the stored hash of the signer set at the block
  for:
  - evidence-1
  - notes
- id: quorum
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 100
  has: uint256 quorum = (totalPower * 2) / 3 + 1;
  says: a quorum is over two thirds of the total signing power
  for:
  - what
  - evidence-1
  - justification
- id: recover
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 106
  has: address signer = _hash.recover(_sigs[i]);
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: reset
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 72
  has: function resetSigners(address[] calldata _signers, uint256[] calldata _powers) external onlyOwner {
  says: the Bridge's owner can install another ECDSA signer set after a notice
  for:
  - notes
  - action
- id: docs
  ref: https://github.com/celer-network/celerim-docs/blob/b50dec7d31bcb98417ba57a7cefb93d177a60079/developer/contract-addresses-and-rpc-info.md
  says: Celer's own IM docs list this address as the MessageBus on Ethereum
  for:
  - project
- id: vaultapp-bus
  call: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  fn: messageBus()(address)
  is: "0x4066d196a423b2b3b8b054f4f40efb47a74e200c"
  says: "a cross-chain vault app takes messages from this bus"
  for: [what, notes]
- id: vaultapp-unlock
  source: "0x7c71a87b3e4d5f02281815c137de90baa44cd0c6"
  file: contracts/illuminex/chainvault/CrossChainVaultApp.sol
  line: 136
  has: "vault.unlock(srcAddress, amount);"
  says: "a message-only BurnAndUnlock unlocks the token and amount the message names"
  for: [what, justification]
- id: vaultapp-locked
  call: "0xee6c6d360216f270bf9dacf85bed79c772cb9f4c"
  fn: lockedAssets(address,address)(uint256)
  args: ["0x7c71a87b3e4d5f02281815c137de90baa44cd0c6", "0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: 103572722114
  says: "its vault holds 103,572.72 USDT locked for it"
  for: [what, notes]
- id: vaultapp-executed
  logs: "0x4066d196a423b2b3b8b054f4f40efb47a74e200c"
  topic: "0xa635eb05143f74743822bbd96428928de4c8ee8cc578299749be9425c17bb34d"
  from: 24570183
  to: 24570183
  topics: ["0x0000000000000000000000007c71a87b3e4d5f02281815c137de90baa44cd0c6"]
  min: 1
  says: "the bus executed message-only messages to that app"
  for: [notes]
sources:
- who: "skylenet:T-01a2745a-9d12-759f-8d6d-741ffcc26b7a"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMessage verifies through Bridge 0x5427fefa's verifySigs (MessageBusReceiver 225) and calls the receiver the message names; the proxy admin has no owner, so the verifier stays"
  claims: "ac3dfc85ef0bcff3bbac8083262cc9345bbcba2177486736655ea179849ddcbf"
- who: "misilva73:be0f9cfd-4db2-4f1f-9a15-9b1349508c67, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: MessageBusReceiver.sol:225 verifies via Bridge.verifySigs (ECDSA quorum, Signers.sol:100-106), no function can change the verifier, and the signed path is live: no pause flag, vault app endpoint set, executions succeeded."
  claims: "48ec6db3188abddf7fabecf441effae89af496caa0d5fcb58cb815771e4dbdc8"
- who: "misilva73:be0f9cfd-4db2-4f1f-9a15-9b1349508c67, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: MessageBusReceiver.sol:225 verifies via Bridge ECDSA quorum (Signers.sol:100-106); no owner or admin path changes the verifier, no pause on the bus, vault app executions succeeded (status 1)."
  claims: "48729c670418367c1b05fd655757a99b0e4af4547c497f82f6c4868f0edfd704"
related:
- crosschainvaultapp-7c71a87b-sgn-message-unlock
- bridge-5427fefa-signer-quorum
- peggedtokenbridge-16365b45-signer-quorum
- peggedtokenbridgev2-52e4f244-signer-quorum
---

## What happens

Celer's MessageBus hands a message to the app it names once the SGN's weighted signer set signs it, and passes a sender the message chooses. A quantum attacker who derives enough signer keys makes apps trust forged messages: a vault app unlocks its tokens and Celer's NFT bridge moves NFTs.

## Evidence

- [executeMessage](https://etherscan.io/address/0x4066d196a423b2b3b8b054f4f40efb47a74e200c#code) checks the SGN signatures through the Bridge, then calls the receiver and sender the message names.
- [Celer's NFT bridge](https://etherscan.io/address/0xfc6b18d694f2d137db762b152736ba098f9808d9#code) acts on a message-only message, releasing a locked NFT or minting one to the user it names.
- [The bus's owner](https://etherscan.io/address/0x606d8cfd3f4ed07314f5a1f1802dd4663308b175#code) can propose only message fees and the pre-execute gas, and its proxy admin has no owner.

## Reviewer notes

### Mechanism

executeMessage(_message, _route, _sigs, _signers, _powers) computes a message id over (type, sender, receiver, srcChainId, srcTxHash, chainid, message), requires it unexecuted, marks it pending, and calls IBridge(liquidityBridge).verifySigs over (domain, messageId) — the Bridge 0x5427fefa's weighted ECDSA check — then calls _route.receiver with executeMessage(address,uint64,bytes,address), passing _route.sender, _route.srcChainId, the message and msg.sender. executeMessageWithTransfer and executeMessageWithTransferRefund use the same check over a transfer id that the Bridge, a vault or a pegged bridge must already have recorded, then call the receiver with the transfer fields.

### Checks

- proxy: implementation 0x479ec366 (verified MessageBus), EIP-1967 admin slot 0x520d8126, a ProxyAdmin whose owner() answers zero, so no upgrade is live
- owner(): 0x606d8cfd (MessageBusOwner), whose external proposals are only setFeePerByte/setFeeBase and setPreExecuteMessageGasUsage, and whose execution must match the hash a proposal created
- liquidityBridge() 0x5427fefa, pegBridge() 0x16365b45, pegBridgeV2() 0x52e4f244, pegVault() 0xb37d31b2, pegVaultV2() 0x7510792a
- signer set: the SignersUpdated event at block 26,616,918 lists 12 signers whose powers sum to 1,523,786,617,104,638,666,400,122,309; their keccak256 over the padded arrays equals ssHash 0x03162f941ef6ebe5fe83e505c304263662902594b92ed9a4fbab4c1986a1be57 read at the block, so a forged quorum needs over 1,015,857,744,736,425,777,600,081,540 of that power, which the five largest keys alone reach
- the Bridge's owner is SimpleGovernance 0xf380166f; noticePeriod 604,800 seconds and resetTime at its maximum
- Celer's NFT bridge 0xfc6b18d6 has messageBus() = this address and is not paused (nft-paused); an explorer lead shows no NFT ever moved to or from it; its executeMessage releases a locked NFT or calls bridgeMint to the user the message names, after checking sender == destBridge[srcChid]
- value at the block: 1e-07 WETH and no other priced token; the tool's $0 is its holdings, and the escrow basis is what a forged message can release in the apps
- Rated MEDIUM: the bus cannot switch the verifier it calls, so the fix is a new bus that the apps point at, not a setting here

- #2719: Executed logs, blocks 24,020,000 to 26,620,000: 13 executions, 11 message-only, all to vault app 0x7c71a87b, which unlocks tokens from vault 0xee6c6d36 (103,572.72 USDT and more locked for it): its own entry.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26620000 and written from the checks above.
- 2026-12-14: checked for #2633: every claim holds at the block; kept a candidate: no app found that releases or mints value on a forged message-only message.
- 2026-12-15: question answered for #2719: a vault app releases value on message-only messages; confirmed, MEDIUM kept.
