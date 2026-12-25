---
id: wingecosystem-ded592f5-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the verifier's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  name: WingEcosystem
  code: verified
  code_url: https://etherscan.io/address/0xded592f5b10ffe396aae18f0af39a5212403c7cf#code
  copies: 12
  family: fadfeead5236f4194006cb00f11b3449
  upgradeable: 'no'
  admin: '0xc754e5d9a2da20903ffd549c1a691b59a90ab3c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setVerifier before moving the verifier's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  file: contracts/standard/Contract.sol
  line: 157
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  file: contracts/standard/Contract.sol
  line: 149
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  file: contracts/standard/Contract.sol
  lines:
  - 183
  - 186
  has: verify(verifier, msg.sender, _amount, _message, _nonce, _signature)
  says: withdraw requires a signature of the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mark
  source: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  file: contracts/standard/Contract.sol
  lines:
  - 193
  - 198
  has: claimed[messageHash] = true;
  says: after the check withdraw only marks the hash claimed and emits Withdraw; no transfer follows
  for:
  - what
- id: set
  source: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  file: contracts/standard/Contract.sol
  lines:
  - 204
  - 206
  has: function setVerifier(address _verifier) external onlyOwner {
  says: the owner can replace the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fns
  source: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  file: contracts/standard/Contract.sol
  lines:
  - 200
  - 218
  has: function withdrawETH(uint256 _amount) external onlyOwner {
  says: owner functions pause, set verifier or token, and withdraw to the owner; none replaces code
  for:
  - upgradeable
- id: owner
  call: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: owner()(address)
  is: '0xc754e5d9a2da20903ffd549c1a691b59a90ab3c1'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: verifier()(address)
  is: '0xc754e5d9a2da20903ffd549c1a691b59a90ab3c1'
  says: the verifier is the same account as the owner
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xc754e5d9a2da20903ffd549c1a691b59a90ab3c1'
  is: empty
  says: the owner and verifier account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xc754e5d9a2da20903ffd549c1a691b59a90ab3c1'
  min: 1
  says: the owner and verifier account has sent transactions
  for:
  - action
- id: setok
  call: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: setVerifier(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xc754e5d9a2da20903ffd549c1a691b59a90ab3c1'
  is: ''
  says: a setVerifier call from the owner succeeds at the block
  for:
  - action
  - justification
  - what
- id: setno
  call: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: setVerifier(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: a setVerifier call from another address reverts
  for:
  - justification
- id: badsig
  call: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: withdraw(uint256,string,uint256,bytes)()
  args:
  - '1'
  - x
  - '1'
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: invalid signature
  says: withdraw is open and refuses a signature that does not recover the verifier
  for:
  - what
- id: paused
  call: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - evidence-2
  - what
- id: token
  call: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no deposit token is set
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
- id: impl
  storage: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admslot
  storage: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: beacon
  storage: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: meta
  bytecode: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  has: a26469706673582212203bf3e5419a3d44e4a1b36933607c27ae99176edf05a813198e1004bef4934b6f64736f6c63430008180033
  says: the 0xf4 byte the tool read as DELEGATECALL lies inside the compiler metadata hash at the end of the code
  for:
  - upgradeable
- id: noup1
  selector: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: noup2
  selector: '0xded592f5b10ffe396aae18f0af39a5212403c7cf'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ded592f5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WingEcosystem, a code copy of AccessControl 0x3918bfe2 (added for #3183): withdraw records a claim
    only when ecrecover returns the stored verifier, the live owner''s own key (no code, 17 transactions), who can
    replace it with setVerifier; claims are not paused, so the path is live. Upgradeable is no (the DELEGATECALL
    byte is in the metadata hash; EIP-1967 slots empty; no upgrade selectors). Migration notice, PQ-17, INFORMATIONAL.
    Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (Contract.sol:177-198) needs ecrecover to return the stored verifier, setVerifier (204-206) is onlyOwner (setok/setno), and paused=false plus badsig show the path is live"
  claims: "90104c11aeff71475135d2856b7e3f451fb230bfaa4c347b4fb3813990011c67"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw's ecrecover-to-verifier check, the owner's setVerifier and the nothing-held state are what the card says; its checks re-ran ok at the block."
  claims: "5a3db70c321173a1d9056b13e48c7ffd11a6b9c792febaa162f764d53e7bbc83"
related: []
---

## What happens

This contract records a payout claim only when its stored verifier signs it with ECDSA; a claim marks the message used and emits an event, and moves no tokens. Claims are open at the block. If the verifier's account takes real code, every claim is refused until the owner sets a new verifier.

## Evidence

- [withdraw](https://etherscan.io/address/0xded592f5b10ffe396aae18f0af39a5212403c7cf#code) accepts a claim only if ecrecover returns the stored verifier; the owner can replace it with setVerifier.
- At the [contract](https://etherscan.io/address/0xded592f5b10ffe396aae18f0af39a5212403c7cf) claims are not paused, no deposit token is set and it holds no ETH; owner and verifier are one account without code.

## Reviewer notes

### Mechanism

withdraw (lines 177-198) is whenNotPaused and calls verify with the stored verifier and msg.sender. verify (138-150) hashes to, amount, message and nonce, adds the Ethereum signed message prefix and compares recoverSigner's result with the verifier. recoverSigner (152-158) splits a 65-byte signature and calls ecrecover with all remaining gas. On a match withdraw marks the hash claimed and emits Withdraw; it transfers nothing. setVerifier (204-206) is onlyOwner. At the block owner and verifier are one account without code (nonce 17), paused is false, token is the zero address and the contract holds no ETH. A call to withdraw with a wrong signature reverts with invalid signature, so the signed path is live. A setVerifier call from the owner succeeds; from another address it reverts with the Ownable message. Under EIP-8151 a verifier with real code recovers nothing, so withdraw reverts until the owner sets another verifier; an EIP-7702 delegation still recovers. The owner check uses msg.sender, so the owner account can still call setVerifier after moving to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: verify compares only the ecrecover result (line 149) and the ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation, admin and beacon slots are zero, the only DELEGATECALL byte (0xf4) sits inside the compiler's metadata hash, upgradeTo and upgradeToAndCall selectors are absent, and the source's 19 public functions (lines 44-218) contain no code-replacing function.
- Ruled out: a direct path: no function marks a claim without the verifier's signature; owner functions only pause, set the verifier or token, transfer ownership, and withdraw tokens or ETH to the owner (lines 52-62, 200-218).
- Ruled out: a fixed gas amount or a break by itself: ecrecover is Solidity's builtin with all remaining gas (line 157).
- Ruled out: this address is not in review/data's copies or runs tables; it is a standalone deployment with its own owner and verifier, a copy of the code of AccessControl 0x3918bfe2 (its own card).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
