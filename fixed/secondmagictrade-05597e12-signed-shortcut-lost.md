---
id: secondmagictrade-05597e12-signed-shortcut-lost
format: 2
title: Relayed token transfers stop for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed relay stops only when the signer's account takes real code; a direct token transfer still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  name: SecondMagicTrade
  code: verified
  code_url: https://etherscan.io/address/0x05597e12991b87d6c1f428941552e86e7907e4e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f8419cba6d8727b257891a2d7e6eceab4aeb186'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell signers to finish relayed transfers, or transfer tokens directly, before moving their accounts to real
  code.
evidence_level: source
checks:
- id: only-owner
  source: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  file: Metatransaction.sol
  lines:
  - 63
  - 66
  has: if (msg.sender != owner) revert Unauthorized();
  says: the relay functions revert for any caller except the owner
  for:
  - evidence-2
  - what
- id: recover
  source: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  file: Metatransaction.sol
  line: 190
  has: address recovered = ecrecover(digest, signature.v, signature.r, signature.s);
  says: transferFrom recovers the signer from the signed digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  file: Metatransaction.sol
  line: 191
  has: if (recovered == address(0) || recovered != request.signer) revert InvalidSignature();
  says: a zero recovery or any address but the named signer reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  file: Metatransaction.sol
  lines:
  - 104
  - 106
  has: _safeTransferFrom(token, signer, recipient, amount);
  says: a valid signature moves the signer's tokens to the recipient
  for:
  - action
  - evidence-3
  - what
- id: token-transfer
  source: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  file: Metatransaction.sol
  lines:
  - 130
  - 133
  has: abi.encodeWithSelector(TRANSFER_FROM_SELECTOR, from, to, amount)
  says: the signed transfer calls transferFrom on the token from the signer's own balance
  for:
  - action
  - evidence-3
  - what
- id: no-1271
  selector: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - evidence-2
- id: no-1271-legacy
  selector: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 function
  for:
  - evidence-2
- id: gas-forward
  bytecode: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  has: 5afa
  says: the runtime code forwards all gas to a staticcall (GAS then STATICCALL)
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: eip20
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-20.md
  says: an ERC-20 token's transfer moves the caller's own tokens
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  fn: owner()(address)
  is: '0x8f8419CbA6d8727B257891A2D7E6eceAb4AEB186'
  says: the contract's owner at the block is this address
  for:
  - evidence-2
- id: owner-code
  code: '0x8f8419cba6d8727b257891a2d7e6eceab4aeb186'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x8f8419cba6d8727b257891a2d7e6eceab4aeb186'
  is: 19
  says: the owner has sent 19 transactions by the block
  for:
  - evidence-2
- id: live
  call: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  data: '0xe35c3f9c000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c4dc809d0a3976e6cf3bbcda569e26b32b00e684388f6f17a8c64205a2a353dc318ababb21ed2802abb432803b87e73c8c8d8a9d11433257a76f6b3cf6c994ddb'
  from: '0x8f8419CbA6d8727B257891A2D7E6eceAb4AEB186'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x00'
  is: 0x
  says: a valid signature from an account with no code executes transferFrom from the owner against a stub token
    at the block
  for:
  - evidence-1
- id: wrong-signer
  call: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  data: '0xe35c3f9c000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b0a8beca958b6bbd58c1d79752597716cf995c8b24041d8b07d84af0b58a9a92156f2605255217642e7a9592420ba255235c33ba9beec3eb5ee1bd7516e786dab'
  from: '0x8f8419CbA6d8727B257891A2D7E6eceAb4AEB186'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x00'
  reverts_with: '0x8baa579f'
  says: a signature that recovers another address reverts InvalidSignature
  for:
  - notes
