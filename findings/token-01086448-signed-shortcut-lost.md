---
id: token-01086448-signed-shortcut-lost
format: 2
title: MOOD holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01086448b54a67aff997160f143e0affe779a6ae'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0xe6322201ced0a4d6595968411285a39ccf9d5989#code
  proxy_of: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  copies: 25
  family: eb0e0b28b1dbe43f92a6349a5559182f
  upgradeable: 'yes'
  admin: '0x3bcb98c0cb45ab42f6599687d1f7f18aa26b1e94'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x01086448b54a67aff997160f143e0affe779a6ae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e6322201ced0a4d6595968411285a39ccf9d5989'
  says: the proxy's EIP-1967 implementation slot holds 0xe6322201ced0a4d6595968411285a39ccf9d5989, whose source
    the card cites
  for:
  - evidence-3
  - what
- id: dao-token
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/token/Token.sol
  line: 19
  has: /// @notice A DAO's ERC-721 governance token
  says: the verified source calls the contract a DAO's ERC-721 governance token
  for:
  - notes
- id: version
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/VersionedContract.sol
  line: 6
  has: return "1.1.0";
  says: the implementation reports contract version 1.1.0
  for:
  - notes
- id: repo
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/token/Token.sol
  line: 18
  has: /// @custom:repo github.com/ourzora/nouns-protocol
  says: the verified source names the repository ourzora/nouns-protocol as the code's origin (the code's author,
    not this token's team)
  for:
  - notes
- id: bysig-head
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 144
  - 151
  has: function delegateBySig( address _from, address _to, uint256 _deadline, uint8 _v, bytes32 _r, bytes32 _s )
    external {
  says: delegateBySig is external, open to any caller, and takes the holder, the delegate, a deadline and an ECDSA
    signature
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  line: 153
  has: if (block.timestamp > _deadline) revert EXPIRED_SIGNATURE();
  says: the first check on the signed path is the deadline the caller passes; it reads no stored state
  for:
  - what
- id: nonce-used
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  line: 162
  has: abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR(), keccak256(abi.encode(DELEGATION_TYPEHASH, _from, _to, nonces[_from]++,
    _deadline)))
  says: the digest is EIP-712 over the domain separator and the holder's own nonce, which the call uses up
  for:
  - what
- id: recover
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  line: 167
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: delegateBySig recovers the signer with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-is-holder
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  line: 170
  has: if (recoveredAddress == address(0) || recoveredAddress != _from) revert INVALID_SIGNATURE();
  says: the recovered address must be the holder named in the call, _from; an empty recovery reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: acts
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  line: 173
  has: _delegate(_from, _to);
  says: after the signature check the holder's delegate is set; nothing else stands between the check and the state
    change
  for:
  - evidence-1
  - what
- id: twin
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 133
  - 135
  has: function delegate(address _to) external { _delegate(msg.sender, _to); }
  says: delegate sets the caller's own delegate by a direct call, through the same _delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/token/ERC721Votes.sol
  lines:
  - 179
  - 193
  has: delegation[_from] = _to;
  says: _delegate stores the delegate and moves the holder's votes; it checks no flag
  for:
  - notes
- id: upgrade-auth
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/token/Token.sol
  lines:
  - 419
  - 425
  has: if (msg.sender != owner()) revert ONLY_OWNER();
  says: an upgrade is authorised only for the owner, and only to an implementation the manager has registered (line
    424)
  for:
  - notes
