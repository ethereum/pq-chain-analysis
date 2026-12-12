---
id: eternalstorageproxy-b1bb5202-rotate-signer-before-migrating
format: 2
title: RAMP bridge validators must be replaced before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the validator contract's owner can replace a validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1bb52029e91454941706e9020ae6f0525664d34'
  name: EternalStorageProxy
  code: verified
  code_url: https://etherscan.io/address/0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8#code
  proxy_of: '0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd29c294290b9746264f0eadf5d4d3e360e918b60'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace a validator with addValidator and removeValidator before its account moves to real code.
evidence_level: bytecode
checks:
- id: slot8
  storage: '0xb1bb52029e91454941706e9020ae6f0525664d34'
  slot: '0x8'
  is: '0x0000000000000000000000008f9e9cc963fb9f1c080f349371ef265b37cbe9f8'
  says: the proxy keeps its implementation, 0x8f9e9cc9, in storage slot 8
  for:
  - proxy_of
- id: upgrade
  source: '0xb1bb52029e91454941706e9020ae6f0525664d34'
  file: .sol
  line: 300
  has: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
  says: the upgradeability owner can change the implementation
  for:
  - upgradeable
- id: upowner
  call: '0xb1bb52029e91454941706e9020ae6f0525664d34'
  fn: upgradeabilityOwner()(address)
  is: '0x8a63fe8fc68c6dee1201d85637b188c9f096a14f'
  says: the proxy's upgradeability owner is 0x8a63fe8f
  for:
  - upgradeable
- id: same1
  bytecode: '0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8'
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
  bytecode: '0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8'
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
  selector: '0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8'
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
  call: '0xb1bb52029e91454941706e9020ae6f0525664d34'
  fn: validatorContract()(address)
  is: '0xccc7b38640c8424df23e99bd08849ffc51f744ed'
  says: the bridge trusts the validator contract 0xccc7b386
  for:
  - what
- id: token
  call: '0xb1bb52029e91454941706e9020ae6f0525664d34'
  fn: erc20token()(address)
  is: '0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f'
  says: the bridged token is RAMP
  for:
  - what
  - whose
- id: bal
  call: '0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb1bb52029e91454941706e9020ae6f0525664d34'
  is: '6842642867150257161857334'
  says: the bridge holds 6,842,642.87 RAMP
  for:
  - whose
- id: req
  call: '0xccc7b38640c8424df23e99bd08849ffc51f744ed'
  fn: requiredSignatures()(uint256)
  is: '2'
  says: two validator signatures are required
  for:
  - justification
  - what
- id: list
  call: '0xccc7b38640c8424df23e99bd08849ffc51f744ed'
  fn: validatorList()(address[])
  is:
  - '0x9492f913e5886b2fe9558604b6a7747d1d4a16bc'
  - '0x0d42355dc04dd0afdc7c5c96b467493936596968'
  says: the validator contract lists two validators
  for:
  - what
- id: v1code
  code: '0x9492f913e5886b2fe9558604b6a7747d1d4a16bc'
  is: empty
  says: validator 0x9492f913 has no code today
  for:
  - what
- id: v2code
  code: '0x0d42355dc04dd0afdc7c5c96b467493936596968'
  is: empty
  says: validator 0x0d42355d has no code today
  for:
  - what
- id: vimpl
  call: '0xccc7b38640c8424df23e99bd08849ffc51f744ed'
  fn: implementation()(address)
  is: '0x08aa27d9530699a40327a1257be7ad15dc43888e'
  says: the validator contract runs the BridgeValidators code at 0x08aa27d9
  for:
  - notes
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
  call: '0xccc7b38640c8424df23e99bd08849ffc51f744ed'
  fn: owner()(address)
  is: '0xc37bb852641072ff9884d2d917a1bca54bf8d45e'
  says: the validator contract's owner is 0xc37bb852
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vownercode
  code: '0xc37bb852641072ff9884d2d917a1bca54bf8d45e'
  is: empty
  says: the validator contract's owner has no code
  for:
  - notes
- id: vownernonce
  nonce: '0xc37bb852641072ff9884d2d917a1bca54bf8d45e'
  is: 0
  says: the validator contract's owner has never sent a transaction
  for:
  - notes