- id: not-owner
  call: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  data: '0xe35c3f9c000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c4dc809d0a3976e6cf3bbcda569e26b32b00e684388f6f17a8c64205a2a353dc318ababb21ed2802abb432803b87e73c8c8d8a9d11433257a76f6b3cf6c994ddb'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x00'
  reverts_with: '0x82b42900'
  says: a caller other than the owner reverts Unauthorized
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: live-eoa
  call: '0x05597e12991b87d6c1f428941552e86e7907e4e4'
  data: '0xe35c3f9c0000000000000000000000005ef0d97d1d4c1bd6eb638688eadc8ce8a4ca4ad300000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b0fa4ec74017e768d4ff681be5dd256121f977799ce14b41c6ba6fdef7eb13e583e3399376f3c3bcd422920869fda7ed27a205b0a696293af021dd4aff65b8e6d'
  from: '0x8f8419cba6d8727b257891a2d7e6eceab4aeb186'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x00'
  is: 0x
  says: a valid signature from a no-code account executes transferFrom at the block
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-05597e12, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SecondMagicTrade relays a signed token transfer: its onlyOwner transferFrom recovers the signer
    with ecrecover and requires the result to equal the named signer (no ERC-1271 path), then moves the signer''s
    own tokens with the token''s transferFrom; a signer whose account takes real code loses the relayed call while
    a direct transfer of its own tokens stays open. Re-rated INFORMATIONAL (PQ-19, migration-notice) from the study''s
    LOW: nothing locks. At block 26,438,999 the immutable owner 0x8f8419cba6d8727b257891a2d7e6eceab4aeb186 has no
    code and nonce 19, the contract holds no ETH and had no calls in 90 days, and the relay has no pause or cap.
    Fix: tell signers to finish relayed transfers or transfer directly before moving their accounts to real code.
    Refuter agreed; no corrections; the no-code signer claim is backed by live-eoa (an EOA with no code; the live
    check''s signer is a 7702 delegation).'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; SecondMagicTrade recovers the signer in onlyOwner transferFrom with no ERC-1271 path, a no-code signer succeeds (live-eoa), direct transfer works; no duplicate."
  claims: "b9c52decb5a79cb5ebd62eb6faa1790f1ada2dcd54d4811fb73f3c896b492ae2"
related: []
---

## What happens

The owner alone relays a signed token transfer: transferFrom recovers the signer with ECDSA and requires it to equal the named signer. A signer whose account takes real code recovers nothing, so the relay reverts; an EIP-7702 delegation keeps working. The signer can still transfer tokens directly.

## Evidence

- [transferFrom](https://etherscan.io/address/0x05597e12991b87d6c1f428941552e86e7907e4e4#code) recovers the signer with ECDSA, requires the result to equal the signer named in the call, and accepts a valid signature from an account with no code at the block.
- [The contract](https://etherscan.io/address/0x05597e12991b87d6c1f428941552e86e7907e4e4#code) has no ERC-1271 function; its [owner](https://etherscan.io/address/0x8f8419cba6d8727b257891a2d7e6eceab4aeb186), an account with no code that has sent 19 transactions, alone can call the relay.
- [The contract](https://etherscan.io/address/0x05597e12991b87d6c1f428941552e86e7907e4e4#code) moves the signer's own tokens with the token's transferFrom, so the signer can transfer them directly.

## Reviewer notes

### Mechanism

SecondMagicTrade sets an immutable owner to the deployer in the constructor (Metatransaction.sol lines 59-61); onlyOwner (lines 63-66) gates transferFrom (lines 91-108) and permit (lines 71-88). transferFrom builds a MetaTransfer request (signer, token, recipient, amount, deadline) and calls _verifyMetaTransfer (lines 162-192): it reads nonces[signer] (line 172), hashes the EIP-712 struct and domain (lines 173-187), checks v and low-s (line 188), calls ecrecover (line 190), and reverts InvalidSignature unless the recovered address is non-zero and equals request.signer (line 191). Then it increments nonces[signer] (line 105) and calls _safeTransferFrom (line 106), which calls token.transferFrom(signer, recipient, amount) (lines 130-136): the tokens move from the signer's own balance and the contract never holds them. Under EIP-8151 an account with real code recovers nothing, so line 191 reverts and the relayed transfer fails; an EIP-7702 delegation still recovers. The signer can transfer its own tokens directly with the token's transfer. permit only forwards v, r, s to token.permit (lines 71-88, 139-160); any recovery is in the token's code. Neither ERC-1271 selector is in the code. The owner at the block is 0x8f8419cba6d8727b257891a2d7e6eceab4aeb186, an account with no code and nonce 19; the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: neither isValidSignature selector is in the runtime code, and line 191 compares only the ecrecover result.
- Ruled out: A fixed gas amount to the precompile: the runtime code has GAS then STATICCALL, and the recovery is Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: A second recovery in this contract: permit only forwards v, r, s to token.permit; any recovery happens in the token's code.
- Ruled out: A closed path: the owner is an account with no code that has sent 19 transactions, and transferFrom has no pause, cap or end state.
- Ruled out: A fault usable today: a valid signature moves only the signer's own tokens to the recipient the signer signed; a signature recovering another address reverts InvalidSignature and a caller other than the owner reverts Unauthorized.
- Ruled out: No recent activity: the dossier's activity row is 0 transactions in the 90 days to the block and the contract holds no ETH; the path stays open to its owner and any signer.
- Ruled out: The row's old template lead (a token permit): this code is not a token; its own recovery is in transferFrom.
- Ruled out: Copies: the dossier lists one address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
