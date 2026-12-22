---
id: radarbridge-a735c1ab-rotate-signer-before-migrating
format: 2
title: RadarBridge claims stop if a router key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A router's account with real code cannot vouch for claims users submit; it can rotate first or the
  owner can replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  name: RadarBridge
  code: verified
  code_url: https://etherscan.io/address/0x82963cea61fa4eec54c923056cd1654c2980af38#code
  proxy_of: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5a43993587dd57d58c16bbebdf23b9f6d279176f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rotate each token's router key with changeTokenRouter before its account takes real code; the owner can
  re-add the token or upgrade.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000082963cea61fa4eec54c923056cd1654c2980af38'
  says: the proxy's EIP-1967 implementation slot holds RadarBridge at 0x8296…af38
  for:
  - upgradeable
- id: owner
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getOwner()(address)
  is: '0x5a43993587dd57d58c16bbebdf23b9f6d279176f'
  says: the owner at the block is 0x5a43…176f
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
  - what
- id: ownernonce
  nonce: '0x5a43993587dd57d58c16bbebdf23b9f6d279176f'
  is: 93
  says: the owner has sent 93 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  lines:
  - 64
  - 72
  has: function upgrade(address _newRadarBridge) external onlyOwner
  says: the owner can point the proxy at a new implementation
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: upsel
  selector: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  fn: upgrade(address)
  says: the implementation contains the upgrade(address) selector
  for:
  - upgradeable
- id: onlyowner
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  lines:
  - 51
  - 54
  has: require(msg.sender == owner, "Unauthorized");
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addtoken
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  lines:
  - 85
  - 100
  has: idToRouter[_tokenID] = _router;
  says: addSupportedToken, only the owner, stores the router for a token ID
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removetoken
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  lines:
  - 102
  - 121
  has: idToRouter[_tokenId] = address(0);
  says: removeSupportedToken, only the owner, clears the token's router
  for:
  - action
  - evidence-2
  - justification
  - what
- id: change
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  line: 128
  has: require(SignatureLibrary.verify(message, signature, idToRouter[_tokenId]) == true, "Invalid Signature");
  says: changeTokenRouter accepts only a signature that recovers to the token's current router key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: chgset
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  line: 131
  has: idToRouter[_tokenId] = _newRouter;
  says: a passing signature installs the new router
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  line: 230
  has: require(SignatureLibrary.verify(message, _signature, idToRouter[_tokenId]) == true, "Router Signature Invalid");
  says: claimTokens accepts a claim only with a signature that recovers to the token's stored router key
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/RadarBridge.sol
  lines:
  - 237
  - 243
  has: IERC20(_token).safeTransfer(_destAddress, _amount);
  says: a passing claim transfers the tokens held by the bridge to the destination address
  for:
  - what
  - whose
- id: recover
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/utils/SignatureLibrary.sol
  line: 39
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  file: contracts/core/utils/SignatureLibrary.sol
  line: 31
  has: return recoverSigner(ethSignedMessageHash, _signature) == _signer;
  says: the recovered address must equal the router key passed in
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless its own code vouches; an EIP-7702 delegation
    still recovers
  for:
  - justification
  - what
- id: router-radar
  storage: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  slot: '0x681261da2e1b9dc532b3d8c9e90099d74fdf9b1fbec4c9d0063a88d66c41e1c5'
  is: '0x0000000000000000000000009cc789d24c176858276a7130b7e423c09b2d6a8c'
  says: the stored router key for RADAR is 0x9cc7…6a8c
  for:
  - evidence-1
  - what
- id: router-hyve
  storage: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  slot: '0xc398cf041c97f53d18d4c41cc18969ca628a93592c8f8f64b67b16bf70302e64'
  is: '0x000000000000000000000000453a7aae5ae80bdfe1a621190ee559c67fe4c88d'
  says: the stored router key for HYVE is 0x453a…c88d
  for:
  - evidence-1
  - what
- id: id-radar
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getTokenId(address)(bytes32)
  args:
  - '0xf9fbe825bfb2bf3e387af0dc18cac8d87f29dea8'
  is: '0x5241444152000000000000000000000000000000000000000000000000000000'
  says: RADAR's token ID is 0x5241…0000
  for:
  - what
- id: id-hyve
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getTokenId(address)(bytes32)
  args:
  - '0xd794dd1cada4cf79c9eebaab8327a1b0507ef7d4'
  is: '0x4859564500000000000000000000000000000000000000000000000000000000'
  says: HYVE's token ID is 0x4859…0000
  for:
  - what
- id: toklen
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getSupportedTokensLength()(uint256)
  is: 2
  says: the bridge supports two tokens
  for:
  - what
