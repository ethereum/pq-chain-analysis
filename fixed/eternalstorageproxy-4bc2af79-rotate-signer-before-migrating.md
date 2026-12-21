---
id: eternalstorageproxy-4bc2af79-rotate-signer-before-migrating
format: 2
title: DAI bridge validator must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator moves to real code; the validator contract's owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bc2af7965db517d780cbc15b8ec5969932c76b8'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code
  proxy_of: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4fa5fe98fe0556c9af37542149d59b0bde52b17b'
value:
  usd: 1501
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the validator with addValidator and removeValidator before its account moves to real code.
evidence_level: source
checks:
- id: slot8
  storage: '0x4bc2af7965db517d780cbc15b8ec5969932c76b8'
  slot: '0x8'
  is: '0x00000000000000000000000013bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  says: the proxy keeps its implementation, 0x13bb76fe, in storage slot 8
  for:
  - evidence-1
  - proxy_of
- id: upgrade
  source: '0x4bc2af7965db517d780cbc15b8ec5969932c76b8'
  file: EternalStorageProxy.sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can change the implementation
  for:
  - upgradeable
- id: upowner
  call: '0x4bc2af7965db517d780cbc15b8ec5969932c76b8'
  fn: upgradeabilityOwner()(address)
  is: '0x4fa5fe98fe0556c9af37542149d59b0bde52b17b'
  says: the proxy's upgradeability owner is 0x4fa5fe98
  for:
  - upgradeable
- id: exec
  source: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  file: ForeignBridgeErcToErc.sol
  line: 753
  has: Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract(), false);
  says: executeSignatures checks the validators' signatures before paying
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  file: ForeignBridgeErcToErc.sol
  line: 222
  has: address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  file: ForeignBridgeErcToErc.sol
  line: 223
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a listed validator
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  file: ForeignBridgeErcToErc.sol
  line: 842
  has: return erc20token().transfer(_recipient, amount);
  says: a relayed withdrawal transfers the bridged token to the recipient
  for:
  - what
- id: noclaim
  source: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  file: ForeignBridgeErcToErc.sol
  line: 831
  has: require(_token != address(erc20token()));
  says: claimTokens cannot take the bridged token
  for:
  - whose
- id: deposit
  source: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  file: ForeignBridgeErcToErc.sol
  line: 882
  has: erc20token().transferFrom(_sender, address(this), _amount);
  says: users deposit the bridged token into the bridge with relayTokens
  for:
  - whose
- id: vc
  call: '0x4bc2af7965db517d780cbc15b8ec5969932c76b8'
  fn: validatorContract()(address)
  is: '0x8a339ef672fc4d75f8b6451250f86f1c137939fa'
  says: the bridge trusts the validator contract 0x8a339ef6
  for:
  - notes
- id: token
  call: '0x4bc2af7965db517d780cbc15b8ec5969932c76b8'
  fn: erc20token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the bridged token is DAI
  for:
  - what
  - whose
- id: bal
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4bc2af7965db517d780cbc15b8ec5969932c76b8'
  is: '1502000000000000000000'
  says: the bridge holds 1,502 DAI
  for:
  - whose
- id: req
  call: '0x8a339ef672fc4d75f8b6451250f86f1c137939fa'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one validator signature is required
  for:
  - what
- id: list
  call: '0x8a339ef672fc4d75f8b6451250f86f1c137939fa'
  fn: validatorList()(address[])
  is:
  - '0x2dbe47fa44480c9e0ac27ea07ab2d4a674a097c4'
  says: the validator contract lists one validator
  for:
  - what
- id: v1code
  code: '0x2dbe47fa44480c9e0ac27ea07ab2d4a674a097c4'
  is: empty
  says: the validator 0x2dbe47fa has no code today
  for:
  - what
- id: vimpl
  call: '0x8a339ef672fc4d75f8b6451250f86f1c137939fa'
  fn: implementation()(address)
  is: '0xbb40b35729ad181e8514296ddca95eea7cd0cbee'
  says: the validator contract runs the BridgeValidators code at 0xbb40b357
  for:
  - notes