- id: vupowner
  call: '0xccc7b38640c8424df23e99bd08849ffc51f744ed'
  fn: upgradeabilityOwner()(address)
  is: '0x8a63fe8fc68c6dee1201d85637b188c9f096a14f'
  says: the validator contract's upgradeability owner is 0x8a63fe8f, the same as the bridge's
  for:
  - notes
- id: upnonce
  nonce: '0x8a63fe8fc68c6dee1201d85637b188c9f096a14f'
  is: 0
  says: the upgradeability owner has never sent a transaction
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
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenBridge erc-to-erc foreign bridge for RAMP: an EternalStorageProxy whose implementation,
    0x8f9e9cc9 (unverified), sits in storage slot 8. It matches the verified 0x13bb76fe byte for byte except the
    metadata hash. It holds 6,842,642.87 RAMP of user deposits and pays out (executeSignatures) only when both validators
    of the validator contract sign with ECDSA. The validators have no code. Re-rated LOW -> INFORMATIONAL PQ-17
    (a migration notice for each validator key): the validator contract''s owner 0xc37bb852 can replace a validator.
    That owner and the upgradeability owner have never sent a transaction, so they are presumed live; the open question
    is whether anyone holds those keys. The two sibling bridges (DAI 0x4bc2af79, USDT 0xf208fdab) get their own
    rows. The refuter was unsure only on breaks-by-itself: there is no replay, but the bytecode has no fixed-gas
    call.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Checks ok: executeSignatures ecrecover plus isValidator (lines 222-223); both validators codeless, 2 required; owner addValidator/removeValidator replaces one; no ERC-1271 or other RAMP release path; no duplicate."
  claims: "020916e8a03445ab73b9ecd7d9aca1e3ea984d935cce681158bf096bcb466804"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy's implementation is byte-identical to the verified ForeignBridgeErcToErc twin whose 2-of-2 validator ECDSA release is read in source"
  claims: "b46b06705a4affa064c733e13cb310e4a9981f2111b573f213b19a3a6521f055"
related: []
---

## What happens

This bridge releases locked RAMP when two of its two validators sign the withdrawal with ECDSA. If a validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the same code as this bridge's, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0x08aa27d9530699a40327a1257be7ad15dc43888e#code) let the validator contract's owner replace a validator.

## Reviewer notes

### Mechanism

The address is an EternalStorageProxy whose implementation, 0x8f9e9cc9, sits in storage slot 8. 0x8f9e9cc9 is not verified, but its runtime code equals that of the verified ForeignBridgeErcToErc at 0x13bb76fe byte for byte up to the metadata hash (both 11,059 bytes; checked prefix and tail). executeSignatures (line 752) calls Message.hasEnoughValidSignatures (lines 204-227): it reads requiredSignatures from the validator contract 0xccc7b386 (2), recovers each signature with ecrecover (line 222), requires isValidator (line 223) and no repeat, then onExecuteMessage transfers RAMP (line 842). The validator contract (proxy to BridgeValidators at 0x08aa27d9) lists two validators, 0x9492f913 (1,030 txs) and 0x0d42355d (972 txs), both without code, so every withdrawal needs both. Its owner 0xc37bb852 can addValidator and removeValidator (lines 356-364, onlyOwner line 52). Both proxies' upgradeability owner is 0x8a63fe8f. Users deposit RAMP with relayTokens (line 882); claimTokens cannot take it (line 831). The bridge holds 6,842,642.87 RAMP.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: hasEnoughValidSignatures has none (lines 204-227).
- Ruled out: a rated issue: the recovery is the ecrecover builtin with all gas, no constant gas amount (line 222).
- Ruled out: a path that releases RAMP without validator signatures: relayTokens only deposits, claimTokens refuses the bridged token (line 831); only an upgrade by 0x8a63fe8f could change that.
- Ruled out: the sibling bridges 0x4bc2af79 (DAI) and 0xf208fdab (USDT) of the same family are their own rows.

### Questions

- The validator contract's owner 0xc37bb852 and the upgradeability owner 0x8a63fe8f have never sent a transaction (nonce 0): is either key still held? If neither is, nobody can replace a validator, and a validator moving to real code would stop withdrawals of the 6.84M RAMP for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
