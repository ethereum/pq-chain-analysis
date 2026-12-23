---
id: atari50-9231f133-rotate-signer-before-migrating
format: 2
title: ATARI50 allowlist mints fail if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  name: ATARI50
  code: verified
  code_url: https://etherscan.io/address/0x9231f13343f871b051fa5002e8c04beed91b4f62#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 95
impact: liveness
action: Call setSigner with a new allowlist key before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  lines:
  - 2270
  - 2272
  has: function _verifySignature(address _signer, bytes32 _hash, bytes memory _signature) private pure returns(bool)
    { return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature); }
  says: a voucher is recovered with ECDSA and compared with the signer passed in
  for:
  - evidence-1
  - what
- id: voucher
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 2231
  has: require(_verifySignature(signer, hash, _voucher), "Invalid voucher");
  says: an allowlist mint checks the voucher against the stored signer
  for:
  - evidence-1
  - what
- id: decl
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 2195
  has: address private signer = 0xD48D5F6450D7e1cB5F7E73E678cCc3f5B9b3E01C;
  says: the signer is one address kept in storage
  for:
  - what
- id: setter
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  lines:
  - 2275
  - 2277
  has: function setSigner(address _signer) external onlyOwner { signer = _signer; }
  says: setSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 364
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the owner check setSigner carries
  for:
  - action
  - evidence-2
  - evidence-3
- id: signerslot
  storage: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  slot: '0x10'
  is: '0x000000000000000000000000d48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
  says: the signer kept in storage at the block is 0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c
  for:
  - evidence-2
  - what
  - whose
- id: owner
  call: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: owner()(address)
  is: '0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
  says: the owner at the block is 0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
  - whose
- id: ownerempty
  code: '0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c'
  is: 70
  says: the owner's account has sent 70 transactions by the block, so its key is live
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: sigslot
  call: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: mintAllowlist(address,bytes,uint256)()
  args:
  - '0x4d2af34c80529aaa917e3206e7c8198697de97c9'
  - '0xc939d2951c6264f1b6b4327b54727f3e9fdc9835ad1e31d80db2b58434c8d6a0023a8aec6f4199b7d8a9276cad96b3c83202a30f07618a14e847cf99e88ae03b1c'
  - 1
  from: '0x4d2af34c80529aaa917e3206e7c8198697de97c9'
  override:
    '0x9231f13343f871b051fa5002e8c04beed91b4f62':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x000000000000000000000000000000000000000000000000000000000000000f': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000010': '0x0000000000000000000000004d2af34c80529aaa917e3206e7c8198697de97c9'
        '0x0000000000000000000000000000000000000000000000000000000000000012': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with slot 0x10 set to a key we hold, that key's voucher mints, so the voucher is checked against slot 0x10
  for:
  - evidence-2
  - what
- id: phase
  call: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: isAllowlistActive()(bool)
  is: false
  says: the allowlist phase is off at the block
  for:
  - what
- id: supply
  call: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: totalSupply()(uint256)
  is: '2600'
  says: 2,600 tokens exist at the block
  for:
  - what
- id: maxsupply
  call: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: MAX_SUPPLY()(uint256)
  is: '2600'
  says: the supply cap is 2,600
  for:
  - what
- id: capguard
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 2222
  has: require(ts + _tokenAmount <= MAX_SUPPLY, "Purchase would exceed max tokens in the  allowlist");
  says: an allowlist mint needs room under the supply cap
  for:
  - what
- id: burnoff
  call: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: isBurnActive()(bool)
  is: false
  says: burning is off at the block
  for:
  - what
- id: burndep
  call: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: burnDependent()(bool)
  is: false
  says: a burn is not restricted to an outside contract at the block
  for:
  - what
- id: reopen
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  lines:
  - 2285
  - 2287
  has: function setAllowlist(bool _status) external onlyOwner { isAllowlistActive = _status; }
  says: the owner can turn the allowlist phase back on
  for:
  - evidence-3
  - what
- id: burnset
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  lines:
  - 2295
  - 2297
  has: function setBurn(bool _status) external onlyOwner { isBurnActive = _status; }
  says: the owner can turn burning on
  for:
  - evidence-3
  - what
- id: burnswitch
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 2259
  has: require(isBurnActive);
  says: a burn needs the owner's switch on
  for:
  - what
- id: burnown
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 2264
  has: require(ownerOf(token) == msg.sender);
  says: a holder can burn only its own token
  for:
  - what
- id: burncounter
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 1984
  has: _burnCounter++;
  says: a burn raises the burn counter
  for:
  - what
- id: total
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 1419
  has: return _currentIndex - _burnCounter - _startTokenId();
  says: totalSupply falls as the burn counter rises
  for:
  - what
- id: invalid
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 93
  has: 'revert("ECDSA: invalid signature");'
  says: a recovery with no address reverts inside the library, before the voucher check
  for:
  - what
- id: zero
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  lines:
  - 236
  - 237
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: ecrecover
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 235
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover builtin, which forwards all gas
  for:
  - notes
