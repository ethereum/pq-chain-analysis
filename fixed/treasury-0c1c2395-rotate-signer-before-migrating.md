---
id: treasury-0c1c2395-rotate-signer-before-migrating
format: 2
title: Claim verifier must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the verifier's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  name: Treasury
  code: verified
  code_url: https://etherscan.io/address/0x0c1c2395e7063e84b781dd54835e7e8ade7bce27#code
  copies: 12
  family: fadfeead5236f4194006cb00f11b3449
  upgradeable: 'no'
  admin: '0x603f3f69e8407760073094bd3aa8b2d52576558d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setVerifier before moving the verifier's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  file: contracts/standard/Contract.sol
  line: 157
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  file: contracts/standard/Contract.sol
  line: 149
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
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
  source: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  file: contracts/standard/Contract.sol
  lines:
  - 193
  - 198
  has: claimed[messageHash] = true;
  says: after the check withdraw marks the hash claimed and emits Withdraw; no transfer follows
  for:
  - what
- id: set
  source: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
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
- id: owner
  call: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  fn: owner()(address)
  is: '0x603f3f69e8407760073094bd3aa8b2d52576558d'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  fn: verifier()(address)
  is: '0x603f3f69e8407760073094bd3aa8b2d52576558d'
  says: the verifier is the same account as the owner
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x603f3f69e8407760073094bd3aa8b2d52576558d'
  is: empty
  says: the owner and verifier account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x603f3f69e8407760073094bd3aa8b2d52576558d'
  is: 15
  says: the owner and verifier account has sent 15 transactions
  for:
  - notes
- id: setok
  call: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x603f3f69e8407760073094bd3aa8b2d52576558d'
  is: 0x
  says: setVerifier called by the owner succeeds at the block
  for:
  - action
  - justification
- id: setno
  call: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: setVerifier called by another address reverts
  for:
  - notes
- id: live
  call: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  fn: withdraw(uint256,string,uint256,bytes)()
  args:
  - 1
  - x
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: invalid signature
  says: a withdraw passes the pause guard and is refused at the signature check
  for:
  - notes
- id: paused
  call: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - evidence-2
- id: token
  call: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no deposit token is set
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
- id: s1967
  storage: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: sbeacon
  storage: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: noup
  selector: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - upgradeable
- id: noupcall
  selector: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - upgradeable
- id: meta
  bytecode: '0x0c1c2395e7063e84b781dd54835e7e8ade7bce27'
  has: a2646970667358221220bcf9ffb5d4ea3b6bf21c525191217432a48b98adbdf40e54
  says: the f4 byte read as DELEGATECALL sits inside the compiler metadata hash at the end of the code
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
- who: r-0c1c2395, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Treasury, a code copy of AccessControl 0x3918bfe2 (added for #3183): withdraw records a claim only
    when ecrecover returns the stored verifier, the live owner''s own key (no code, 15 transactions), who can replace
    it with setVerifier; claims are not paused, so the path is live. Upgradeable is no: the DELEGATECALL byte the
    copy tool saw is in the metadata hash, the EIP-1967 slots are empty and there are no upgrade selectors. Migration
    notice, PQ-17, INFORMATIONAL. Refuter agreed. Correction by the reader after verify_card rejected it as unproven:
    dropped the unbacked sentence that the code is byte-identical to the parent''s apart from the metadata.'
- who: "reader-142"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (Contract.sol:183-186) requires ecrecover == stored verifier; setVerifier (204-206) is onlyOwner, owner call succeeds; path live: not paused, bad signature reverts"
  claims: "6aeead0b9b6a94f3768ee212692478b27922bcd29353dcfff2b6b79292fa0c09"
- who: "skylenet:T-01a28ea4-43d4-7439-9b45-e278ee67d594, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw's ecrecover-to-verifier check, the owner's setVerifier and the nothing-held state are what the card says; its checks re-ran ok at the block."
  claims: "9a003cee9dc6418c0446f1062c4111dc80c625c04549f6255830d499a9856735"
related: []
---

## What happens

This contract records a payout claim only when its stored verifier signs it with ECDSA; a claim marks the message used and emits an event, and moves no tokens. If the verifier's account takes real code, claims are refused until the owner sets a new verifier; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x0c1c2395e7063e84b781dd54835e7e8ade7bce27#code) accepts a claim only if ecrecover returns the stored verifier; the owner can replace it with setVerifier.
- At the [contract](https://etherscan.io/address/0x0c1c2395e7063e84b781dd54835e7e8ade7bce27) claims are not paused, no deposit token is set and it holds no ETH; owner and verifier are one account without code.

## Reviewer notes

### Mechanism

withdraw (lines 177-198) calls verify with the stored verifier and msg.sender. verify (lines 138-150) hashes to, amount, message and nonce, prefixes it as an Ethereum signed message and compares recoverSigner's result with the verifier; recoverSigner (lines 152-158) calls ecrecover on a 65-byte signature. On a match withdraw marks the hash claimed and emits Withdraw; it transfers nothing. setVerifier (lines 204-206) is onlyOwner. At the block owner and verifier are the same account 0x603f3f69e8407760073094bd3aa8b2d52576558d, without code, nonce 15. The path is live: not paused, the verifier is set, and a withdraw with a wrong signature reverts with invalid signature. An eth_call of setVerifier from the owner succeeds and from another address reverts. The owner check uses msg.sender, so the same account can still call setVerifier after moving to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: verify compares only the ecrecover result (line 149).
- Ruled out: a proxy: the EIP-1967 implementation and beacon slots are empty, no upgradeTo or upgradeToAndCall selector is present, and the one DELEGATECALL byte in a disassembly is at byte 3,300 inside the metadata hash after the code's end; this is why the tool left upgradeable empty.
- Ruled out: a runner of this code: review/data/runs.tsv.gz and copies_at_block.tsv.gz list nothing for this address; it is used alone.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all remaining gas (line 157); nothing breaks with nobody migrating.
- Ruled out: a direct path: no function marks a claim without the verifier's signature; owner functions pause, set the verifier or token, transfer ownership, and withdraw tokens or ETH to the owner (lines 200-218).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
