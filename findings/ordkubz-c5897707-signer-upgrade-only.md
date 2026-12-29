---
id: ordkubz-c5897707-signer-upgrade-only
format: 2
title: 'Bridged OrdKubz tokens lock if the withdrawal signer takes real code'
status: confirmed
severity: HIGH
justification: 'If the signer takes real code, a holder can''t withdraw a bridged token or make it vouch; only an owner''s upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  name: OrdKubz
  code: verified
  code_url: https://etherscan.io/address/0xcb31597502d65b05cc5d65dc151a0b95851eabfd#code
  proxy_of: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  copies: 2
  family: 1d7029ca8d1e735fe03da8518108b5dc
  upgradeable: 'yes'
  admin: '0xf025a72ed25c5d24a0179c93a75ca74a9fa5744c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 302
impact: funds-locked
unfixed: third-party
action: Upgrade to a new withdrawal signer before the current signer's account takes real code.
evidence_level: source
checks:
- id: actor
  code: '0x759c5f293edc487aa02186f0099864ebc53191c1'
  is: empty
  says: "the proxy admin's owner is a plain key"
  for: [justification, action, notes]
- id: recover
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: contracts/OrdKubz.sol
  lines:
  - 299
  - 304
  has: ECDSA.recover(
  says: the withdrawal signature is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: contracts/OrdKubz.sol
  line: 304
  has: ) == signer,
  says: the recovered address must equal the signer the contract stores
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: contracts/OrdKubz.sol
  lines:
  - 333
  - 351
  has: checkValidity(signature, action);
  says: withdraw checks the signature before it transfers a token the contract holds
  for:
  - what
- id: release
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: contracts/OrdKubz.sol
  line: 348
  has: super.transferFrom(address(this), msg.sender, tokenId);
  says: the released token goes from the contract to the caller
  for:
  - whose
- id: deposit
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: contracts/OrdKubz.sol
  lines:
  - 325
  - 331
  has: super.transferFrom(msg.sender, address(this), tokenId);
  says: a user's token is deposited into the contract
  for:
  - whose
- id: init-only
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: contracts/OrdKubz.sol
  line: 82
  has: signer = signerAddress;
  says: the key is written in initialize
  for:
  - evidence-2
  - justification
- id: init-reverts
  call: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  fn: initialize(string,address)
  args:
  - x
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize has already run and cannot set the key again
  for:
  - evidence-2
- id: no-setter
  selector: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  fn: setSigner(address)
  absent: true
  says: the runtime has no setSigner(address) function
  for:
  - justification
- id: no-1271
  bytecode: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: signer
  call: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  fn: signer()(address)
  is: '0xABCDdc2312d1B91b0b1Ee811b922b2E80798B7C2'
  says: the signer the proxy stores at the block
  for:
  - evidence-2
- id: signer-code
  code: '0xabcddc2312d1b91b0b1ee811b922b2e80798b7c2'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xabcddc2312d1b91b0b1ee811b922b2e80798b7c2'
  is: 0
  says: 'the signer has never sent a transaction: it is an off-chain signing key'
  for:
  - notes
- id: admin-slot
  storage: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xf025a72ed25c5d24a0179c93a75ca74a9fa5744c'
  says: the proxy's admin is the ProxyAdmin contract
  for:
  - action
  - evidence-3
  - justification
  - what
- id: impl-slot
  storage: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  says: the code behind the proxy at the block
  for:
  - what
- id: admin-code
  code: '0xf025a72ed25c5d24a0179c93a75ca74a9fa5744c'
  is: contract
  says: the admin is a contract, not an account
  for:
  - evidence-3
- id: admin-owner
  call: '0xf025a72ed25c5d24a0179c93a75ca74a9fa5744c'
  fn: owner()(address)
  is: '0x759c5F293EdC487aA02186f0099864Ebc53191C1'
  says: the ProxyAdmin's owner at the block
  for:
  - action
  - evidence-3
- id: admin-owner-live
  nonce: '0x759c5f293edc487aa02186f0099864ebc53191c1'
  min: 1
  says: the admin's owner has sent transactions, so it can act
  for:
  - action
  - evidence-3
- id: upgrade-only
  source: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: only the admin's owner can install a new implementation
  for:
  - action
  - evidence-3
- id: canbridge
  call: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  fn: canBridge()(bool)
  is: false
  says: bridging deposits are closed at the block
  for:
  - what