- id: token0
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getSupportedTokenByIndex(uint256)(address)
  args:
  - 0
  is: '0xf9fbe825bfb2bf3e387af0dc18cac8d87f29dea8'
  says: supported token 0 is RADAR
  for:
  - what
- id: token1
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getSupportedTokenByIndex(uint256)(address)
  args:
  - 1
  is: '0xd794dd1cada4cf79c9eebaab8327a1b0507ef7d4'
  says: supported token 1 is HYVE
  for:
  - what
- id: sup0
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getIsSupportedToken(address)(bool)
  args:
  - '0xf9fbe825bfb2bf3e387af0dc18cac8d87f29dea8'
  is: true
  says: RADAR is supported at the block
  for:
  - what
- id: sup1
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getIsSupportedToken(address)(bool)
  args:
  - '0xd794dd1cada4cf79c9eebaab8327a1b0507ef7d4'
  is: true
  says: HYVE is supported at the block
  for:
  - what
- id: hand0
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getTokenHandlerType(address)(bool)
  args:
  - '0xf9fbe825bfb2bf3e387af0dc18cac8d87f29dea8'
  is: false
  says: RADAR uses the transfer handler
  for:
  - what
  - whose
- id: hand1
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getTokenHandlerType(address)(bool)
  args:
  - '0xd794dd1cada4cf79c9eebaab8327a1b0507ef7d4'
  is: false
  says: HYVE uses the transfer handler
  for:
  - what
  - whose
- id: holdradar
  call: '0xf9fbe825bfb2bf3e387af0dc18cac8d87f29dea8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  is: '9441050697232961716031925'
  says: the bridge holds about 9.44 million RADAR at the block
  for:
  - evidence-3
  - whose
- id: holdhyve
  call: '0xd794dd1cada4cf79c9eebaab8327a1b0507ef7d4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  is: '8337663104225692295571388'
  says: the bridge holds about 8.34 million HYVE at the block
  for:
  - evidence-3
  - whose
- id: routercode1
  code: '0x9cc789d24c176858276a7130b7e423c09b2d6a8c'
  is: empty
  says: the RADAR router key's account has no code at the block
  for:
  - what
- id: routercode2
  code: '0x453a7aae5ae80bdfe1a621190ee559c67fe4c88d'
  is: empty
  says: the HYVE router key's account has no code at the block
  for:
  - what
- id: routernonce1
  nonce: '0x9cc789d24c176858276a7130b7e423c09b2d6a8c'
  is: 0
  says: the RADAR router key has sent no transactions
  for:
  - notes
- id: routernonce2
  nonce: '0x453a7aae5ae80bdfe1a621190ee559c67fe4c88d'
  is: 0
  says: the HYVE router key has sent no transactions
  for:
  - notes
- id: no1271
  selector: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 signature check
  for:
  - what
- id: revertclaim
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: claimTokens(bytes32,uint256,bytes32,bytes32,uint256,bytes32,address,bytes)
  args:
  - '0x5241444152000000000000000000000000000000000000000000000000000000'
  - '1'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x4554480000000000000000000000000000000000000000000000000000000000'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Router Signature Invalid
  says: a claim with a junk signature reverts
  for:
  - notes
- id: revertchange
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: changeTokenRouter(bytes32,address,bytes)
  args:
  - '0x5241444152000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid Signature
  says: changing a router with a junk signature reverts
  for:
  - notes
- id: implowner
  call: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  fn: getOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own owner is the zero address
  for:
  - notes
- id: impltokens
  call: '0x82963cea61fa4eec54c923056cd1654c2980af38'
  fn: getSupportedTokensLength()(uint256)
  is: 0
  says: the implementation has no supported tokens on its own
  for:
  - notes
- id: chain
  call: '0xa735c1ab7b20f71cb16e09014c88c51d0086732a'
  fn: getChain()(bytes32)
  is: '0x4554480000000000000000000000000000000000000000000000000000000000'
  says: the bridge chain is ETH
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a735c1ab, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: RadarBridge claimTokens recovers
    the claim signature with ecrecover and requires it to equal the token''s stored router key; changeTokenRouter
    accepts only the current router''s signature, and the owner can remove and re-add the token or upgrade. Users
    submit the claims and cannot make the router vouch, so the amended text does not cover it. The bridge holds
    about 9.44M RADAR and 8.34M HYVE (unpriced). Author and refuter agree; no reader correction. Card checked with
    verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: claimTokens recovers the claim signature with ecrecover and requires it to equal the token's stored router key; changeTokenRouter accepts only the current router's signature, and the owner can re-add the token or upgrade; users submit the claims and cannot make the router vouch, so unfixed third-party fits; no other card covers this contract."
  claims: "bbdb7af0de2f513b3152a2a1fea108e6b739076cefffe4bcfcc27a0add92af21"