- id: upgrade-fn
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/proxy/UUPS.sol
  lines:
  - 47
  - 50
  has: function upgradeTo(address _newImpl) external onlyProxy {
  says: upgradeTo replaces the proxy's implementation after _authorizeUpgrade
  for:
  - notes
- id: init-calls
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/token/Token.sol
  lines:
  - 59
  - 76
  has: __ERC721_init(_name, _symbol);
  says: initialize sets up the reentrancy guard, the owner, the founders and the ERC-721 name and symbol; it does
    not call __EIP712_init
  for:
  - notes
- id: domain-fn
  source: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  file: src/lib/utils/EIP712.sol
  lines:
  - 63
  - 70
  has: return keccak256(abi.encode(DOMAIN_TYPEHASH, HASHED_NAME, HASHED_VERSION, block.chainid, address(this)));
  says: the domain separator is the cached one, or is built from the stored name and version hashes, the chain id
    and this address
  for:
  - notes
- id: no-1271
  bytecode: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  has: 0b135d3f
  absent: true
  says: the implementation's code does not hold the ERC-1271 selector in the shifted form newer compilers emit
  for:
  - evidence-1
  - what
- id: bysig-fn
  selector: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  fn: delegateBySig(address,address,uint256,uint8,bytes32,bytes32)
  says: the compiled implementation has delegateBySig (0xb20d7fa9)
  for:
  - what
- id: delegate-fn
  selector: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  fn: delegate(address)
  says: the compiled implementation has the direct delegate (0x5c19a95c)
  for:
  - action
  - evidence-2
- id: no-paused
  selector: '0xe6322201ced0a4d6595968411285a39ccf9d5989'
  fn: paused()
  absent: true
  says: 'the implementation has no paused() function: the token has no pause'
  for:
  - what
- id: supply
  call: '0x01086448b54a67aff997160f143e0affe779a6ae'
  fn: totalSupply()(uint256)
  is: 9
  says: the token has a supply at this address, so the proxy is set up and in use here
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x01086448b54a67aff997160f143e0affe779a6ae'
  fn: symbol()(string)
  is: MOOD
  says: the token's symbol at this address is MOOD
  for:
  - what
- id: owner
  call: '0x01086448b54a67aff997160f143e0affe779a6ae'
  fn: owner()(address)
  is: '0x3bcb98c0cb45ab42f6599687d1f7f18aa26b1e94'
  says: the proxy is initialized and its owner, the account that may upgrade it, is 0x3bcb98c0cb45ab42f6599687d1f7f18aa26b1e94
  for:
  - notes
- id: domain
  call: '0x01086448b54a67aff997160f143e0affe779a6ae'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x4e3bb10ac9460f6c8a0eef920252b00a6878a38cbf1c50a0eec0d90589ba0bc4'
  says: the call does not revert; the value is the domain typehash hashed with zero name and version hashes, chain
    id 1 and this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01086448, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy (named Token; its symbol() is MOOD) that runs an ERC-721 votes token at 0xe6322201. delegateBySig
    recovers the holder''s signature with ecrecover and requires the holder named in the call, with no ERC-1271
    path; delegate does the same act by a direct call. PQ-19, INFORMATIONAL (was LOW): a holder whose account takes
    real code loses only the signed delegation. Live at the block: no stored flag gates it; 9 tokens exist. The
    owner can change the code only by an upgrade. No team is named. No correction by the reader; the refuter agreed
    and noted that the EIP-712 domain was built with empty name and version, which the Reviewer notes state.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (ERC721Votes.sol 153-173) needs ecrecover == _from; delegate (133-135) is the direct twin; no flag on the path; proxy slot, owner and supply 9 show use here."
  claims: "413cc2167ab5dfebf98d349db94b36b98c77c248695891d3ab996ae3ea2bf71c"
related: []
---

## What happens

The MOOD token lets a holder delegate its votes by a direct call or by an ECDSA-signed message. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps it. The signed path is live: no stored flag gates it, only a deadline, a nonce and the signature. 9 tokens exist.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xe6322201ced0a4d6595968411285a39ccf9d5989#code) recovers the signer with ecrecover and requires it to be the holder named in the call; the code never asks that holder's account.
- [delegate](https://etherscan.io/address/0xe6322201ced0a4d6595968411285a39ccf9d5989#code) sets the caller's own delegate without a signature.
- [This address](https://etherscan.io/address/0x01086448b54a67aff997160f143e0affe779a6ae) is a proxy that runs this code, and 9 of its tokens exist.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation slot holds 0xe6322201ced0a4d6595968411285a39ccf9d5989 (Token, version 1.1.0 of ourzora/nouns-protocol). delegateBySig (src/lib/token/ERC721Votes.sol, lines 144-174) reverts after the caller's deadline (153), builds an EIP-712 digest with nonces[_from]++ (162), recovers it with ecrecover (167), requires the result to be non-zero and equal to _from (170) and calls _delegate(_from, _to) (173), which stores the delegate and moves the votes (179-193). No stored flag, window, cap or pause is on that path and it calls no other contract, so it is live at the block. delegate (133-135) calls _delegate(msg.sender, _to): the same act for the same holder by a direct call. The code has no isValidSignature call, so under EIP-8151 an account with real code cannot sign here; an EIP-7702 delegation still recovers. At the block DOMAIN_SEPARATOR() returns 0x4e3bb10ac9460f6c8a0eef920252b00a6878a38cbf1c50a0eec0d90589ba0bc4, the hash of the domain typehash with zero name and version hashes, chain id 1 and this address: initialize (src/token/Token.sol, 47-77) does not call __EIP712_init. The signed path accepts a signature over a digest built with that separator, and no other. The owner, 0x3bcb98c0cb45ab42f6599687d1f7f18aa26b1e94, can upgrade the token to an implementation its manager has registered (Token.sol, 419-425; src/lib/proxy/UUPS.sol, 47-50), which could change or remove the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: delegateBySig calls ecrecover alone, and the implementation's code holds none of 1626ba7e, 20c13b0b and 0b135d3f.
- Ruled out: a second signed function: ecrecover appears once in the source (ERC721Votes.sol, line 167), and the token has no permit.
- Ruled out: a pause, window, cap or flag on the signed path: lines 152-173 check the deadline, the nonce and the signature, and the code has no paused() selector.
- Ruled out: an unused implementation or copy: this address is the proxy holders call; its owner is set and totalSupply() is 9. The implementation is not this card's address.
- Ruled out: a path that cannot run because the EIP-712 name and version were never set: DOMAIN_SEPARATOR() does not revert and returns a value at the block, so a signature over it is accepted. The study's data hold no delegateBySig call here; no transaction is cited.
- Ruled out: a fixed gas amount or a failing real transaction beside this notice: the built-in ecrecover call fixes no gas, and no replay or recovery is recorded for this code.
- Ruled out: the other 24 addresses with this proxy code: each has its own state and was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