- id: mintpublic
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  lines:
  - 2238
  - 2247
  has: function mintPublic(uint256 _tokenAmount) external payable nonReentrant {
  says: the public phase needs no voucher and is a separate path
  for:
  - notes
- id: reserve
  source: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  file: ATARI50.sol
  line: 2251
  has: function reserve(address addr, uint256 _tokenAmount) public onlyOwner {
  says: the owner can mint without a voucher only through reserve
  for:
  - notes
- id: proxy
  code: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  is: contract
  bytes: 21205
  says: the address runs its own 21,205 bytes of code, not a proxy
  for:
  - notes
- id: no1271
  bytecode: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature entry point
  for:
  - evidence-1
- id: nogetter
  selector: '0x9231f13343f871b051fa5002e8c04beed91b4f62'
  fn: signer()
  absent: true
  says: the signer has no public getter, so it was read from storage slot 0x10
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9231f133, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ATARI50 checks each allowlist voucher against one stored signer, which setSigner (onlyOwner,
    owner a live EOA with nonce 70) replaces, so the key holder rotates before its account takes real code. Re-rated
    LOW to INFORMATIONAL (migration notice, PQ-17). Dormant, not closed: the phase is off and 2,600 of 2,600 are
    minted, but setAllowlist and setBurn are onlyOwner and a burn frees room. The signer is the owner''s own account
    (slot 0x10 = owner()), proved with an override call. Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSigner writes slot 0x10, the key the voucher mint compares (owner live, nonce 70); phase off and cap full but setAllowlist/setBurn reopen; no 1271, no second signed path"
  claims: "8dde9028787d311374895f74f402f8abe932cb9e12290e37eb83361d32c500e2"
related: []
---

## What happens

Allowlist mints need a stored signer's voucher. The allowlist is off and 2,600 tokens are minted; the owner can reopen it and enable burning, and a burn frees room, so it is dormant. If the signer's account takes real code, mints revert until a new signer is set; an EIP-7702 delegation still works.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0x9231f13343f871b051fa5002e8c04beed91b4f62#code) checks the voucher with ECDSA.recover against the stored signer and never asks that account.
- The [owner](https://etherscan.io/address/0xd48d5f6450d7e1cb5f7e73e678ccc3f5b9b3e01c) is the stored signer, an account with no code at the block, and can call setSigner.
- The [source](https://etherscan.io/address/0x9231f13343f871b051fa5002e8c04beed91b4f62#code) makes setAllowlist and setBurn owner-only, so the off phase can be reopened.

## Reviewer notes

### Mechanism

mintAllowlist (ATARI50.sol, lines 2218-2235) requires the allowlist phase, a mint within maxMintPerWallet, room under MAX_SUPPLY, the price, msg.sender == _address and msg.sender == tx.origin, then requires _verifySignature(signer, hash, _voucher), hash being keccak256(abi.encodePacked(_address)); _verifySignature (2270-2272) returns _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature). signer is one stored address (2195), written only by setSigner (2275-2277, onlyOwner). At the block owner() is 0xD48D5F6450D7e1cB5F7E73E678cCc3f5B9b3E01C, an account with no code, and slot 0x10 holds the same address: the signer is the owner's own key. The library calls the ecrecover builtin (235) with all gas; under EIP-8151 the precompile returns nothing for an account with real code, tryRecover turns that into InvalidSignature (236-237) and recover reverts "ECDSA: invalid signature" (93), so allowlist mints fail until setSigner installs a key whose account has no real code. At the block the phase is off, totalSupply is 2,600 and the cap is 2,600, burning is off and burnDependent is false; setAllowlist (2285-2287) and setBurn (2295-2297) are onlyOwner and burnToken (2258-2266) burns a holder's own token, which raises the burn counter and lowers totalSupply (1419, 1984), so the path is dormant, not closed. mintPublic (2238-2248) needs no voucher; reserve (2251) is onlyOwner; _verifySignature has no other caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not affected as a closed path: the phase and burning are owner switches (setAllowlist, setBurn), burning lowers totalSupply, and the owner is a live account with no code, so the mint can be reopened; the card states the dormancy.
- Ruled out: No ERC-1271 path for a signer with real code: the contract has no isValidSignature and _verifySignature compares ECDSA.recover with the stored address.
- Ruled out: No second signed path: _verifySignature is private and mintAllowlist is its only caller; mintPublic needs no voucher and reserve is onlyOwner, so neither restores the allowlist mint.
- Ruled out: The signer is not a third party's key: storage slot 0x10 and owner() are the same address at the block, and that account has no code and has sent 70 transactions.
- Ruled out: Not a fixed-gas finding: the library calls the ecrecover builtin with all gas (235); the code gives the precompile no stipend.
- Ruled out: Not a proxy and not a delegation: the address holds its own 21,205 bytes of code, and the state was read here.
- Ruled out: The study's family has this address alone; other addresses that run this code are not judged here.
- Ruled out: The failure is a revert, not a false return: _verifySignature calls recover, not tryRecover, and recover throws on InvalidSignature (93).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
