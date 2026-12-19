---
id: transferlogic-1c2349ac-rotate-signer-before-migrating
format: 2
title: Wallet transfer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a transfer key's account takes real code; the account can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  name: TransferLogic
  code: verified
  code_url: https://etherscan.io/address/0x1c2349acbb7f83d07577692c75b6d7654899bf10#code
  copies: 2
  family: d5237ca7b0a87a99564aded29629e31a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to replace an account's transfer key before moving that key's account to real code.
evidence_level: source
checks:
- id: key-read
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  line: 776
  has: address assetKey = accountStorage.getKeyData(account, TRANSFER_KEY_INDEX);
  says: enter() reads the account's stored key at index 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: index-one
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  line: 744
  has: uint constant internal TRANSFER_KEY_INDEX = 1;
  says: the transfer key is stored at index 1
  for:
  - evidence-1
  - what
- id: verify-sig
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  lines:
  - 626
  - 630
  has: require(recoveredAddr == _signingKey, "signature verification failed");
  says: the recovered address must equal the stored key, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  line: 688
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with the ECDSA precompile
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the code
  for:
  - evidence-1
  - what
- id: self-only
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  lines:
  - 586
  - 589
  has: require (msg.sender == address(this), "only internal call is allowed");
  says: the transfer functions accept only calls from this contract itself
  for:
  - what
