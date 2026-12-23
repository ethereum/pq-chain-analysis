---
id: bridgedechelon-fea30025-fixed-signer
format: 2
title: Bridged Echelon mints stop for users if its fixed validator takes real code
status: confirmed
severity: INFORMATIONAL
justification: Users submit the fixed validator's signature and cannot make it vouch; exit stops if the validator
  takes real code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfea300256736dc102f63552303a5b0995b15f79e'
  name: BridgedEchelon
  code: verified
  code_url: https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x301b6ae371273708aeefdf8f5778c09ca4b95c1e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new bECH token with a replaceable validator before the validator's account takes real code.
evidence_level: source
checks:
- id: code-contract
  code: '0xfea300256736dc102f63552303a5b0995b15f79e'
  is: contract
  bytes: 6174
  says: the address runs 6,174 bytes of contract code
  for:
  - notes
- id: validator-array
  storage: '0xfea300256736dc102f63552303a5b0995b15f79e'
  slot: 4
  is: 1
  says: the validators array holds one validator
  for:
  - evidence-3
- id: validator-0
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: validators(uint256)(address)
  args:
  - 0
  is: '0x9eb60da03460c434466a8b8a33876e8661934676'
  says: validators[0] is 0x9eb60dA03460C434466A8b8A33876e8661934676
  for:
  - action
  - evidence-3
  - what
- id: validator-1
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: validators(uint256)(address)
  args:
  - 1
  reverts: true
  says: there is no second validator
  for:
  - evidence-3
- id: validator-code
  code: '0x9eb60da03460c434466a8b8a33876e8661934676'
  is: empty
  says: the validator account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: validator-nonce
  nonce: '0x9eb60da03460c434466a8b8a33876e8661934676'
  is: 0
  says: the validator has never sent a transaction (nonce 0)
  for:
  - evidence-3
- id: owner
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: owner()(address)
  is: '0x301b6ae371273708aeefdf8f5778c09ca4b95c1e'
  says: the owner is 0x301b6aE371273708aEEFdF8F5778c09Ca4b95C1e
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0x301b6ae371273708aeefdf8f5778c09ca4b95c1e'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x301b6ae371273708aeefdf8f5778c09ca4b95c1e'
  is: 100
  says: the owner has sent 100 transactions
  for:
  - evidence-3
- id: foreign
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: foreignContract()(address)
  is: '0x272e810ad0861919f8d5f35f31e92f35dcc7563c'
  says: foreignContract is 0x272e810Ad0861919f8d5F35f31e92f35DCc7563C
  for:
  - notes
- id: ecrecover
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  line: 155
  has: addresses[i] = ecrecover(_hash, v, r, s);
  says: recoverAddresses recovers each signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover-loop
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  lines:
  - 140
  - 157
  has: for (uint i = 0; i < count; i++)
  says: recoverAddresses returns one recovered address per 65-byte signature
  for:
  - evidence-1
- id: verify-length
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  line: 540
  has: require(recovered.length == validators.length, "Invalid number of signatures");
  says: verifyValidators requires one recovered address per stored validator
  for:
  - evidence-1
