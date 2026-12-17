---
id: exchangev2-ad011487-signed-shortcut-lost
format: 2
title: NFT exchange makers whose accounts take real code lose ECDSA-signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its own account to real code loses its signed orders; a direct call still
  trades.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad011487e5ac744b788d6bb27a6d01c6d42db4a6'
  name: ExchangeV2
  code: verified
  code_url: https://etherscan.io/address/0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5#code
  proxy_of: '0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb1f1141122c45ec64b63d086514eeb1fd18ee248'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the order check to ask ERC-1271 when ECDSA recovery fails, so makers whose accounts take real code
  keep signed orders.
evidence_level: source
checks:
- id: direct
  source: '0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 30
  has: if (_msgSender() != order.maker) {
  says: the signature is checked only when someone other than the maker sends the call
  for:
  - evidence-1
  - justification
  - what
- id: len65
  source: '0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 33
  has: if (signature.length == 65) {
  says: a 65-byte signature goes to ECDSA recovery
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 34
  has: signer = _hashTypedDataV4(hash).recover(signature);
  says: the order's EIP-712 hash is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  lines:
  - 36
  - 41
  has: IERC1271(order.maker).isValidSignature(_hashTypedDataV4(hash), signature) == MAGICVALUE
  says: ERC-1271 is asked only after recovery returns an address other than the maker
  for:
  - action
  - evidence-1
  - what
- id: zero-revert
  source: '0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  file: '@rarible/libraries/contracts/LibSignature.sol'
  line: 87
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recovery that returns no address reverts the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: match
  source: '0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 35
  - 50
  has: validateFull(orderLeft, signatureLeft);
  says: matchOrders validates both orders, then fills them
  for:
  - what
- id: impl-slot
  storage: '0xad011487e5ac744b788d6bb27a6d01c6d42db4a6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ec37ac9808b71a4eeef1664a5e9d162d60038f5'
  says: the proxy runs the ExchangeV2 implementation 0x3ec3...38f5
  for:
  - notes
- id: init
  storage: '0xad011487e5ac744b788d6bb27a6d01c6d42db4a6'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's own state is initialized
  for:
  - notes
- id: operator
  call: '0x474a804964f15da06154581b863bc30e19069142'
  from: '0xad011487e5ac744b788d6bb27a6d01c6d42db4a6'
  data: '0x776062c3000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the ERC-20 transfer proxy accepts a transfer sent by this exchange, so it is an operator
  for:
  - notes
- id: admin-slot
  storage: '0xad011487e5ac744b788d6bb27a6d01c6d42db4a6'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b1f1141122c45ec64b63d086514eeb1fd18ee248'
  says: the proxy's upgrade admin is 0xb1f1...e248
  for:
  - action
- id: admin-owner
  call: '0xb1f1141122c45ec64b63d086514eeb1fd18ee248'
  fn: owner()(address)
  is: '0x3ae9bf5331e076b55b61933206f797f4375d11d9'
  says: the upgrade admin is owned by 0x3ae9...11d9
  for:
  - action
- id: owner-eoa
  nonce: '0x3ae9bf5331e076b55b61933206f797f4375d11d9'
  min: 168
  says: the admin's owner has sent transactions, so it is a live key
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad011487e5ac744b788d6bb27a6d01c6d42db4a6'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ad011487b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Rarible ExchangeV2-code proxy (implementation 0x3ec37ac9): a 65-byte order signature is recovered
    with ECDSA, which reverts on an empty recovery before ERC-1271 is asked, so a maker with real code loses signed
    orders but can still send the match itself: PQ-19 INFORMATIONAL notice. Refuter agreed. No correction by the
    reader; 0x8b620105 runs the same code and is on #3290''s copies list.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validate (OrderValidator.sol:30-41) skips the signature for the maker as sender and recovers 65-byte signatures before ERC-1271; LibSignature.sol:87 reverts on zero; path live per operator call"
  claims: "6e813bcd14d5758de5477baf926d3bd4e0964ce5330d5a003cc19481033c6e61"
related: []
---

## What happens

This exchange fills an order when its maker sends the call or signed it; a 65-byte signature is checked with ECDSA first. If the maker's account takes real code, that signature reverts before ERC-1271 is asked. The maker can still trade by a direct call; an EIP-7702 delegation keeps working.

## Evidence

- [validate](https://etherscan.io/address/0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5#code) skips the signature when the maker sends the call and recovers a 65-byte signature with ECDSA before ERC-1271.
- [recover](https://etherscan.io/address/0x3ec37ac9808b71a4eeef1664a5e9d162d60038f5#code) reverts when ECDSA returns no address, so ERC-1271 is never asked about that signature.

## Reviewer notes

### Mechanism

The proxy runs ExchangeV2 (EIP-1967 slot names 0x3ec3...38f5). matchOrders validates both orders with validateFull (ExchangeV2Core.sol lines 35-50), which checks the order dates and then calls validate (OrderValidator.sol lines 22-48). An order with salt 0 needs the maker as sender. Otherwise, if the sender is not the maker, a 65-byte signature is recovered with LibSignature.recover over the EIP-712 hash; recover requires a nonzero result (LibSignature.sol line 87). Only when the recovered address differs from the maker and the maker has code is IERC1271.isValidSignature asked. Under EIP-8151 a maker with real code recovers nothing, so its 65-byte ECDSA orders revert. The maker sending matchOrders itself skips the signature (line 30), and cancel needs only the maker as sender (ExchangeV2Core.sol line 28). No pause guards the path. The path is live at the block: the exchange is initialized, and the ERC-20 transfer proxy it names (0x474a...9142) accepts it as operator (a zero transfer from it succeeds, while it refuses another Rarible exchange). The proxy is upgradeable: its EIP-1967 admin 0xb1f1...e248 is owned by 0x3ae9...11d9, an account with no code and nonce 168, which is also the exchange's owner().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for makers with real code on a 65-byte signature: recover reverts on a zero result (LibSignature.sol line 87) before the ERC-1271 branch (OrderValidator.sol lines 36-41).
- Ruled out: a rated issue: no fixed gas amount; recover uses Solidity ecrecover, which forwards the gas it needs; a signed order is checked in the same call that fills it, so no other party has acted on it beforehand.
- Ruled out: unused implementation: this address is the initialized proxy (slot 0 is 1, owner() set, transfer proxy accepts it as operator), not the implementation.
- Ruled out: copies: 0x8b620105aa73b9951889f46ca280af7c781c1b29 also runs this implementation through its EIP-1967 slot; it has its own state and is its own row.
- Ruled out: whose money: the proxy holds no ETH (balance 0); what it moves belongs to makers and takers, but no check here shows holdings, so whose is left empty.
- Ruled out: the project: the code imports Rarible libraries, but no check shows that Rarible deployed or runs this address, so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