- id: canbridge-setter
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: contracts/OrdKubz.sol
  lines:
  - 85
  - 87
  has: function setCanBridge(bool b) external onlyOwner {
  says: the contract's owner can reopen deposits
  for:
  - what
- id: balance
  call: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  is: 0
  says: the contract owns none of its tokens at the block
  for:
  - what
- id: owner-live
  nonce: '0x6c8ee01f1f8b62e987b3d18f6f28b22a0ada755f'
  min: 1
  says: the contract's owner has sent transactions, so it can act
  for:
  - what
- id: gas-all
  source: '0xcb31597502d65b05cc5d65dc151a0b95851eabfd'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the builtin ecrecover, which forwards all gas
  for:
  - notes
- id: supply
  call: '0xc589770757cd0d372c54568bf7e5e1d56b958015'
  fn: totalSupply()(uint256)
  is: 10000
  says: the collection is fully minted at the block
  for:
  - notes
- id: owner
  call: "0xc589770757cd0d372c54568bf7e5e1d56b958015"
  fn: "owner()(address)"
  is: "0x6c8ee01f1f8b62e987b3d18f6f28b22a0ada755f"
  says: "the contract's own owner"
  for: [notes]
- id: owner-code
  code: "0x6c8ee01f1f8b62e987b3d18f6f28b22a0ada755f"
  is: empty
  says: "the contract's owner is a plain account"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5897707, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OrdKubz, an upgradeable proxy at 0xc5897707 of implementation 0xcb315975: withdraw compares ECDSA.recover
    with a stored signer that only the already-spent initialize ever writes, and the implementation has no setSigner,
    setSignerAddress, changeSigner, updateSigner, upgradeTo or proxiableUUID, so the key can only be replaced by
    a ProxyAdmin upgrade. The admin is ProxyAdmin 0xf025a72e, whose onlyOwner upgrade is held by EOA 0x759c5F29
    (nonce 1,780), not by the contract owner 0x6C8Ee01F (EOA, nonce 2,429); a call from any other address reverts
    Ownable. Dormant, not closed: canBridge is false and the contract owns none of its 10,000 tokens at the block,
    but setCanBridge is onlyOwner and can reopen deposits. The row''s rotate-signer issue does not apply and the
    card is filed as signer-upgrade-only; the refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers the signature with ECDSA and compares it with a signer only the spent initialize writes, and the implementation carries no setter, so only a ProxyAdmin upgrade can replace the key."
  claims: "d67ba95040c41e64eadddb6c48948781bec99ea42081c77fb7c5f128055f30b1"
- who: "skylenet:T-01a2bf16-75a5-750a-9101-17ab179dd4f3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match: signer 0xABCD\u2026B7C2 plain/no code, initialize already run/no setSigner/no ERC-1271, ProxyAdmin owner 0x759c plain key nonce 1780 can upgrade, canBridge false/balance 0 (dormant, owner can reopen)."
  claims: "9fb9636f2d8ae492e4bac0af5384201aa95aa96172b7b092b80b94385621116e"
related: []
---

## What happens

OrdKubz returns a token bridged into it only through withdraw, which needs an ECDSA signature of one stored signer. If that signer's account takes real code, holders can't get such tokens back until the proxy's admin upgrades, and can't make it vouch. Bridging is closed, and it holds none today.

## Evidence

- [OrdKubz](https://etherscan.io/address/0xcb31597502d65b05cc5d65dc151a0b95851eabfd#code) recovers the withdrawal signature with ECDSA and requires the result to equal the signer it stores.
- The stored signer is [0xABCDdc23…B7C2](https://etherscan.io/address/0xABCDdc2312d1B91b0b1Ee811b922b2E80798B7C2), an account with no code; only initialize writes the key and it has already run.
- [ProxyAdmin](https://etherscan.io/address/0xf025a72ed25c5d24a0179c93a75ca74a9fa5744c#code) holds this proxy and upgrades only on its owner's call; the owner is an account that has sent transactions.

## Reviewer notes

### Mechanism

withdraw (OrdKubz.sol 333-351) builds the string 'ord-kubz-withdraw_<tokenId>_<nonce>' and calls checkValidity (294-308), which recovers with OpenZeppelin ECDSA over toEthSignedMessageHash(keccak256(msg.sender, action)) and requires the result == signer; there is no ERC-1271 branch. signer is a storage variable (line 31) written only in initialize (line 82); the proxy's initialize reverts as already initialized and the runtime has no setSigner or updateSigner selector, so only a code upgrade replaces it. The EIP-1967 admin slot names ProxyAdmin 0xf025a72e, whose upgrade() is onlyOwner (ProxyAdmin.sol line 62); that owner 0x759c5F29 is an account without code. ECDSA.recover calls the builtin ecrecover (ECDSA.sol line 169), which forwards all gas, so no amount is fixed. canBridge is false and balanceOf(this) is 0, so nothing waits; the contract's owner 0x6C8Ee01F (an account without code) can reopen deposits with setCanBridge. An EIP-7702 delegation at the signer still recovers; only real code breaks it. withdraw pays its sender, who brings the signature. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH: others' funds would lock for good, and an upgrade by the proxy admin's live owner prevents it. No token waits at the block, but the owner can reopen deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: ECDSA.recover calls the builtin ecrecover (ECDSA.sol line 169), which forwards all remaining gas, so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with real code: checkValidity compares the ECDSA result directly and the runtime holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a setter for the key: the 488-line verified source writes signer only in initialize (line 82), setSigner(address) is absent from the runtime, and initialize reverts as already run.
- Ruled out: the key unset or already code: signer() is 0xABCDdc2312d1B91b0b1Ee811b922b2E80798B7C2, an account with no code and nonce 0, an off-chain signing key.
- Ruled out: a withdrawal waiting today: canBridge is false and the contract owns none of its tokens at the block, so the signed withdrawal has nothing to release; the owner can reopen deposits, so the path is dormant, not closed.
- Ruled out: a replay: the dossier lists no replay of a withdrawal for this code, so the evidence is the source.
- Ruled out: the copy: one other address runs the same code; this card reads this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the contract's owner is now read (#6034).