- id: verify-match
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  lines:
  - 539
  - 547
  has: if(validators[i] != recovered[i]) {
  says: verifyValidators requires each recovered address to equal the stored validator in order
  for:
  - evidence-1
  - justification
  - what
- id: exit-public
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  line: 524
  has: function exit(bytes32 _txnHash, address _foreignContract, uint256 _amount, bytes _signatures) public {
  says: exit is public and takes the signatures from its caller
  for:
  - evidence-2
  - justification
  - what
- id: exit-verify
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  line: 528
  has: require(verifyValidators(recovered), "Validator verification failed.");
  says: exit reverts unless verifyValidators passes
  for:
  - evidence-1
  - justification
  - what
- id: exit-mint
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  lines:
  - 524
  - 533
  has: mint(msg.sender, _amount);
  says: exit mints the amount to the caller and never calls the validator
  for:
  - evidence-2
  - what
- id: entrance-caller
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  line: 571
  has: return keccak256(abi.encode( bytes4(0x8177cf3c), msg.sender, txnHash, _contractAddress, _amount));
  says: the signed hash includes msg.sender, binding the signature to the caller
  for:
  - what
- id: add-push
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  lines:
  - 511
  - 513
  has: validators.push(_validator);
  says: addValidator only appends to the validators array
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-internal
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  lines:
  - 549
  - 554
  has: _mint(_to, _amount);
  says: mint is internal and adds to the recipient's balance
  for:
  - notes
- id: enter-burn
  source: '0xfea300256736dc102f63552303a5b0995b15f79e'
  file: BridgedEchelon.sol
  lines:
  - 519
  - 522
  has: burn(_amount);
  says: enter only burns the caller's tokens
  for:
  - notes
- id: no-1271
  bytecode: '0xfea300256736dc102f63552303a5b0995b15f79e'
  has: 1626ba7e
  absent: true
  says: the bytecode holds no ERC-1271 signature check selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xfea300256736dc102f63552303a5b0995b15f79e'
  has: 20c13b0b
  absent: true
  says: the bytecode holds no legacy ERC-1271 selector
  for:
  - notes
- id: no-remove
  selector: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: removeValidator(address)
  absent: true
  says: the contract has no removeValidator function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set
  selector: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: setValidator(address)
  absent: true
  says: the contract has no setValidator function
  for:
  - evidence-2
  - what
- id: no-update
  selector: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: updateValidator(address,address)
  absent: true
  says: the contract has no updateValidator function
  for:
  - evidence-2
  - what
- id: no-setlist
  selector: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: setValidators(address[])
  absent: true
  says: the contract has no setValidators function
  for:
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade2
  selector: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the contract has no upgradeToAndCall function
  for:
  - action
  - evidence-2
  - what
- id: no-public-mint
  selector: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: mint(address,uint256)
  absent: true
  says: the bytecode has no external mint function
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfea300256736dc102f63552303a5b0995b15f79e'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - evidence-3
- id: entrance-a
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: entranceHash(bytes32,address,uint256)(bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x272e810ad0861919f8d5f35f31e92f35dcc7563c'
  - 1000000000000000000
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: '0xbbd43cf9c28249261efbea21115aca742b4bceb832ecc698e46d5f4a05b15968'
  says: entranceHash for the test caller is 0xbbd43cf9...
  for:
  - what
- id: entrance-b
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: entranceHash(bytes32,address,uint256)(bytes32)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x272e810ad0861919f8d5f35f31e92f35dcc7563c'
  - 1000000000000000000
  from: '0x00000000000000000000000000000000000000aa'
  is: '0x0e1f2fc41a54f2251bf318ade8b303271c2156c91a3fb47e382ff5d12cdd2e5d'
  says: entranceHash for another caller differs, so the hash names the caller
  for:
  - what
- id: exit-junk
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: exit(bytes32,address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x272e810ad0861919f8d5f35f31e92f35dcc7563c'
  - 1000000000000000000
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  reverts_with: Validator verification failed
  says: a junk signature reverts Validator verification failed
  for:
  - what
- id: exit-wrong-caller
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: exit(bytes32,address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x272e810ad0861919f8d5f35f31e92f35dcc7563c'
  - 1000000000000000000
  - '0x26bee85cd58c34e76f1454516b644aca79c018a4de247f374907544be35a79e077f111a00847e2028a2155a3ca018081cbec7224d9767963c95d328478052df01c'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0xfea300256736dc102f63552303a5b0995b15f79e':
      stateDiff:
        '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b': '0x0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23'
  reverts_with: Validator verification failed
  says: a signature for one caller reverts from another, even with validators[0] set to it
  for:
  - what
- id: exit-good
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: exit(bytes32,address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x272e810ad0861919f8d5f35f31e92f35dcc7563c'
  - 1000000000000000000
  - '0x26bee85cd58c34e76f1454516b644aca79c018a4de247f374907544be35a79e077f111a00847e2028a2155a3ca018081cbec7224d9767963c95d328478052df01c'
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  override:
    '0xfea300256736dc102f63552303a5b0995b15f79e':
      stateDiff:
        '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b': '0x0000000000000000000000002c7536e3605d9c16a7a3d7b1898e529396a65c23'
  is: 0x
  says: with validators[0] set to the test key, its signature lets exit succeed
  for:
  - what
- id: exit-empty
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: exit(bytes32,address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x272e810ad0861919f8d5f35f31e92f35dcc7563c'
  - 1000000000000000000
  - 0x
  from: '0x2c7536e3605d9c16a7a3d7b1898e529396a65c23'
  reverts_with: Invalid number of signatures
  says: an empty signature reverts Invalid number of signatures
  for:
  - notes
- id: symbol
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: symbol()(string)
  is: bECH
  says: the token's symbol is bECH
  for:
  - what
- id: name
  call: '0xfea300256736dc102f63552303a5b0995b15f79e'
  fn: name()(string)
  is: Bridged Echelon
  says: the token's name is Bridged Echelon
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own code vouches, and still
    recovers a 7702 delegation
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fea30025, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: BridgedEchelon 0xfea30025 (verified, not a proxy): exit is public, recovers each signature
    with ecrecover, requires recovered == validators in order and full length, then mints bECH to msg.sender. addValidator
    only appends and no function removes, replaces or upgrades a validator. PQ-17 fixed-signer, INFORMATIONAL, impact
    liveness, unfixed: third-party: users submit the fixed validator''s signature and lose the mint if its account
    takes real code, the validator does not lose, and exit never calls it to vouch. Validator 0x9eb60d... has empty
    code and nonce 0 (presumed live); owner 0x301b6a... is a live EOA; contract holds 0 ETH. Refuter agreed with
    no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exit checks ecrecover against the fixed validators array; users submit the validator's signature and lose the mint; addValidator only appends and no setter or upgrade replaces it."
  claims: "86a8304e45a721c47fe926f9caca93476c1aa8e1828a880b4e1e82487fa88a63"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exit checks ecrecover against the fixed validators array; users submit the validator's signature and lose the mint; addValidator only appends and no setter or upgrade replaces it."
  claims: "86a8304e45a721c47fe926f9caca93476c1aa8e1828a880b4e1e82487fa88a63"
related: []
---

## What happens

Exit mints bECH to the caller on the validator's signature naming the caller. The validator is fixed; exit never calls it. Users submit its signature and cannot make it vouch. If the validator takes real code, exit reverts and users lose the mint; warming only saves gas. 7702 delegations still work.

## Evidence

- The [verified source](https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code) recovers each signature with ecrecover and requires the recovered addresses to equal the stored validators, in order and in full.
- [exit](https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code) mints bECH to the caller on that signature; [addValidator](https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e#code) only appends, and no function removes or replaces a validator.
- The [validator](https://etherscan.io/address/0x9eb60da03460c434466a8b8a33876e8661934676) has no code and nonce 0; the [owner](https://etherscan.io/address/0x301b6ae371273708aeefdf8f5778c09ca4b95c1e) is a live EOA and the [contract](https://etherscan.io/address/0xfea300256736dc102f63552303a5b0995b15f79e) holds no ETH.

## Reviewer notes

### Mechanism

BridgedEchelon (source lines 501-589) is Bridgeable: ERC20 with validators array (slot 4) and foreignContract (slot 5). exit (524-533) is public: it requires the txn hash unused (525), hashes keccak256(abi.encode(bytes4(0x8177cf3c), msg.sender, txnHash, _foreignContract, _amount)) with the signed-message prefix (12-20, 569-572), recovers one address per 65-byte signature in recoverAddresses (140-157) with ecrecover (155), and requires verifyValidators(recovered) (528). verifyValidators (539-547) requires recovered.length == validators.length and returns false unless validators[i] == recovered[i] for every i in order. exit then requires _foreignContract == foreignContract (529) and mints _amount to msg.sender (530). addValidator (511-513) is onlyOwner and only pushes; no function removes or replaces an entry, and adding one only adds a required signature. No proxy, no upgrade or ERC-1271 selector. At the block validators has length 1 and validators[0] is 0x9eb60da03460c434466a8b8a33876e8661934676 (empty code, nonce 0); owner is 0x301b6ae371273708aeefdf8f5778c09ca4b95c1e (empty code, nonce 100); foreignContract is 0x272e810ad0861919f8d5f35f31e92f35dcc7563c. Under EIP-8151 ecrecover returns nothing for real code, so exit reverts for every caller. exit never calls the validator and the user sends the call, so the validator cannot vouch; warming only saves gas. A 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode; verifyValidators compares the recovery directly (539-547).
- Ruled out: No setter or upgrade: addValidator only pushes (511-513); remove/set/update/setValidators and upgradeTo/upgradeToAndCall are absent; not a proxy.
- Ruled out: A direct path: enter only burns (519-522); exit is the only caller of the internal mint (530, 549-554); no external mint selector.
- Ruled out: A dead key: validators[0] 0x9eb60da03460c434466a8b8a33876e8661934676 has empty code, nonce 0 (presumed live); owner nonce 100.
- Ruled out: A closed path: no pause; foreignContract is set; any unused txnHash passes contains (525); the path is open.
- Ruled out: An empty recovery passing: junk and wrong-caller signatures revert Validator verification failed (call checks).
- Ruled out: Not a fixed gas amount or a later check: ecrecover is a plain call (155); exit verifies and mints in the same call (524-533); no replay; not PQ-14, PQ-15 or PQ-18.
- Ruled out: The signer sending the exit: entranceHash includes msg.sender (571); another caller's signature reverts; its own call mints to itself.
- Ruled out: A vouch: exit never calls the validator (524-533); users submit the signature and cannot make it vouch.
- Ruled out: Other copies: none; this address runs its own code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
