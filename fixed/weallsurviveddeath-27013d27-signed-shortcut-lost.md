---
id: weallsurviveddeath-27013d27-signed-shortcut-lost
format: 2
title: WeAllSurvivedDeath holders with real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for an account with real code; the same calls stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  name: WeAllSurvivedDeath
  code: verified
  code_url: https://etherscan.io/address/0x27013d274aa60c6e6883aa2130e8b01249eb11d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 253
impact: liveness
action: Tell holders whose accounts take real code to send transfers and approvals directly, not through a signed
  relay.
evidence_level: source
checks:
- id: relay-fn
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 2230
  has: function executeMetaTransaction(
  says: the contract has a relayed-call entry point
  for:
  - evidence-1
  - what
- id: relay-guard
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 2236
  has: ) public payable returns (bytes memory) {
  says: the relay function's signature carries no modifier
  for:
  - what
- id: match-user
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 2244
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the signature is checked against the user named in the relayed call
  for:
  - evidence-1
  - what
- id: recover
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  lines:
  - 2294
  - 2301
  has: signer == ecrecover(
  says: the named user must equal the address ECDSA recovers from the signature
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 2259
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature passes, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: mixin
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  lines:
  - 2089
  - 2104
  has: sender = payable(msg.sender);
  says: a call that does not come from the contract itself uses msg.sender as the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mixin-self
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 2090
  has: if (msg.sender == address(this))
  says: the appended address is read only when the contract calls itself
  for:
  - evidence-2
- id: msgsender
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  lines:
  - 2412
  - 2420
  has: return ContextMixin.msgSender();
  says: the NFT takes its caller from the shared mixin
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 1502
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises its caller through _msgSender, so a direct call works
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 1463
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve accepts the token owner's direct call
  for:
  - action
  - what
- id: approveall
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 1483
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the direct caller
  for:
  - action
  - what
- id: burn
  source: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  file: WeAllSurvivedDeath.sol
  line: 1817
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: burn accepts the token owner's direct call
  for:
  - what
- id: no-1271
  bytecode: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: relay-selector
  selector: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relay function
  for:
  - what
- id: no-pause
  selector: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: relay-live
  call: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  data: '0x0c53c51c000000000000000000000000fabeaf66bef82d540fc1985feddd8a022528076300000000000000000000000000000000000000000000000000000000000000a007f761127ffcda948c996a51179be2145663c59228e8935fd3a4c978ca7b54c3656a0a2eefb4aaca47872844b69d104ca1c5d27346cf6c11a413b5d19c7abefe000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000006423b872dd000000000000000000000000fabeaf66bef82d540fc1985feddd8a02252807630000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Function call not successful
  says: an account's ECDSA signature passes the relay and its inner call is attempted
  for:
  - evidence-1
  - what
- id: supply
  call: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  fn: totalSupply()(uint256)
  is: 10000
  says: the collection has 10,000 tokens minted
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: nonce-owner
  call: '0x27013d274aa60c6e6883aa2130e8b01249eb11d4'
  fn: getNonce(address)(uint256)
  args:
  - '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
  is: 0
  says: the owner's relay nonce is zero at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-27013d27, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-19, INFORMATIONAL: this NFT runs a user''s call for a relayer carrying that user''s ECDSA signature
    (executeMetaTransaction recovers the named user and re-enters as that user; bare ecrecover, no ERC-1271 selector
    or path), while transferFrom, approve, setApprovalForAll and burn all authorise through _msgSender, so an account
    that takes real code loses only the relay. The signed path is live and open at the block: no modifier and no
    paused() in the code. The refuter agreed with no objection and relayed a fresh key''s setApprovalForAll end
    to end; it also checked that the card does not overstate use: there were no MetaTransactionExecuted events in
    the last 2,000 blocks and the last call was a direct setApprovalForAll, and the card claims only that the relay
    is open. The address holds 0 ETH and no priced tokens, so whose is empty, and project is empty because no verified
    line names the team.'
- who: "reader-63"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover to give the named user and then calls the contract as that user (lines 2230-2264), while transferFrom, approve and burn authorise through _msgSender, so only the relay is lost."
  claims: "7c8119997d1ec0533133a1879d7745e9e6c828402e80650a44fdc0d5d444d6a8"
related: []
---

## What happens

This NFT runs a user's call when a relayer brings that user's ECDSA signature. A user whose account takes real code loses this relay; an EIP-7702 delegation keeps working. The relay is open at the block; transfers, approvals and burns of the minted tokens stay open to the user's own direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x27013d274aa60c6e6883aa2130e8b01249eb11d4#code) requires that ECDSA recovers the named user, then calls the contract as that user.
- [_msgSender](https://etherscan.io/address/0x27013d274aa60c6e6883aa2130e8b01249eb11d4#code) uses msg.sender for a call that does not come from the contract itself, so a direct call acts for its sender.
- [The code](https://etherscan.io/address/0x27013d274aa60c6e6883aa2130e8b01249eb11d4#code) holds neither ERC-1271 selector, so a user whose account has real code has no signed fallback here.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 2230-2264) builds a meta-transaction from the user's nonce and the packed function call, requires verify(userAddress, metaTx, sigR, sigS, sigV) on line 2244, bumps the nonce and calls address(this) with the function data and the user's address appended (line 2259). verify (lines 2286-2302) requires the named user to equal ecrecover of the EIP-712 hash; it never asks the user's account. _msgSender (lines 2412-2420) returns ContextMixin.msgSender (lines 2089-2104), which reads the appended address only when msg.sender is the contract itself and otherwise returns msg.sender. transferFrom (line 1502), approve (line 1463), setApprovalForAll (line 1483) and burn (line 1817) all authorise through _msgSender, so every relayed act is also open to the user's own direct call. At block 26,438,999 the relay is open (the function carries no modifier), 10,000 tokens are minted, and the contract holds no ETH. A relayed call signed by a fresh account at the block passes verify and reaches its inner call: it reverts 'Function call not successful', not 'Signer and signature do not match'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: verify (lines 2286-2302) is bare ecrecover, and neither isValidSignature selector is in the deployed code.
- Ruled out: a second signed path in this address: the only ecrecover in its code is verify's; WASDMinting, which recovers an operator's signature, is a separate contract and its selectors (mintWASD, WASD) are not in this code.
- Ruled out: a rated issue: the recovery gets all the gas (the code fixes no gas amount), and no signature that another party holds is checked again later; the dossier lists no replays for this code.
- Ruled out: funds locked by a migration: the contract holds no ETH and no priced tokens at the block, and its tokens stay transferable by their owners' direct calls.
- Ruled out: an address nobody uses: it has code, 10,000 tokens are minted, and 253 transactions called it in the 90 days to the block (the dossier's activity read).
- Ruled out: recent use of the relay: the relay nonce is zero for the owner at the block, and the study's window counted no calls to the relay; past use needs logs, which are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
