---
id: eternalstorageproxy-f208fdab-rotate-signer-before-migrating
format: 2
title: USDT bridge validator must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until its one validator moves to real code; the validator contract's owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf208fdab10503295e74c877a4d6b1d840deb8e4f'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0xa740d5eb72f91db9adbd7250b30cfd8fac88889d#code
  proxy_of: '0xa740d5eb72f91db9adbd7250b30cfd8fac88889d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd050d300ff0db28b9229dde3ce12199b9828f470'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the validator with addValidator and removeValidator before its account moves to real code.
evidence_level: bytecode
checks:
- id: slot8
  storage: '0xf208fdab10503295e74c877a4d6b1d840deb8e4f'
  slot: '0x8'
  is: '0x000000000000000000000000a740d5eb72f91db9adbd7250b30cfd8fac88889d'
  says: the proxy keeps its implementation, 0xa740d5eb, in storage slot 8
  for:
  - proxy_of
- id: upgrade
  source: '0xf208fdab10503295e74c877a4d6b1d840deb8e4f'
  file: EternalStorageProxy.sol
  line: 305
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can change the implementation
  for:
  - upgradeable
- id: upowner
  call: '0xf208fdab10503295e74c877a4d6b1d840deb8e4f'
  fn: upgradeabilityOwner()(address)
  is: '0xd050d300ff0db28b9229dde3ce12199b9828f470'
  says: the proxy's upgradeability owner is 0xd050d300
  for:
  - upgradeable
- id: same1
  bytecode: '0xa740d5eb72f91db9adbd7250b30cfd8fac88889d'
  has: '0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a'
  says: the implementation's runtime code starts with these bytes
  for:
  - evidence-1
  - what
- id: same1t
  bytecode: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  has: '0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a'
  says: the verified ForeignBridgeErcToErc at 0x13bb76fe starts with the same bytes
  for:
  - evidence-1
  - what
- id: same2
  bytecode: '0xa740d5eb72f91db9adbd7250b30cfd8fac88889d'
  has: '0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00'
  says: the implementation's code ends, before its metadata, with these bytes
  for:
  - evidence-1
  - what
- id: same2t
  bytecode: '0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e'
  has: '0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00'
  says: the verified twin 0x13bb76fe ends with the same bytes
  for:
  - evidence-1
  - what
- id: sel
  selector: '0xa740d5eb72f91db9adbd7250b30cfd8fac88889d'
  fn: executeSignatures(uint8[],bytes32[],bytes32[],bytes)
  says: the implementation has the signed withdrawal function
  for:
  - what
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
  call: '0xf208fdab10503295e74c877a4d6b1d840deb8e4f'
  fn: validatorContract()(address)
  is: '0x23f267441a9b947d7cc8b7b7ad6b50565691933e'
  says: the bridge trusts the validator contract 0x23f26744
  for:
  - what
- id: token
  call: '0xf208fdab10503295e74c877a4d6b1d840deb8e4f'
  fn: erc20token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the bridged token is USDT
  for:
  - what
  - whose
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf208fdab10503295e74c877a4d6b1d840deb8e4f'
  is: '1986677'
  says: the bridge holds 1.99 USDT
  for:
  - whose
- id: req
  call: '0x23f267441a9b947d7cc8b7b7ad6b50565691933e'
  fn: requiredSignatures()(uint256)
  is: '1'
  says: one validator signature is required
  for:
  - justification
  - what
- id: list
  call: '0x23f267441a9b947d7cc8b7b7ad6b50565691933e'
  fn: validatorList()(address[])
  is:
  - '0x5951495c867914a0c8621f542aa1e41da17eb3c1'
  says: the validator contract lists one validator
  for:
  - what
- id: vcode
  code: '0x5951495c867914a0c8621f542aa1e41da17eb3c1'
  is: empty
  says: the validator 0x5951495c has no code today
  for:
  - what
- id: vnonce
  nonce: '0x5951495c867914a0c8621f542aa1e41da17eb3c1'
  is: 0
  says: the validator has never sent a transaction on mainnet
  for:
  - notes
- id: vimpl
  call: '0x23f267441a9b947d7cc8b7b7ad6b50565691933e'
  fn: implementation()(address)
  is: '0xf7f5c83bf4f7f5a8f51ff4cf4d2dfe0fc5e4a546'
  says: the validator contract runs the code at 0xf7f5c83b
  for:
  - evidence-2
- id: vsame1
  bytecode: '0xf7f5c83bf4f7f5a8f51ff4cf4d2dfe0fc5e4a546'
  has: '0x6080604052600436106100e55763ffffffff7c01000000000000000000000000000000000000000000000000000000006000350416630f43a67781146100ea5780632bda4eee14610111578063392e53cd1461015257806340a141ff1461017b5780634d238c8e1461019e57806352af719f146101bf5780'
  says: the validator contract's code starts with these bytes
  for:
  - evidence-2
- id: vsame1t
  bytecode: '0x08aa27d9530699a40327a1257be7ad15dc43888e'
  has: '0x6080604052600436106100e55763ffffffff7c01000000000000000000000000000000000000000000000000000000006000350416630f43a67781146100ea5780632bda4eee14610111578063392e53cd1461015257806340a141ff1461017b5780634d238c8e1461019e57806352af719f146101bf5780'
  says: the verified BridgeValidators at 0x08aa27d9 starts with the same bytes
  for:
  - evidence-2