- id: transfer-guard
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  line: 791
  has: function transferEth(address payable _from, address _to, uint256 _amount) external allowSelfCallsOnly {
  says: transferEth carries the self-call-only guard
  for:
  - what
- id: enter-selfcall
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  lines:
  - 772
  - 785
  has: (bool success,) = address(this).call(_data);
  says: enter() checks the stored key's signature and then runs the signed request on itself
  for:
  - what
- id: transfer-eth
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  line: 794
  has: _from.call(abi.encodeWithSignature("invoke(address,uint256,bytes)", _to, _amount, ""));
  says: transferEth makes the account send ETH through invoke()
  for:
  - what
- id: transfer-erc20
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  line: 806
  has: _from.call(abi.encodeWithSignature("invoke(address,uint256,bytes)", _token, 0, methodData));
  says: transferErc20 moves the account's tokens through invoke()
  for:
  - what
- id: transfer-nft
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  lines:
  - 835
  - 849
  has: _from.call(abi.encodeWithSignature("invoke(address,uint256,bytes)", _nftContract, 0, methodData));
  says: transferNft moves the account's NFTs through invoke()
  for:
  - what
- id: nonce-used
  call: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  fn: getKeyNonce(address)(uint256)
  args:
  - '0x13667a2711960c95faE074F90E0f739BC324d1ED'
  is: '1600676797847000'
  says: this logic's nonce for the account's transfer key is set, so enter() has run here
  for:
  - evidence-2
- id: nonce-write
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  lines:
  - 727
  - 732
  has: keyNonce[_key] = _nonce;
  says: checkAndUpdateNonce writes keyNonce
  for:
  - evidence-2
- id: nonce-call
  source: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  file: TransferLogic.sol
  line: 777
  has: checkAndUpdateNonce(assetKey, _nonce);
  says: enter() is where checkAndUpdateNonce is called
  for:
  - evidence-2
- id: account-manager
  call: '0x67913a00a459fcd41cbf4124a887e8d8de0742c0'
  fn: manager()(address)
  is: '0xDF8aC96BC9198c610285b3d1B29de09621B04528'
  says: the account using this logic has manager 0xdf8ac96b
  for:
  - evidence-2
  - what
- id: account-key
  call: '0xadc92d1fd878580579716d944ef3460e241604b7'
  fn: getKeyData(address,uint256)(address)
  args:
  - '0x67913a00a459fcd41cbf4124a887e8d8de0742c0'
  - 1
  is: '0x13667a2711960c95faE074F90E0f739BC324d1ED'
  says: the account's transfer key at index 1 is set
  for:
  - evidence-2
- id: key-status
  call: '0xadc92d1fd878580579716d944ef3460e241604b7'
  fn: getKeyStatus(address,uint256)(uint256)
  args:
  - '0x67913a00a459fcd41cbf4124a887e8d8de0742c0'
  - 1
  is: 0
  says: the account's transfer key is not frozen
  for:
  - notes
- id: logic-authorized
  call: '0xdf8ac96bc9198c610285b3d1b29de09621b04528'
  fn: isAuthorized(address)(bool)
  args:
  - '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  is: 'true'
  says: the account's manager authorizes this logic at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: accountlogic-authorized
  call: '0xdf8ac96bc9198c610285b3d1b29de09621b04528'
  fn: isAuthorized(address)(bool)
  args:
  - '0x205dc661Ee6946319ebb0698A017BCc20549910F'
  is: 'true'
  says: the account's manager authorizes AccountLogic at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: replace-admin
  source: '0x205dc661ee6946319ebb0698a017bcc20549910f'
  file: AccountLogic.sol
  lines:
  - 1172
  - 1181
  has: uint256 index; //index default value is 0, admin key
  says: AccountLogic.enter() checks the admin key (index 0) for actions other than adding a key
  for:
  - action
  - evidence-3
  - what
- id: replace-enter
  source: '0x205dc661ee6946319ebb0698a017bcc20549910f'
  file: AccountLogic.sol
  lines:
  - 908
  - 915
  has: uint256 keyIndex = getKeyIndex(_data);
  says: AccountLogic.enter() chooses the key by the action in _data
  for:
  - action
  - evidence-3
  - what
- id: replace-delay
  source: '0x205dc661ee6946319ebb0698a017bcc20549910f'
  file: AccountLogic.sol
  line: 981
  has: accountStorage.setDelayData(_account, CHANGE_ALL_OPERATION_KEYS, hash, now + DELAY_CHANGE_OPERATION_KEY);
  says: changeAllOperationKeys starts a seven-day delay
  for:
  - action
  - evidence-3
  - justification
  - what
- id: replace-delay-const
  source: '0x205dc661ee6946319ebb0698a017bcc20549910f'
  file: AccountLogic.sol
  line: 787
  has: uint256 constant internal DELAY_CHANGE_OPERATION_KEY = 7 days;
  says: the operation-key delay is seven days
  for:
  - action
  - evidence-3
  - what
- id: replace-trigger
  source: '0x205dc661ee6946319ebb0698a017bcc20549910f'
  file: AccountLogic.sol
  lines:
  - 986
  - 1001
  has: accountStorage.setKeyData(_account, i+1, pk);
  says: after the delay, triggerChangeAllOperationKeys writes the new operation keys, including index 1
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setkey
  source: '0xadc92d1fd878580579716d944ef3460e241604b7'
  file: AccountStorage.sol
  line: 536
  has: function setKeyData(address payable _account, uint256 _index, address _key) external allowAuthorizedLogicContractsCallsOnly(_account)
    {
  says: AccountStorage.setKeyData writes a stored key and only an authorized logic can call it
  for:
  - what
- id: setkey-guard
  source: '0xadc92d1fd878580579716d944ef3460e241604b7'
  file: AccountStorage.sol
  lines:
  - 474
  - 475
  has: require(LogicManager(Account(_account).manager()).isAuthorized(msg.sender), "not an authorized logic");
  says: setKeyData requires the caller to be an authorized logic of the account's manager
  for:
  - what
- id: direct-transfer
  call: '0x1c2349acbb7f83d07577692c75b6d7654899bf10'
  fn: transferEth(address,address,uint256)
  args:
  - '0x67913a00a459fcd41cbf4124a887e8d8de0742c0'
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x13667a2711960c95faE074F90E0f739BC324d1ED'
  reverts_with: only internal call is allowed
  says: the transfer key cannot call transferEth directly
  for:
  - notes
- id: direct-invoke
  call: '0x67913a00a459fcd41cbf4124a887e8d8de0742c0'
  fn: invoke(address,uint256,bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  - 0x
  from: '0x13667a2711960c95faE074F90E0f739BC324d1ED'
  reverts_with: not an authorized logic
  says: the transfer key cannot make the account call invoke directly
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
- who: r-1c2349ac, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (PQ-19) to rotate-signer-before-migrating (PQ-17): TransferLogic.enter
    reads the account''s stored transfer key at index 1 and requires an ECDSA signature of it (TransferLogic.sol
    626-630, 688, 744-785), with no ERC-1271 branch and no direct path (transferEth reverts only internal call;
    invoke reverts not an authorized logic). LOW -> INFORMATIONAL PQ-17, liveness: the key holder must have the
    account''s admin key replace the transfer key via AccountLogic changeAllOperationKeys (seven-day delay) before
    moving the key''s account to real code. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TransferLogic.enter reads the account's stored transfer key at index 1 and requires an ecrecover signature of it (TransferLogic.sol 626-630, 688, 744-785), with no ERC-1271 branch and no direct transfer path; the account's admin key can replace the key through AccountLogic after a seven-day delay. The PQ-17 rotate-before-migrating notice holds."
  claims: "7f4d3c0cc2383ea0a3b02effeabf0ed6c995cf1efdc27e4ac7a6be48d0019393"
related: []
---

## What happens

This logic moves an account's ETH, tokens or NFTs when the account's stored transfer key signs with ECDSA. A key whose account takes real code stops recovering, so its transfers fail; an EIP-7702 delegation still works. The account's admin key can replace the transfer key after a seven-day delay.

## Evidence

- [enter](https://etherscan.io/address/0x1c2349acbb7f83d07577692c75b6d7654899bf10#code) reads the account's key at index 1 and requires an ECDSA signature of it; there is no ERC-1271 branch.
- An account's [manager](https://etherscan.io/address/0xdf8ac96bc9198c610285b3d1b29de09621b04528) authorizes this logic, and this logic's nonce for the account's transfer key is set.
- [AccountLogic](https://etherscan.io/address/0x205dc661ee6946319ebb0698a017bcc20549910f#code) replaces operation keys when the admin key signs and seven days pass.

## Reviewer notes

### Mechanism

TransferLogic.enter(_data, _signature, _nonce) (TransferLogic.sol lines 772-785) reads the account from the first argument of _data (line 773), checks key status at index 1 (line 774), reads the account's stored key at index 1 from AccountStorage 0xadc92d1f...04b7 (lines 744, 776), updates its nonce (lines 727-732, 777), hashes _data and the nonce with this logic's address (line 778), and requires recover(signHash, signature) to equal that stored key (lines 626-630, 650-689); ecrecover is called at line 688. It then self-calls _data (line 782), reaching transferEth, transferErc20 and transferNft, which accept only self-calls (lines 586-589) and call the account's invoke (lines 791-795, 800-807, 835-850). There is no ERC-1271 call. AccountStorage.setKeyData (AccountStorage.sol line 536) is callable only by an authorized logic (lines 305-308). AccountLogic 0x205dc661, authorized by the same manager, chooses the admin key (index 0) for changeAllOperationKeys (lines 908-915, 1172-1181), sets a seven-day delay (lines 787, 981), and triggerChangeAllOperationKeys then writes the new keys with setKeyData (lines 986-1001).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a key with code: verifySig only recovers with ecrecover and compares to the stored key (lines 626-630, 688); the ERC-1271 selector is absent from the code.
- Ruled out: A direct call doing the same act: transferEth reverts for the transfer key with 'only internal call is allowed' and the account's invoke reverts with 'not an authorized logic'; the stored, replaceable key makes this a rotate-before-migrating notice, not a signed shortcut beside a direct call.
- Ruled out: Closed for good or dormant: the account's manager authorizes this logic at the block, this logic's nonce for the account's transfer key is set, so enter() has run here, and the key is set and not frozen.
- Ruled out: Breaks at activation or a fixed gas amount: the code calls the ecrecover builtin with no fixed gas operand, so nothing fails with nobody migrating.
- Ruled out: A signature re-checked later: the signature is verified in the same call that performs the transfer (lines 772-785), not in a later step.
- Ruled out: Other copies: 2 addresses run this code; this card is about this address alone, which is authorized by manager 0xdf8ac96b and has its keyNonce set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
