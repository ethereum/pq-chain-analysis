---
id: transferswapper-578c55fa-rotate-signer-before-migrating
format: 2
title: 'TransferSwapper: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Transfers are shut at the block (bus fee unpayable). The owner can switch bus; then a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  name: TransferSwapper
  code: verified
  code_url: https://etherscan.io/address/0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
value:
  usd: 4057
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/SigVerifier.sol
  line: 30
  has: address _signer = _hash.recover(_feeSig);
  says: verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/SigVerifier.sol
  line: 31
  has: require(_signer == signer, "invalid signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/SigVerifier.sol
  line: 23
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  fn: signer()(address)
  is: '0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043'
  says: The signer it keeps in storage is 0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043 at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: verify-cross
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/TransferSwapper.sol
  line: 211
  has: _verifyFee(_desc, _amountIn, _tokenIn);
  says: the signature is checked only after the same-chain branch has returned, so only for a cross-chain transfer
  for:
  - what
  - evidence-1
  - notes
- id: message-nonempty
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/TransferSwapper.sol
  line: 370
  has: message = abi.encode(
  says: the request message is an ABI-encoded struct, never empty
  for:
  - evidence-1
  - notes
- id: bus-send-1
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/lib/MessageSenderLib.sol
  line: 148
  has: 'IMessageBus(_messageBus).sendMessageWithTransfer{value: _fee}('
  says: a liquidity bridge transfer always calls the message bus's sendMessageWithTransfer
  for:
  - what
  - evidence-1
  - notes
- id: bus-send-2
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/lib/MessageSenderLib.sol
  line: 197
  has: 'IMessageBus(_messageBus).sendMessageWithTransfer{value: _fee}('
  says: a pegged-token deposit transfer always calls the message bus's sendMessageWithTransfer
  for:
  - what
  - evidence-1
  - notes
- id: bus-send-3
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/lib/MessageSenderLib.sol
  line: 248
  has: 'IMessageBus(_messageBus).sendMessageWithTransfer{value: _fee}('
  says: a pegged-token burn transfer always calls the message bus's sendMessageWithTransfer
  for:
  - what
  - evidence-1
  - notes
- id: bus
  call: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  fn: messageBus()(address)
  is: '0x4066d196a423b2b3b8b054f4f40efb47a74e200c'
  says: the message bus it calls at the block
  for:
  - what
  - evidence-2
  - notes
- id: bus-impl
  storage: '0x4066d196a423b2b3b8b054f4f40efb47a74e200c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000479ec366ae4ec016ce25b918bdea8f78d4fa5dd8'
  says: the message bus runs the MessageBus implementation at 0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8
  for:
  - evidence-2
  - notes
- id: fee-condition
  source: '0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8'
  file: contracts/message/messagebus/MessageBusSender.sol
  line: 94
  has: require(msg.value >= minFee, "Insufficient fee");
  says: sendMessageWithTransfer reverts unless the value sent covers the fee
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: fee-calc
  source: '0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8'
  file: contracts/message/messagebus/MessageBusSender.sol
  line: 134
  has: return feeBase + _message.length * feePerByte;
  says: the fee is feeBase plus the message length times feePerByte
  for:
  - evidence-2
  - notes
- id: fee-now
  call: '0x4066d196a423b2b3b8b054f4f40efb47a74e200c'
  fn: feeBase()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: feeBase is 2^256-1 at the block, a fee no payment can cover
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: bus-setter
  source: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  file: contracts/lib/MessageBusAddress.sol
  line: 12
  has: function setMessageBus(address _messageBus) public onlyOwner {
  says: the owner can point the contract at another message bus
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: fee-setter
  source: '0x479ec366ae4ec016ce25b918bdea8f78d4fa5dd8'
  file: contracts/message/messagebus/MessageBusSender.sol
  line: 144
  has: function setFeeBase(uint256 _fee) external onlyOwner {
  says: the message bus's owner can lower feeBase
  for:
  - notes
- id: owner
  call: '0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e'
  fn: owner()(address)
  is: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628'
  min: 1
  says: the owner's account has sent transactions, so it can switch the message bus
  for:
  - what
  - action
  - evidence-3
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (SigVerifier.sol:30-31) requires the stored EOA signer, no 1271; bus feeBase 2^256-1 (0.8.17, overflow reverts) shuts it, but owner-only setMessageBus/setSigner reopen it"
  claims: "2962360061f1691018c4fd6e9218cab0869a7aea2fdbe2514da01f3bd6dbf32b"
related: []
---

## What happens

TransferSwapper checks the stored signer's ECDSA signature on cross-chain transfers, but these are shut at the block: the message bus they call asks a fee no payment can cover. The owner can point it at another bus; then a signer with real code breaks them. The signer can be replaced first.

## Evidence

- [verifySig](https://etherscan.io/address/0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e#code) runs only for a cross-chain transfer and accepts only the stored signer; the transfer then sends a message through the message bus.
- [The message bus](https://etherscan.io/address/0x4066d196a423b2b3b8b054f4f40efb47a74e200c#readProxyContract) requires a fee of feeBase plus a charge per byte; feeBase is 2^256-1 at the block.
- [setMessageBus and setSigner](https://etherscan.io/address/0x578c55fa6890b30ef74ccd3af52f455bbcca4d3e#code) switch the bus and the signer; only the owner, an account without code that has sent transactions, can call them.

## Reviewer notes

### Mechanism

verifySig (contracts/SigVerifier.sol, line 29) recovers a signer on line 30 and tests it on line 31 against the signer it keeps in storage (signer() returns 0x26e6eaf3d3c5d4b8290aa7dd896140f383dff043). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SigVerifier.sol, line 23) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _verifyFee (contracts/TransferSwapper.sol, line 211) runs only for a cross-chain transfer, whose request message (line 370) is never empty, so MessageSenderLib (lines 148, 197 and 248, one for each bridge type) calls sendMessageWithTransfer on messageBus() 0x4066d196a423b2b3b8b054f4f40efb47a74e200c. Its implementation requires msg.value >= feeBase + length * feePerByte (MessageBusSender.sol, lines 94 and 134), and feeBase() is 2^256-1 at the block. The owner 0x8b5f94a2c2e23ee8cc0ff56872af973243ef7628, an account without code that has sent transactions, can call setMessageBus (contracts/lib/MessageBusAddress.sol, line 12); the bus's owner can lower feeBase with setFeeBase (line 144). The path is not closed for good.
- Ruled out: It last recovered a signature on record on 2022-06-21, recovering 0x26e6…f043; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the message bus fee no payment can cover and the owner's way to switch the bus; migration notice and rating stand.