- id: vsame2
  bytecode: '0xf7f5c83bf4f7f5a8f51ff4cf4d2dfe0fc5e4a546'
  has: '0x1691161790526040805192909401829003909120865285019590955292909201600020805473ffffffffffffffffffffffffffffffffffffffff191690555050505050565b60008282111561130b57fe5b50900390565b81810182811015610d9557fe00'
  says: the validator contract's code ends, before its metadata, with these bytes
  for:
  - evidence-2
- id: vsame2t
  bytecode: '0x08aa27d9530699a40327a1257be7ad15dc43888e'
  has: '0x1691161790526040805192909401829003909120865285019590955292909201600020805473ffffffffffffffffffffffffffffffffffffffff191690555050505050565b60008282111561130b57fe5b50900390565b81810182811015610d9557fe00'
  says: the verified BridgeValidators 0x08aa27d9 ends with the same bytes
  for:
  - evidence-2
- id: add
  source: '0x08aa27d9530699a40327a1257be7ad15dc43888e'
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
  source: '0x08aa27d9530699a40327a1257be7ad15dc43888e'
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
  source: '0x08aa27d9530699a40327a1257be7ad15dc43888e'
  file: BridgeValidators.sol
  line: 52
  has: require(msg.sender == owner());
  says: onlyOwner admits only the owner
  for:
  - evidence-2
  - justification
- id: vowner
  call: '0x23f267441a9b947d7cc8b7b7ad6b50565691933e'
  fn: owner()(address)
  is: '0xd050d300ff0db28b9229dde3ce12199b9828f470'
  says: the validator contract's owner is 0xd050d300
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vownercode
  code: '0xd050d300ff0db28b9229dde3ce12199b9828f470'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: vownernonce
  nonce: '0xd050d300ff0db28b9229dde3ce12199b9828f470'
  is: 37
  says: the owner has sent 37 transactions
  for:
  - notes
- id: vupowner
  call: '0x23f267441a9b947d7cc8b7b7ad6b50565691933e'
  fn: upgradeabilityOwner()(address)
  is: '0xd050d300ff0db28b9229dde3ce12199b9828f470'
  says: the validator contract's upgradeability owner is the same key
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
- who: r-f208fdab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenBridge erc-to-erc foreign bridge for USDT: an EternalStorageProxy whose implementation,
    0xa740d5eb (slot 8, unverified), matches the verified ForeignBridgeErcToErc 0x13bb76fe except the metadata hash;
    its validator contract runs code matching the verified 0x08aa27d9. Withdrawals need one signature from the one
    listed validator, 0x5951495c (no code, nonce 0, presumed live). The owner 0xd050d300 (no code, 37 transactions;
    also the upgradeability owner of both proxies) can addValidator and then removeValidator. Re-rated LOW -> INFORMATIONAL
    PQ-17. It holds 1.99 USDT. Whether it is still used is open: that needs its logs. Bytecode evidence, so a candidate.
    The refuter agreed. No corrections. Filing waits on the code-status question for slot-8 proxies on #874.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: All checks pass. executeSignatures recovers with ecrecover and requires isValidator (ForeignBridgeErcToErc.sol:222-223) with no ERC-1271 path. Owner addValidator/removeValidator (BridgeValidators.sol:356-364) can replace the signer."
  claims: "6b2f61a3ce4f907bbb340acf423f831082df99bb09e75b0ba27da8ce4997c1da"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy's implementation and validator contract are byte-identical to verified twins; the one code-less validator's ECDSA release is read in their source"
  claims: "7239b142b9756400e520ec543ae3eb89b4d98ea87120b3a3c773d213b81201ac"
related: []
---

## What happens

This bridge releases locked USDT when its one listed validator signs the withdrawal with ECDSA. If that validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the same code as this bridge's, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0x08aa27d9530699a40327a1257be7ad15dc43888e#code), the same code as this bridge's validator contract's, let its owner replace a validator.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation, 0xa740d5eb, sits in storage slot 8. 0xa740d5eb is not verified, but its runtime code equals that of the verified ForeignBridgeErcToErc at 0x13bb76fe byte for byte up to the metadata hash (both 11,059 bytes; checked prefix and tail). executeSignatures (line 752) calls Message.hasEnoughValidSignatures (lines 204-227): it reads requiredSignatures from the validator contract 0x23f26744 (1), recovers each signature with ecrecover (line 222), requires isValidator (line 223), then onExecuteMessage transfers USDT (line 842). The validator contract runs 0xf7f5c83b, the same code as the verified BridgeValidators at 0x08aa27d9 up to the metadata hash; it lists one validator, 0x5951495c, an account without code. Its owner 0xd050d300 (no code, nonce 37) can addValidator and removeValidator (lines 356-364, onlyOwner line 52); the same key is the upgradeability owner of both proxies. Users deposit USDT with relayTokens (line 882); claimTokens cannot take it (line 831). The bridge holds 1.99 USDT and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures has none (lines 204-227).
- Ruled out: a rated issue: the recovery is the ecrecover builtin with all gas, no constant gas amount (line 222).
- Ruled out: a path that releases USDT without the validator's signature: relayTokens only deposits, claimTokens refuses the bridged token (line 831); only an upgrade by 0xd050d300 could change that.
- Ruled out: an owner nobody can use: 0xd050d300 has no code and has sent 37 transactions.
- Ruled out: the sibling bridge 0xb1bb5202 (RAMP) of the same family is its own row.

### Questions

- Is this bridge still in use? It holds only 1.99 USDT, and its one validator 0x5951495c has never sent a transaction on mainnet (nonce 0). The reader may check the bridge's RelayedMessage and UserRequestForAffirmation logs for recent activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