- who: "siriusthemaster, non-Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "fixed: independent non-Claude check of RadarBridge.sol (0x82963cea61fa4eec54c923056cd1654c2980af38) lines 85-121 and archive state at block 26,438,999 confirms the owner (getOwner() = 0x5a43993587dD57d58c16bbEbdf23b9F6D279176f, code-less EOA, nonce 93) can replace any token router key by two direct onlyOwner calls with no signature: removeSupportedToken (102-121, simulated ok for both RADAR and HYVE) clears idToRouter, and addSupportedToken (85-100) sets a new router under the same tokenId (#3442 ruling 2; #4284; #4391)."
related: []
---

## What happens

RadarBridge pays bridged tokens on a claim signed with ECDSA by the token's stored router key. A router's account with real code is rejected (an EIP-7702 delegation still works), so claims fail; users cannot make it vouch. The router can rotate first; the owner can re-add the token or upgrade.

## Evidence

- The [verified source](https://etherscan.io/address/0x82963cea61fa4eec54c923056cd1654c2980af38#code) recovers each claim signature with ecrecover and requires it to equal the token's stored router key.
- [changeTokenRouter](https://etherscan.io/address/0x82963cea61fa4eec54c923056cd1654c2980af38#code) accepts only the current router's signature; the owner can re-add the token or upgrade.
- The bridge holds about 9.44 million [RADAR](https://etherscan.io/token/0xf9FBE825BFB2bF3E387af0Dc18caC8d87F29DEa8) and 8.34 million [HYVE](https://etherscan.io/token/0xd794DD1CAda4cf79C9EebaAb8327a1B0507ef7d4) at the block.

## Reviewer notes

### Mechanism

Proxy 0xa735…6732a delegates through the EIP-1967 slot to RadarBridge at 0x8296…af38. claimTokens hashes the claim fields, requires destChain == CHAIN (ETH), an unused message and nonce, and SignatureLibrary.verify(message, signature, idToRouter[tokenId]); verify calls ecrecover and compares it with the stored router key (SignatureLibrary.sol 24-40). On success it marks both protections and transfers the tokens to destAddress. changeTokenRouter verifies a PASS OWNERSHIP signature (tokenId, newRouter, CHAIN) against idToRouter[tokenId] and sets the new router (RadarBridge.sol 123-132). At block 26,438,999: owner 0x5a43…176f (no code, nonce 93); RADAR (id 0x5241…) and HYVE (id 0x4859…), both transfer handler; router keys 0x9cc7…6a8c and 0x453a…c88d (no code, nonce 0); bridge holds 9.44M RADAR and 8.34M HYVE. Under EIP-8151 ecrecover returns empty for an account with real code (an EIP-7702 delegation still recovers) unless its own code vouches in that transaction; claimTokens runs on the bridge, so the router's code does not run there to vouch. The router can rotate with changeTokenRouter before migrating; the owner can replace it by removeSupportedToken then addSupportedToken for the same token ID, or upgrade(address) (onlyOwner). Users submit the voucher and cannot make the router vouch; changeTokenRouter checks the current router's signature, so unfixed: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: claimTokens compares the ecrecover result directly and the implementation has no isValidSignature selector (0x1626ba7e absent).
- Ruled out: A fixed gas amount for ecrecover: SignatureLibrary calls the precompile with all gas; no PQ-14.
- Ruled out: PQ-15: the router can void a claim voucher without migrating by rotating its key with changeTokenRouter, so migrating adds nothing; this is the rotation notice.
- Ruled out: Funds locked for good: the owner can removeSupportedToken then addSupportedToken with a new router, or upgrade(address); owner 0x5a43…176f has no code and nonce 93. Impact liveness.
- Ruled out: The implementation 0x8296…af38 is not in use alone (its own owner is the zero address and it has no supported tokens; its earlier row was removed); this card is the proxy 0xa735…6732a, which has an owner, two tokens and the balances.
- Ruled out: A direct-call rotation by the router key: changeTokenRouter checks a signature against idToRouter[tokenId], not msg.sender == router; the key is replaced by the signature of the key it replaces, or by the owner's re-add or upgrade.
- Ruled out: Claim and router-change guards: a junk claim signature reverts 'Router Signature Invalid'; a junk router-change signature reverts 'Invalid Signature'.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: #4455: independently verified RadarBridge.sol lines 85-121 and getOwner() at block 26,438,999 (non-Claude); moved to fixed/ because the owner replaces a token's router by direct removeSupportedToken and addSupportedToken calls with no signature.
