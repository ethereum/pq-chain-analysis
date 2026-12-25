---
id: compoundfeetransactionmanager-f3fddc6e-rotate-signer-before-migrating
format: 2
title: Marmo wallet signers lose mint and redeem once they move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the relayer sends and is paid the signed fee, so it calls that wallet first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  name: CompoundFeeTransactionManager
  code: verified
  code_url: https://etherscan.io/address/0xf3fddc6e077c0576c03d47932472aa90ad063ab1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x549b64bffc67d9334fd699889565102d624963a5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell Marmo wallet owners to replace the wallet's signer before that signer's account takes real code; the
  manager cannot change it.
evidence_level: source
checks:
- id: mint-sig
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  line: 270
  has: require(marmo.signer() == ECDSA.recover(hash, _signature), "Invalid signature");
  says: mint compares the recovered signature with the signer of the calling wallet
  for:
  - evidence-1
  - justification
  - what
- id: redeem-sig
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  line: 300
  has: require(marmo.signer() == ECDSA.recover(hash, _signature), "Invalid signature");
  says: redeem compares the recovered signature with the signer of the calling wallet
  for:
  - evidence-1
  - justification
  - what
- id: mint-relayer
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  line: 261
  has: require(tx.origin == relayer, "Invalid transaction origin");
  says: mint runs only in a transaction originated by the relayer
  for:
  - what
- id: redeem-relayer
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  line: 291
  has: require(tx.origin == relayer, "Invalid transaction origin");
  says: redeem runs only in a transaction originated by the relayer
  for:
  - what
- id: mint-move
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  lines:
  - 272
  - 280
  has: require(token.transferFrom(msg.sender, address(this), _value), "Pull token failed");
  says: mint pulls the wallet's tokens, mints cTokens and sends them to the wallet
  for:
  - what
- id: redeem-move
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  lines:
  - 302
  - 311
  has: require(cToken.transferFrom(msg.sender, address(this), _value), "Pull token failed");
  says: redeem pulls the wallet's cTokens, redeems them and sends the underlying to the wallet
  for:
  - what
- id: recover
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  line: 137
  has: return ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - justification
  - what
- id: marmo-signer
  source: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  file: Marmo.sol
  lines:
  - 58
  - 61
  has: function signer() public view returns (address _signer)
  says: the Marmo wallet returns the signer stored in its slot
  for:
  - evidence-2
- id: marmo-slot
  source: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  file: Marmo.sol
  lines:
  - 42
  - 43
  has: bytes32 private constant SIGNER_SLOT = keccak256("marmo.wallet.signer");
  says: the signer lives in one storage slot
  for:
  - evidence-2
- id: marmo-init
  source: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  file: Marmo.sol
  lines:
  - 49
  - 55
  has: require(signer == address(0), "Signer already defined");
  says: init writes the signer slot only while it is zero
  for:
  - evidence-2
  - justification
- id: marmo-relay
  source: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  file: Marmo.sol
  lines:
  - 118
  - 126
  has: _implementation.delegatecall(abi.encode(id, _data));
  says: the wallet delegatecalls an implementation chosen by the caller, which can write its storage
  for:
  - action
  - evidence-2
  - justification
- id: marmo-relay-sig
  source: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  file: Marmo.sol
  line: 118
  has: require(_signer == msg.sender || _signer == SigUtils.ecrecover2(id, _signature), "Invalid signature");
  says: the wallet's relay also checks the signer's ECDSA signature
  for:
  - action
  - evidence-2
