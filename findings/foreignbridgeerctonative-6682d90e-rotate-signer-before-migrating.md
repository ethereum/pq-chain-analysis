---
id: foreignbridgeerctonative-6682d90e-rotate-signer-before-migrating
format: 2
title: Bridge never set up; validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the bridge has no validator set yet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6682d90e4d291056df976ec102e27d69210ef036'
  name: ForeignBridgeErcToNative
  code: verified
  code_url: https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set up the bridge with a validator contract whose validators can be replaced, and rotate a validator before
  its account takes real code.
evidence_level: source
checks:
- id: code
  code: '0x6682d90e4d291056df976ec102e27d69210ef036'
  is: contract
  bytes: 12701
  says: the address holds the 12,701-byte bridge code
  for:
  - notes
- id: uninit
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: isInitialized()(bool)
  is: false
  says: the bridge was never initialized
  for:
  - evidence-3
  - justification
  - what
- id: vc
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: validatorContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator contract is set
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - evidence-3
  - what
- id: token
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: erc20token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no bridge token is set
  for:
  - evidence-3
  - what
- id: deployed
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: deployedAtBlock()(uint256)
  is: 0
  says: 'initialize never ran: the deployment block is zero'
  for:
  - what
- id: req
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: requiredSignatures()(uint256)
  reverts: true
  says: requiredSignatures reverts on the zero validator contract
  for:
  - notes
- id: exec
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: executeSignatures(bytes,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - '0x0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the signed entry point reverts before any signature is checked
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6682d90e4d291056df976ec102e27d69210ef036'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: init-open
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: initialize(address,address,uint256,uint256,uint256[3],uint256[2],address,int256,address)(bool)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - 1
  - 1
  - - 1000000000000000000
    - 100000000000000000
    - 10000000000000000
  - - 1000000000000000000
    - 100000000000000000
  - '0x0000000000000000000000000000000000000001'
  - 0
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: anyone can call initialize with valid arguments and it succeeds
  for:
  - action
  - evidence-2
  - what
- id: no-uo
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: upgradeabilityOwner()(address)
  reverts: true
  says: the contract has no upgradeabilityOwner() function
  for:
  - evidence-2
  - what
- id: src-exec
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 934
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures checks signatures against the validator contract
  for:
  - evidence-1
  - what
- id: src-vc
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 88
  has: return IBridgeValidators(addressStorage[VALIDATOR_CONTRACT]);
  says: the validator contract address is read from storage
  for:
  - evidence-1
  - what
- id: src-ecdsa
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 227
  - 228
  has: address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));
  says: the signature is recovered with ecrecover and must be a listed validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-init-guard
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1222
  has: require(!isInitialized());
  says: initialize is guarded only by the one-shot initialized flag
  for:
  - evidence-2
  - what
- id: src-init-vc
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1225
  has: addressStorage[VALIDATOR_CONTRACT] = _validatorContract;
  says: initialize writes the validator contract address
  for:
  - action
  - evidence-2
  - what
- id: src-init-set
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 1233
  - 1235
  has: _setOwner(_owner); _setBridgeContractOnOtherSide(_bridgeOnOtherSide); setInitialize();
  says: initialize sets the owner and marks the bridge initialized
  for:
  - action
  - evidence-2
  - what
- id: src-relevant
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 383
  - 392
  has: '!address(this).call(abi.encodeWithSelector(UPGRADEABILITY_OWNER))'
  says: onlyRelevantSender passes when the address has no upgradeabilityOwner() function
  for:
  - action
  - evidence-2
  - what
- id: src-init-open
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1221
  has: ) external onlyRelevantSender returns (bool) {
  says: initialize is external and guarded only by onlyRelevantSender and the initialized flag
  for:
  - evidence-2
  - what
- id: src-pay
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1287
  has: return token.transfer(_recipient, amount);
  says: a release transfers the bridge token to the recipient
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6682d90e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ForeignBridgeErcToNative 0x6682d90e: executeSignatures checks ecrecover signatures against a validator
    contract''s listed validators; the bridge is uninitialized at the block (isInitialized false, validator contract,
    owner and token zero, 0 ETH) and anyone can initialize it with their own validator contract. INFORMATIONAL PQ-17
    migration notice: validators rotate before taking real code. Refuter agreed; no corrections.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: uninit bridge (isInitialized false; validatorContract, owner, token zero) and executeSignatures checks ecrecover vs isValidator; initialize open to anyone."
  claims: "7114ce08739788792311dc9c5fcc3a7f471d983942285f06cbf73ee9e6368032"
related: []
---

## What happens

This bridge is uninitialized: no validator contract, owner or token is set; it holds no ETH. Anyone can initialize it with their own validator contract. Releases need ecrecover signatures from listed validators; a validator with real code stops counting, a 7702 delegation still works.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#code) checks each signature with ecrecover and requires a listed validator.
- [initialize](https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#code) is callable by anyone while uninitialized and sets the validator contract and owner.
- [The bridge](https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#readContract) reports isInitialized false, and its validator contract, owner and token are zero.

## Reviewer notes

### Mechanism

The address runs ForeignBridgeErcToNative directly (no proxy). isInitialized() reads the INITIALIZED flag in eternal storage (lines 301-303) and is false; owner(), validatorContract() and erc20token() read zero (lines 400-402, 87-89, 978-980). initialize (lines 1211-1238) is external with onlyRelevantSender (lines 383-392), which passes when the address has no upgradeabilityOwner() function (the low-level call returns false) and require(!isInitialized()) (line 1222); it writes the validator contract (line 1225), sets the owner (line 1233) and marks the bridge initialized (line 1235), so any caller can set the bridge up once. executeSignatures (line 933) calls Message.hasEnoughValidSignatures (line 934): requiredSignatures() is read from the validator contract (lines 97-99), each signature is recovered with ecrecover (line 227) and require(_validatorContract.isValidator(recoveredAddress)) (line 228). Under EIP-8151 ecrecover returns nothing for an account with real code, so a listed validator whose account takes real code stops counting; an EIP-7702 delegation still recovers. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a live signed path at the block: isInitialized is false and validatorContract is zero, so requiredSignatures reverts and executeSignatures reverts before checking any signature.
- Ruled out: a proxy, clone or delegation running this code: the study's runs table has proxies_here 0, copies_direct 0, run_by_proxy 0, run_by_delegate 0 and run_by_7702 0 for this address; it holds no ETH and had 0 calls in the 90 days to the block.
- Ruled out: a direct path without a signature: executeSignatures is the release entry point and requires the validator signatures (line 934); relayTokens (lines 1298-1309) only takes the caller's tokens into the bridge.
- Ruled out: an ERC-1271 path for validators with code: Message.hasEnoughValidSignatures only compares the ecrecover result with isValidator (lines 227-228).
- Ruled out: a value at stake now: getEthBalance is 0 and erc20token is zero, so no bridge token is set to be released.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
