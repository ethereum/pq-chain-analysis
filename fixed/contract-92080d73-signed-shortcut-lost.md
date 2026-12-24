---
id: contract-92080d73-signed-shortcut-lost
format: 2
title: Account owner loses ERC-4337 operations once the owner address takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  code: bytecode
  code_url: https://etherscan.io/address/0x92080d73918fd8087afac8fb3ce836db44831dff#code
  proxy_of: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  copies: 1
  upgradeable: 'yes'
  admin: '0xddd6c26449617db919519cd6b39a16f28a855231'
value:
  usd: 11474
  whose: users
  basis: held
activity: {}
impact: liveness
action: Upgrade the account to a signer that accepts the new key before moving the owner address to real code, or
  act by direct calls.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  says: the proxy's EIP-1967 slot names the account implementation
  for:
  - what
- id: owner
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  fn: owner()(address)
  is: '0xddd6c26449617db919519cd6b39a16f28a855231'
  says: the account's owner at the block
  for:
  - action
  - what
  - whose
- id: owner-eoa
  code: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: empty
  says: the owner holds no code at the block
  for:
  - notes
- id: owner-live
  nonce: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: 5835
  says: the owner has sent 5,835 transactions
  for:
  - notes
- id: ep
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts the ERC-4337 EntryPoint v0.6
  for:
  - what
- id: vuo-ep
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000092080d73918fd8087afac8fb3ce836db44831dff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp called by the EntryPoint with a 65-byte signature by another key returns 1, signature failure
  for:
  - evidence-2
  - justification
  - what
- id: vuo-other
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000092080d73918fd8087afac8fb3ce836db44831dff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not from EntryPoint'
  says: only the EntryPoint can ask the account to validate an operation
  for:
  - what
- id: ecdsa-str
  bytecode: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation carries the ECDSA library''s revert text ''ECDSA: invalid signature'''
  for:
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  has: 6020604051602081039080840390855afa
  says: the implementation makes the static call to the ecrecover precompile used by the ECDSA library
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x134ede251322ac66ceaf97dddc0031b2f59f5b88'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: exec-owner
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  data: '0xb61d27f6000000000000000000000000ddd6c26449617db919519cd6b39a16f28a855231000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: 0x
  says: the owner can call execute directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-other
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  data: '0xb61d27f6000000000000000000000000ddd6c26449617db919519cd6b39a16f28a855231000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute is open only to the owner and the EntryPoint
  for:
  - evidence-1
  - what
- id: up-owner
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  data: '0x3659cfe6000000000000000000000000134ede251322ac66ceaf97dddc0031b2f59f5b88'
  from: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: 0x
  says: the owner can call upgradeTo directly on the proxy
  for:
  - action
  - evidence-1
  - justification
  - what
- id: up-other
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  data: '0x3659cfe6000000000000000000000000134ede251322ac66ceaf97dddc0031b2f59f5b88'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo is refused to anyone but the owner (or the account itself)
  for:
  - evidence-1
- id: init-done
  call: '0x92080d73918fd8087afac8fb3ce836db44831dff'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: the owner cannot be set again through initialize
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x92080d73918fd8087afac8fb3ce836db44831dff'
  is: 6358425092096869353
  says: the account holds 6.358 ETH
  for:
  - what
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-92080d73, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Parent of the 1,076-proxy family of 0x134ede25 (lead''s rule on #661): an unverified SimpleAccount-v0.6-style
    ERC-4337 account holding 6.36 ETH. Its owner (slot 0) is a live EOA, 0xddd6c264, with 5,835 transactions. The
    only signed path is validateUserOp via the EntryPoint (ECDSA, no ERC-1271), and the owner can still call execute
    and upgradeTo directly (owner calls succeed, others revert). So it is PQ-19 signed-shortcut-lost, INFORMATIONAL,
    not signer-upgrade-only. ecrecover gets all gas. The refuter agreed. A candidate on bytecode evidence; it covers
    this address only, and the other proxies become copies through tools/copies.py.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exec-owner, up-owner and the refused other-caller checks show direct owner paths; vuo-ep, ecdsa-str, ecrecover and no-1271 show the ECDSA-only bundler path PQ-19 describes"
  claims: "6cb3c9d1e479ed247663cf4f6c8d1b954c06123216b13388be2bc51211fdd29f"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "f7ab23da36085fb931d048dccf220fc55959cd2ad6080e52fec3dbd1e6398d20"
related: []
---

## What happens

This smart account holds 6.36 ETH and runs actions its owner sends directly or through the EntryPoint with an ECDSA signature. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [account](https://etherscan.io/address/0x92080d73918fd8087afac8fb3ce836db44831dff) lets its owner call execute and upgradeTo directly; anyone else is refused.
- Its [unverified code](https://etherscan.io/address/0x92080d73918fd8087afac8fb3ce836db44831dff#code) checks bundler operations with ECDSA against the owner and has no ERC-1271 function.

## Reviewer notes

### Mechanism

The 232-byte proxy delegates to 0x134ede25, whose selectors, revert texts and events (SimpleAccountInitialized) match the eth-infinitism SimpleAccount for EntryPoint v0.6. validateUserOp, callable only by the EntryPoint 0x5FF137D4, recovers the 65-byte signature over the operation hash with the OpenZeppelin ECDSA library and returns 0 only when the recovered address equals owner, else 1. execute and executeBatch accept the EntryPoint or the owner as msg.sender. upgradeTo and upgradeToAndCall (UUPS) accept the owner or the account itself. The owner is set once by initialize, which is spent; no function sets it again, so only an upgrade can change the signer. Under EIP-8151 an owner with real code no longer recovers, so its ERC-4337 operations fail validation; the owner still calls execute and upgradeTo itself, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old issue): the owner key is replaceable only by an upgrade, but the owner keeps the same acts by direct calls to execute and upgradeTo (eth_call from the owner succeeds at the block), so the loss is a signed shortcut, not a lock.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature(bytes32,bytes) is not in the implementation's code.
- Ruled out: a second owner setter: initialize reverts as already initialized; the decompiled code shows no other write of the owner slot.
- Ruled out: the implementation used alone: owner() on 0x134ede25 returns zero and its initializers are disabled (slot 0 is 0xff); it is not filed.
- Ruled out: the other proxies of this implementation (about 1,076): each is its own wallet with its own owner and is not covered by this card.
- Ruled out: a fixed gas amount for the recovery: the ECDSA library's static call forwards all gas (GAS opcode before STATICCALL).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