- id: marmo-ecrecover
  source: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  file: Marmo.sol
  lines:
  - 23
  - 28
  has: return ecrecover(
  says: the wallet's own check uses the ecrecover precompile
  for:
  - notes
- id: setrelayer
  source: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  file: CompoundFeeTransactionManager.sol
  lines:
  - 316
  - 320
  has: function setRelayer(address _newRelayer) onlyOwner external
  says: the manager's only setter changes the relayer, not the wallet signer
  for:
  - action
- id: no-1271
  bytecode: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  has: 1626ba7e
  absent: true
  says: the manager has no ERC-1271 selector
  for:
  - notes
- id: no-1271-marmo
  bytecode: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  has: 1626ba7e
  absent: true
  says: the Marmo wallet has no ERC-1271 selector
  for:
  - notes
- id: wallet1-signer
  call: '0x0bf39ae944afec83e9a1a02505665e13c38f70f0'
  fn: signer()(address)
  is: '0x87D3c095F0551649B7c0dB37CA8912511a9042AD'
  says: the first Marmo wallet reports signer 0x87D3c095
  for:
  - notes
- id: wallet1-slot
  storage: '0x0bf39ae944afec83e9a1a02505665e13c38f70f0'
  slot: '0xe0e7b18766139970beb355f61e042e14531606c39973840714bf8b502bbb96c9'
  is: '0x00000000000000000000000087d3c095f0551649b7c0db37ca8912511a9042ad'
  says: the first wallet's signer slot holds 0x87D3c095
  for:
  - notes
- id: wallet1-proxy
  bytecode: '0x0bf39ae944afec83e9a1a02505665e13c38f70f0'
  has: 4583863934721f05cc845d19dd0e40eef1f94964
  says: the wallet's proxy points at the verified Marmo source
  for:
  - notes
- id: wallet2-signer
  call: '0x776fc9ed26125e0441fbf501db2d2998ede14964'
  fn: signer()(address)
  is: '0xbCC3D84fc906DaaDEe95B694bCE27bf692011280'
  says: the second Marmo wallet reports signer 0xbCC3D84f
  for:
  - notes
- id: signer1-eoa
  code: '0x87d3c095f0551649b7c0db37ca8912511a9042ad'
  is: empty
  says: the first signer's account has no code at the block
  for:
  - notes
- id: signer1-nonce
  nonce: '0x87d3c095f0551649b7c0db37ca8912511a9042ad'
  is: 4
  says: the first signer has sent transactions, so its key is live
  for:
  - notes
- id: signer2-eoa
  code: '0xbcc3d84fc906daadee95b694bce27bf692011280'
  is: empty
  says: the second signer's account has no code at the block
  for:
  - notes
- id: relayer
  call: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  fn: relayer()(address)
  is: '0x8a687ba454cA489ee95821CDd9D45D5BC8a6fE97'
  says: the relayer at the block
  for:
  - notes
- id: relayer-eoa
  code: '0x8a687ba454ca489ee95821cdd9d45d5bc8a6fe97'
  is: empty
  says: the relayer is an account without code
  for:
  - notes
- id: relayer-nonce
  nonce: '0x8a687ba454ca489ee95821cdd9d45d5bc8a6fe97'
  min: 1
  says: the relayer has sent transactions, so its key is live
  for:
  - notes
- id: owner
  call: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  fn: owner()(address)
  is: '0x549b64bffc67d9334fd699889565102d624963a5'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x549b64bffc67d9334fd699889565102d624963a5'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x549b64bffc67d9334fd699889565102d624963a5'
  min: 1
  says: the owner has sent transactions, so its key is live
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  is: 0
  says: the manager holds no ETH at the block
  for:
  - notes
- id: token-bal
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  is: 0
  says: the manager holds no DAI at the block
  for:
  - notes
- id: ctoken-bal
  call: '0xf5dce57282a584d2746faf1593d3121fcac444dc'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  is: 0
  says: the manager holds no cDAI at the block
  for:
  - notes
- id: marmo-code
  code: '0x4583863934721f05cc845d19dd0e40eef1f94964'
  is: contract
  says: the Marmo source contract has code at the block
  for:
  - notes
- id: mint-event
  logs: '0xf3fddc6e077c0576c03d47932472aa90ad063ab1'
  topic: '0x0f6798a560793a54c3bcfe86a93cde1e73087d944c0ea20544137d4121396885'
  from: 8728926
  to: 8728926
  count: 1
  has: '0x0000000000000000000000000bf39ae944afec83e9a1a02505665e13c38f70f0'
  says: the manager emitted a Mint event for the first wallet in block 8,728,926
  for:
  - evidence-3
- id: mint-tx
  tx: '0x844e81ea1a059da855238a07af258ba07a33cafb2077fc31ad25eff090debe6b'
  to: '0xe466694ca99232a4d3e97560e787ff4faf04106e'
  ok: true
  says: the transaction that emitted that Mint event succeeded
  for:
  - evidence-3
- id: "pays"
  source: "0xf3fddc6e077c0576c03d47932472aa90ad063ab1"
  file: "CompoundFeeTransactionManager.sol"
  line: 272
  has: "require(token.transferFrom(msg.sender, relayer, _fee), \"the transferFrom method to relayer failed\");"
  says: "the signed fee goes to the relayer, which must send the transaction"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3fddc6e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: no-vouch: CompoundFeeTransactionManager''s
    mint and redeem require tx.origin == relayer, read the calling Marmo wallet''s signer and compare it with the
    recovered ECDSA signature; the relayer sends the call and the manager never calls the signer; the signer can
    rotate the wallet''s signer through the wallet''s relay first. Author and refuter agree; no reader correction.
    Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: mint and redeem require tx.origin == relayer, read the calling Marmo wallet's signer and compare it with the recovered ECDSA signature; the relayer sends the call and the manager never calls the signer, so unfixed no-vouch fits; the signer can rotate the wallet's signer through the wallet's relay before migrating; no other card covers this contract."
  claims: "2a267bf85ff2061d340f97217bacc27f00edce5ca6608ff6bc3c6775e19b9a86"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends the call and is paid the signed fee, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The relayer sends the call and is paid the signed fee, so by the sender ruling it can call the signer's wallet first: covered."
  claims: "e34eeabdb4af5eb515644096d4039b9d42a7db050f3696a692c2351207427437"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint-relayer and pays show the relayer must send the transaction and is paid the signed fee, so it loses by a failure: covered"
  claims: "e34eeabdb4af5eb515644096d4039b9d42a7db050f3696a692c2351207427437"
related: []
---

## What happens

Mint and redeem move a Marmo wallet's tokens through Compound when ECDSA recovers that wallet's signer. The relayer sends the call and is paid the signed fee, so it loses if the signature fails and can call the signer's wallet first, which vouches.

## Evidence

- [manager source](https://etherscan.io/address/0xf3fddc6e077c0576c03d47932472aa90ad063ab1#code): mint and redeem recover the signature and require it to equal the calling wallet's signer (lines 270, 300).
- [Marmo.sol](https://etherscan.io/address/0x4583863934721f05cc845d19dd0e40eef1f94964#code): the wallet stores its signer in one slot (lines 43-61) and its relay delegatecalls any implementation the signer signs for (lines 118-126).
- [transaction](https://etherscan.io/tx/0x844e81ea1a059da855238a07af258ba07a33cafb2077fc31ad25eff090debe6b): the manager emitted Mint for Marmo wallet 0x0bf39ae9… at block 8,728,926 and the transaction succeeded.

## Reviewer notes

### Mechanism

CompoundFeeTransactionManager.mint (lines 256-284) and redeem (lines 286-314) require tx.origin == relayer (lines 261, 291), read Marmo(msg.sender) (lines 262, 292), build hash = keccak256(abi.encodePacked(msg.sender, _value, _fee)) (lines 263-269, 293-299) and require marmo.signer() == ECDSA.recover(hash, _signature) (lines 270, 300). ECDSA.recover returns ecrecover(hash, v, r, s) (line 137), the precompile EIP-8151 makes return nothing when the recovered account has real code. The calling wallet is a minimal proxy (0x0bf39ae9…, 0x776fc9ed…) to the verified Marmo source 0x45838639… (Marmo.sol): signer() reads SIGNER_SLOT = keccak256("marmo.wallet.signer") (lines 43, 58-61); init writes it once (lines 49-55); relay checks the signer's ECDSA signature (line 118) and delegatecalls an arbitrary _implementation (line 126), which can overwrite the slot, so the signer can rotate before migrating. The manager holds no ETH, DAI or cDAI at the block; its owner and relayer are live EOAs. The relayer sends the call and is paid the signed fee, so it loses by a failure and can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither the manager nor the Marmo source has the isValidSignature selector 0x1626ba7e; both compare the recovered address with the stored signer.
- Ruled out: key state: both wallets that called the manager report a nonzero signer with no code at the block (0x87D3c095…, 0xbCC3D84f…); all 14 event senders' signers are nonzero.
- Ruled out: a direct path without the signature: mint and redeem are the manager's only functions and both require the signature; setRelayer (lines 316-320) only changes the relayer and is onlyOwner.
- Ruled out: a signature rechecked later: mint and redeem check the signature in the same call that moves the tokens, not after another party acted.
- Ruled out: another contract checking the signature: the comparison is in the manager's own code (lines 270, 300); the calling wallet's relay checks the same signer too (Marmo.sol line 118).
- Ruled out: not a proxy: EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, no delegatecall or upgrade selector; verified source is the running code.
- Ruled out: no replay: the dossier lists none for this address.
- Ruled out: an explorer query shows 60 Mint/Redeem events, the last at block 8,933,171 (2019-11-21), so the manager is dormant; its owner (nonce 56) and relayer (nonce 1,261) are live EOAs, so it can still be called. It holds no ETH, DAI or cDAI at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
