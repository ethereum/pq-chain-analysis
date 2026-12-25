---
id: chizurequestmaker-8fef51b4-entry-by-own-signature-only
format: 2
title: Requesters whose accounts take real code cannot join a request
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a requester with real code; the creator sends and loses the commission, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fef51b496ac1261e02989ee61f8e306553ccda2'
  name: CHIZURequestMaker
  code: verified
  code_url: https://etherscan.io/address/0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8#code
  proxy_of: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x00349a5316f5247bcb81177f5781f3e9ada2f7de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell requesters to enter requests before their accounts take real code, or accept ERC-1271 signatures from
  requesters.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x8fef51b496ac1261e02989ee61f8e306553ccda2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  says: the proxy stores the CHIZURequestMaker implementation in its EIP-1967 slot at the block
  for:
  - notes
- id: proxy-info
  call: '0x8fef51b496ac1261e02989ee61f8e306553ccda2'
  fn: getInitializeInfo()(address,address)
  args: []
  is:
  - '0xa11153f711d956158f2d71f3010eee7ca41f42f9'
  - '0xd88d3a7f3f7277c618f79763ac5fa0f0982d0eb9'
  says: the proxy is initialized with the node-role core and the currency manager
  for:
  - evidence-3
- id: proxy-slot0
  storage: '0x8fef51b496ac1261e02989ee61f8e306553ccda2'
  slot: '0x0'
  is: '0x00000000000000000000a11153f711d956158f2d71f3010eee7ca41f42f90001'
  says: the proxy's slot 0 holds initialized = 1 and core 0xa11153f711d956158f2d71f3010eee7ca41f42f9
  for:
  - evidence-3
- id: proxy-admin
  storage: '0x8fef51b496ac1261e02989ee61f8e306553ccda2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000000349a5316f5247bcb81177f5781f3e9ada2f7de'
  says: the proxy's EIP-1967 admin slot holds the admin contract 0x00349a5316f5247bcb81177f5781f3e9ada2f7de
  for:
  - notes
- id: admin-owner
  call: '0x00349a5316f5247bcb81177f5781f3e9ada2f7de'
  fn: owner()(address)
  args: []
  is: '0x8026262B5112c26816963200Bed7Bc8cf4Da4D6A'
  says: the admin contract's owner is 0x8026262B5112c26816963200Bed7Bc8cf4Da4D6A at the block
  for:
  - notes
- id: node-live
  call: '0xa11153f711d956158f2d71f3010eee7ca41f42f9'
  fn: isNode(address)(bool)
  args:
  - '0x4f5515d8188d1550a6dceabfdd316b367538eff9'
  is: true
  says: the node key that signed the 2022 delivery still holds a node role at the block
  for:
  - evidence-3
- id: node-code
  code: '0x4f5515d8188d1550a6dceabfdd316b367538eff9'
  is: empty
  says: that node key has no code at the block, so it can still sign with ECDSA
  for:
  - evidence-3
- id: core-code
  code: '0xa11153f711d956158f2d71f3010eee7ca41f42f9'
  is: contract
  bytes: 2141
  says: the node-role registry is a contract at the block
  for:
  - notes
- id: cm-code
  code: '0xd88d3a7f3f7277c618f79763ac5fa0f0982d0eb9'
  is: contract
  bytes: 6706
  says: the currency manager is a contract at the block
  for:
  - notes
- id: proxy-tx
  tx: '0xa868a2bdee7aa3bf809f5768c35f7e939c2171cdabcc60f999491878fdd74004'
  to: '0x8fef51b496ac1261e02989ee61f8e306553ccda2'
  ok: true
  says: a creator delivered a request through the proxy in December 2022
  for:
  - evidence-3
- id: request
  call: '0x8fef51b496ac1261e02989ee61f8e306553ccda2'
  fn: getRequestInfoFromHash(bytes32)((uint8,uint40,uint8,address,address,address,uint256,uint256))
  args:
  - '0xbf329a7f062ae6c86db3849889981005a0b654e9825841192a81608fe28c7b67'
  is:
  - 3
  - 1677245315
  - 1
  - '0x28a63EC129A694f135e412E9bBe65Bc9f3387Ef9'
  - '0x3eE448cD59e9Fed1739cf30c3e7521E5f79c8574'
  - '0x0000000000000000000000000000000000000000'
  - 110000000000000000
  - 0
  says: 'the proxy records a finished currency request from December 2022: status 3, 0.11 ETH'
  for:
  - notes