- id: add
  source: '0xbb40b35729ad181e8514296ddca95eea7cd0cbee'
  file: BridgeValidators.sol
  lines:
  - 356
  - 359
  has: function addValidator(address _validator) external onlyOwner {
  says: the owner can add a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xbb40b35729ad181e8514296ddca95eea7cd0cbee'
  file: BridgeValidators.sol
  lines:
  - 361
  - 364
  has: function removeValidator(address _validator) external onlyOwner {
  says: the owner can remove a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xbb40b35729ad181e8514296ddca95eea7cd0cbee'
  file: BridgeValidators.sol
  line: 52
  has: require(msg.sender == owner());
  says: onlyOwner admits only the owner
  for:
  - evidence-2
  - justification
- id: vowner
  call: '0x8a339ef672fc4d75f8b6451250f86f1c137939fa'
  fn: owner()(address)
  is: '0x4fa5fe98fe0556c9af37542149d59b0bde52b17b'
  says: the validator contract's owner is 0x4fa5fe98
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vownercode
  code: '0x4fa5fe98fe0556c9af37542149d59b0bde52b17b'
  is: empty
  says: the validator contract's owner has no code
  for:
  - notes
- id: vownernonce
  nonce: '0x4fa5fe98fe0556c9af37542149d59b0bde52b17b'
  min: 201
  says: the validator contract's owner has sent at least 201 transactions
  for:
  - notes
- id: vupowner
  call: '0x8a339ef672fc4d75f8b6451250f86f1c137939fa'
  fn: upgradeabilityOwner()(address)
  is: '0x4fa5fe98fe0556c9af37542149d59b0bde52b17b'
  says: the validator contract's upgradeability owner is 0x4fa5fe98, the same as the bridge's
  for:
  - notes
- id: v1nonce
  nonce: '0x2dbe47fa44480c9e0ac27ea07ab2d4a674a097c4'
  is: 6
  says: the validator has sent six transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4bc2af79, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenBridge erc-to-erc foreign bridge for DAI: an EternalStorageProxy whose implementation is
    the verified ForeignBridgeErcToErc 0x13bb76fe (storage slot 8, backed by a storage check). executeSignatures
    pays out when the validator contract''s one listed validator, 0x2dbe47fa (no code, 1 signature required), signs
    with ecrecover. The validator contract''s owner, 0x4fa5fe98 (no code, at least 201 transactions, also the upgradeability
    owner of both proxies), can add a new validator and remove the old one. Re-rated LOW -> INFORMATIONAL PQ-17
    (a migration notice for the validator key). It holds 1,502 DAI of user deposits, which claimTokens cannot take.
    Activity was not read (no use data). The refuter agreed. No corrections. Sibling bridges: RAMP 0xb1bb5202 (held)
    and USDT 0xf208fdab.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: All claims hold: executeSignatures ecrecovers (line 222) against a single listed validator (isValidator, line 223); the owner's addValidator/removeValidator (356-364) replace it. No other DAI release path exists."
  claims: "ea471b97b543cd4ccd90bc36eb51a2df1b3fc4d356a13eb890e88b5e231c69d7"
related: []
---

## What happens

This bridge releases locked DAI when its one validator signs the withdrawal with ECDSA. If the validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the code this bridge runs, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0xbb40b35729ad181e8514296ddca95eea7cd0cbee#code) let the validator contract's owner replace a validator.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation, the verified ForeignBridgeErcToErc at 0x13bb76fe, sits in storage slot 8. executeSignatures (line 752) calls Message.hasEnoughValidSignatures (lines 204-227): it reads requiredSignatures from the validator contract 0x8a339ef6 (1), recovers each signature with ecrecover (line 222), requires isValidator (line 223) and no repeat; within the execution limits (30M DAI a day, 1.5M a transaction) onExecuteMessage transfers DAI (line 842). The validator contract (proxy to BridgeValidators at 0xbb40b357) lists one validator, 0x2dbe47fa, an account without code (nonce 6), so every withdrawal needs its signature. The validator contract's owner 0x4fa5fe98 (no code, nonce 201) can addValidator and removeValidator (lines 356-364, onlyOwner line 52); the same address is the bridge's owner and the upgradeability owner of both proxies. Users deposit DAI with relayTokens (line 882); claimTokens cannot take it (line 831). The bridge holds 1,502 DAI.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures has none (lines 204-227).
- Ruled out: a rated issue: the recovery is the ecrecover builtin with all gas, no constant gas amount (line 222).
- Ruled out: a path that releases DAI without the validator's signature: relayTokens only deposits, claimTokens refuses the bridged token (line 831); only an upgrade by the upgradeability owner 0x4fa5fe98 could change that.
- Ruled out: an unreachable owner: 0x4fa5fe98 has sent 201 transactions and has no code at the block.
- Ruled out: the sibling bridges 0xb1bb5202 (RAMP) and 0xf208fdab (USDT) of the same family are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
