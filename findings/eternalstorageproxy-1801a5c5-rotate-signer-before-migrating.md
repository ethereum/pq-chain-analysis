---
id: eternalstorageproxy-1801a5c5-rotate-signer-before-migrating
format: 2
title: Bridge validators must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless validators move to real code; the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1801a5c5e72d174c3989399047975f962cf61c01'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0xca1f68d25b0ee94c6093c787df1b461a5a96469a#code
  proxy_of: '0xca1f68d25b0ee94c6093c787df1b461a5a96469a'
  copies: 9
  family: aa3173a40c29be4b0d919e746ebaae8c
  upgradeable: 'yes'
  admin: '0x2096b96e51c839182df8ca0a5c88033390de1fb9'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator with removeValidator and addValidator before that validator's account takes real code.
evidence_level: source
checks:
- id: impl
  call: '0x1801a5c5e72d174c3989399047975f962cf61c01'
  fn: implementation()(address)
  is: '0xCa1f68d25B0eE94c6093C787DF1B461A5a96469A'
  says: the proxy runs the ForeignBridgeErcToErc implementation
  for:
  - proxy_of
- id: powner
  call: '0x1801a5c5e72d174c3989399047975f962cf61c01'
  fn: upgradeabilityOwner()(address)
  is: '0x2096B96E51C839182dF8cA0A5c88033390dE1fB9'
  says: the proxy owner who can upgrade the bridge
  for:
  - upgradeable
- id: upgrade
  source: '0x1801a5c5e72d174c3989399047975f962cf61c01'
  file: EternalStorageProxy.sol
  line: 268
  has: function upgradeTo(uint256 version, address implementation) public onlyProxyOwner
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
- id: signed
  source: '0xca1f68d25b0ee94c6093c787df1b461a5a96469a'
  file: ForeignBridgeErcToErc.sol
  lines:
  - 468
  - 469
  has: Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract());
  says: executeSignatures first checks the validators' signatures
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xca1f68d25b0ee94c6093c787df1b461a5a96469a'
  file: ForeignBridgeErcToErc.sol
  line: 153
  has: address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0xca1f68d25b0ee94c6093c787df1b461a5a96469a'
  file: ForeignBridgeErcToErc.sol
  line: 154
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a listed validator
  for:
  - evidence-1
  - what
- id: required
  call: '0xd6391f79ed64153dc1a49788659c4f76dbd26a56'
  fn: requiredSignatures()(uint256)
  is: '2'
  says: 2 validator signatures are required
  for:
  - evidence-1
  - evidence-2
  - what
- id: vlist
  call: '0xd6391f79ed64153dc1a49788659c4f76dbd26a56'
  fn: validatorCount()(uint256)
  is: '3'
  says: 3 validators are listed
  for:
  - evidence-2
  - what
- id: v1
  code: '0x007793a154ce3f1bf95ee5bd7c7e1220bb55d669'
  is: empty
  says: the first validator is a plain key
  for:
  - evidence-2
- id: v2
  code: '0x01f52d522afe902640c914c94883b7f4007e9dfd'
  is: empty
  says: the second validator is a plain key
  for:
  - evidence-2
- id: v3
  code: '0x0278189d71cd18c5ce2d5ae5811c71bebbc9a788'
  is: empty
  says: the third validator is a plain key
  for:
  - evidence-2
- id: token
  call: '0x1801a5c5e72d174c3989399047975f962cf61c01'
  fn: erc20token()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the bridged token is USDT
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1801a5c5e72d174c3989399047975f962cf61c01'
  is: '1000000'
  says: the bridge holds 1 USDT
  for:
  - whose
- id: payout
  source: '0xca1f68d25b0ee94c6093c787df1b461a5a96469a'
  file: ForeignBridgeErcToErc.sol
  line: 668
  has: return tokenTransfer(_recipient, _amount);
  says: a signed message pays the bridged USDT to its recipient
  for:
  - what
  - whose
- id: addv
  source: '0xcf009f820a3236f6d4407d298d6ab818b950645f'
  file: BridgeValidators.sol
  line: 175
  has: function addValidator(address _validator) external onlyOwner
  says: the owner can add a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removev
  source: '0xcf009f820a3236f6d4407d298d6ab818b950645f'
  file: BridgeValidators.sol
  line: 185
  has: function removeValidator(address _validator) external onlyOwner
  says: the owner can remove a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xcf009f820a3236f6d4407d298d6ab818b950645f'
  file: BridgeValidators.sol
  line: 43
  has: require(msg.sender == owner());
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - what
- id: vowner
  call: '0xd6391f79ed64153dc1a49788659c4f76dbd26a56'
  fn: owner()(address)
  is: '0x2096B96E51C839182dF8cA0A5c88033390dE1fB9'
  says: the validator contract's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vownerkey
  nonce: '0x2096b96e51c839182df8ca0a5c88033390de1fb9'
  is: 97
  says: the owner is an account that has sent 97 transactions
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1801a5c5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17): TokenBridge proxy (ForeignBridgeErcToErc) pays out USDT
    only on 2 of 3 ECDSA validator signatures; all three validators are accounts without code and the live owner
    can rotate them with addValidator/removeValidator. Holds 1 USDT that claimTokens cannot move (users''). Refuter
    agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; a 2-of-3 ECDSA validator set the live owner can rotate, a PQ-17 notice at INFORMATIONAL; proxy_of and upgradeable are backed by checks."
  claims: "4e174942980f0287930a20d307ea284ed79db945a0986039a4b84acba7f609d3"
related: []
---

## What happens

This bridge pays out its USDT when 2 of its 3 validators sign the transfer with ECDSA. A validator whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The validators' owner can replace them first.

## Evidence

- [executeSignatures](https://etherscan.io/address/0xca1f68d25b0ee94c6093c787df1b461a5a96469a#code) recovers each signature with ecrecover and requires the validator contract to list the signer.
- The [validator contract](https://etherscan.io/address/0xcf009f820a3236f6d4407d298d6ab818b950645f#code) lets its owner add and remove validators; it lists 3 plain keys and needs 2.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation() is ForeignBridgeErcToErc at 0xca1f…469a. executeSignatures (line 468) calls Message.hasEnoughValidSignatures (lines 140-160): it reads requiredSignatures (2) from the validator contract 0xd639…6a56, recovers each of the first 2 signatures with ecrecover (line 153) and requires isValidator of the recovered address (line 154), with no repeats. Then it checks limits and the replay mark and, with feePercent 0, transfers the erc20token (USDT) to the recipient (line 668). The validator contract is itself a proxy (implementation BridgeValidators 0xcf00…645f); addValidator and removeValidator (lines 175, 185) are onlyOwner, owner 0x2096…1fb9, an account with no code and nonce 97, which is also the bridge's proxy owner. removeValidator needs more validators than required (3 > 2), so the owner adds the new key and removes the old one. claimTokens (line 653) cannot move the bridge's own USDT, so besides the signed path only an upgrade by the proxy owner moves it.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: hasEnoughValidSignatures has none (lines 140-160).
- Ruled out: keys already code or unset: the 3 listed validators have no code at the block and each has sent thousands of transactions.
- Ruled out: a direct path for the validators: executeSignatures never looks at msg.sender, and claimTokens excludes the bridged USDT (line 653).
- Ruled out: something breaking with nobody migrating: the recovery is plain ecrecover with all gas forwarded; the dossier lists no replay.
- Ruled out: paused or closed: the bridge is initialized with a non-zero execution limit; the public table's recoveries by this address are from 2019 (blocks 8,184,350 to 8,223,079), a lead not used on the card.
- Ruled out: copies: 8 more addresses run this code; they are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