- id: register-currency
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/CHIZURequestMaker.sol
  lines:
  - 101
  - 131
  has: _validateRegisterWithCurrencySignature(
  says: registerWithCurrency is public payable and requires the creator, requester and node signature check
  for:
  - what
- id: register-nft
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/CHIZURequestMaker.sol
  lines:
  - 169
  - 199
  has: _validateRegisterWithNFTSignature(
  says: registerWithNFT is public payable and requires the same signature check for NFT requests
  for:
  - what
- id: creator-caller
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/CHIZURequestMaker.sol
  lines:
  - 110
  - 112
  has: if (msg.sender != orderInfo.creatorAccount) { revert CHIZURequestMaker_Msg_Sender_Does_Not_Match(); }
  says: the registration call can only be sent by the creator named in the order
  for:
  - action
  - evidence-2
  - justification
  - what
- id: neq
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/CHIZURequestMaker.sol
  lines:
  - 113
  - 115
  has: if (orderInfo.creatorAccount == orderInfo.requesterAccount) { revert CHIZURequestMaker_Same_Account(); }
  says: the creator and the requester must be different accounts, so the requester is never the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: creator-recover
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/libs/markets/RequestValidator.sol
  lines:
  - 62
  - 64
  has: address creatorSigner = creatorOrigin.recover( userValidate.creatorSignature );
  says: the creator's signature is recovered with ECDSA
  for:
  - what
- id: cmp-creator
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/libs/markets/RequestValidator.sol
  lines:
  - 72
  - 77
  has: 'if (creatorSigner != orderInfo.creatorAccount) { return ( false, "ReqeustValidator : creator signer does
    not match" ); }'
  says: the recovered creator must equal the creator account named in the order
  for:
  - what
- id: requester-recover
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/libs/markets/RequestValidator.sol
  lines:
  - 111
  - 113
  has: address requesterSigner = requesterOrigin.recover( userValidate.requesterSignature );
  says: the requester's signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-requester
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/libs/markets/RequestValidator.sol
  lines:
  - 121
  - 126
  has: 'if (requesterSigner != orderInfo.requesterAccount) { return ( false, "ReqeustValidator : requester signer
    does not match" ); }'
  says: the recovered requester must equal the requester account named in the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile directly with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-empty
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty recovery is returned as InvalidSignature
  for:
  - what
- id: revert-invalid
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when the recovery is empty
  for:
  - what
- id: escrow-after
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/CHIZURequestMaker.sol
  lines:
  - 131
  - 150
  has: require(success, message); RequestInfo memory _requestInfo = RequestInfo({
  says: the currency request is recorded and escrowed only after the signature check passes
  for:
  - notes
- id: escrow-after-nft
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/CHIZURequestMaker.sol
  lines:
  - 199
  - 224
  has: require(success, message); RequestInfo memory _requestInfo;
  says: the NFT request is recorded and escrowed only after the signature check passes
  for:
  - notes
- id: no-1271
  selector: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code that has not vouched, and still recovers
    an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: node-role-first
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/libs/markets/RequestValidator.sol
  line: 25
  has: if (!INodeRole(core).isNode(nodeValidate.nodeAddress)) {
  says: the registration path first requires the node's address to hold a node role
  for:
  - notes
- id: node-sig
  source: '0x484d8f6c4ac97ae68126ed0e407a22d439cd98b8'
  file: contracts/libs/markets/RequestValidator.sol
  lines:
  - 144
  - 152
  has: if (nodeSigner != nodeValidate.nodeAddress) {
  says: the node's own ECDSA signature is recovered and compared with the node address
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8fef51b4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CHIZURequestMaker proxy (implementation 0x484d8f6c): registerWithCurrency and registerWithNFT require
    msg.sender == creatorAccount and creatorAccount != requesterAccount (CHIZURequestMaker.sol 110-115), and RequestValidator
    recovers the requester with ECDSA (ecrecover) requiring it to equal the requester named in the request; the
    creator sends, so a requester whose account takes real code cannot vouch; no ERC-1271 selector; the proxy is
    initialized (core 0xa11153f7, currency manager 0xd88d3a7f) and a node key without code holds its role; the contract
    holds 0 ETH. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling
    of 2026-12-21 15:00 on #4194: the signer loses, and another party (the creator) sends the checking call, which
    the card''s check names; until the owner rules, such rows do not move to fixed/. The refuter agreed with no
    objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CHIZURequestMaker proxy (impl 0x484d8f6c): registerWithCurrency and registerWithNFT require msg.sender == creatorAccount and creatorAccount != requesterAccount (CHIZURequestMaker.sol 110-115, 178-183), and RequestValidator recovers the requester with ECDSA requiring it to equal the requester named in the request; no ERC-1271 selector; proxy initialized (core 0xa11153f7, currency manager 0xd88d3a7f) with a code-less node key holding its role; holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (creator sends, requester cannot vouch)."
  claims: "96cbe654a9c3344afe1c8862c9f5aed3040729cb69d03a9fa09abb5b701c5e82"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the creator sends the call and loses the commission when the requester's signature fails, so it calls the requester's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The creator sends the call and loses the commission if the requester's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "9e2456e5ab4544d9ef47c9102e6e693cf018adebb1dad38031125aa9ad6aba32"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: creator-caller shows the creator sends the registration and loses its commission when the requester's signature fails, so it calls that wallet first: covered"
  claims: "9e2456e5ab4544d9ef47c9102e6e693cf018adebb1dad38031125aa9ad6aba32"
related: []
---

## What happens

A creator sends a registration call, which needs ECDSA signatures of the creator, the requester and a node and escrows the requester's currency or NFT. The creator loses the commission if the requester's signature fails, so it can call that wallet first, which vouches.

## Evidence

- [RequestValidator.sol](https://etherscan.io/address/0x8fef51b496ac1261e02989ee61f8e306553ccda2#code) recovers the requester with ECDSA and requires it to equal the requester named in the request.
- [CHIZURequestMaker.sol](https://etherscan.io/address/0x8fef51b496ac1261e02989ee61f8e306553ccda2#code) requires the creator to be the caller.
- [A 2022 transaction](https://etherscan.io/tx/0xa868a2bdee7aa3bf809f5768c35f7e939c2171cdabcc60f999491878fdd74004) delivered a request here; the proxy is initialized and a node key without code still holds its role.

## Reviewer notes

### Mechanism

registerWithCurrency (CHIZURequestMaker.sol 101-160) and registerWithNFT (169-234) require msg.sender == orderInfo.creatorAccount (110-112, 178-180) and creatorAccount != requesterAccount (113-115, 181-183), then call _validateRegisterWithCurrencySignature or _validateRegisterWithNFTSignature (RequestValidator.sol 18-156, 161-301). Each checks isNode(nodeValidate.nodeAddress) (25, 168), recovers the creator's signature (62-64, 206-208) and requires it to equal creatorAccount (72-77, 216-221), recovers the requester's signature (111-113, 256-258) and requires it to equal requesterAccount (121-126, 266-271), and recovers the node's signature (144-152, 289-297). ECDSA.recover calls ecrecover (ECDSA.sol 157) and reverts when it returns zero (158-159, 27). Passing then escrows from requesterAccount (131-150, 199-224; RequestCore.sol 114-150). Under EIP-8151 a recovery returns nothing for an account with real code, so the recovery fails. The creator sends the call and loses the commission when the requester's signature fails, so it can call the requester's wallet first, whose code vouches. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: the runtime code has neither isValidSignature selector, and both user recoveries use ECDSA.recover, which calls ecrecover directly (ECDSA.sol 157) and reverts on an empty answer (158-159, 27).
- Ruled out: A direct call by the requester: registerWithCurrency and registerWithNFT require msg.sender == creatorAccount (110-112, 178-180) and creatorAccount != requesterAccount (113-115, 181-183), so the requester can never send the call.
- Ruled out: The requester's funds: the signature check reverts before any escrow (131-150, 199-224), so nothing the requester holds is taken or locked.
- Ruled out: A fixed or tight gas amount: the recovery calls ecrecover with all remaining gas and sets no gas amount (ECDSA.sol 157).
- Ruled out: A closed path: the proxy is initialized with core 0xa11153f711d956158f2d71f3010eee7ca41f42f9 and currency manager 0xd88d3a7f3f7277c618f79763ac5fa0f0982d0eb9; at the block the node key 0x4f5515d8188d1550a6dceabfdd316b367538eff9 that signed the 2022 transaction still holds its role and has no code; the proxy admin slot holds 0x00349a5316f5247bcb81177f5781f3e9ada2f7de.
- Ruled out: The node's signature (isNode at RequestValidator.sol 25 and recover at 144-152) is a separate trusted-operator key path, not the entrant's signature; not on this card.
- Ruled out: Another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
