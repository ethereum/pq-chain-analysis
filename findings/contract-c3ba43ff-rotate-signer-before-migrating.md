---
id: contract-c3ba43ff-rotate-signer-before-migrating
format: 2
title: The Safe's policy signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The Safe's permits stop validating once the policy signer's account takes real code; the Safe can
  replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa#code
  copies: 3
  family: 5ef3a0795deaf202f03fd8263f7b44fe
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Replace the policy signer with setPolicySigner before its account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  is: contract
  bytes: 3878
  says: the address runs 3,878 bytes of code
  for:
  - notes
- id: entry
  selector: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: isValidSafeSignature(address,address,bytes32,bytes32,bytes32,bytes,bytes)
  says: the code implements the Safe signature-verifier entry point
  for:
  - what
- id: ecrecover
  bytecode: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signer check calls the recovery precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  slot: '0x0'
  is: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  says: slot 0 holds the policy signer at the block
  for:
  - evidence-1
  - what
- id: signer-get
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: policySigner()(address)
  is: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  says: policySigner() answers 0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d
  for:
  - notes
- id: domain
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: permit2DomainSeparator()(bytes32)
  is: '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  says: the domain separator the verifier requires is the Permit2 one
  for:
  - notes
- id: typehash
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: PERMIT_BATCH_TYPEHASH()(bytes32)
  is: '0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766'
  says: the type hash the verifier requires is its batch-permit type hash
  for:
  - notes
- id: safe-const
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: SAFE()(address)
  is: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  says: the only Safe this verifier answers for is 0xfc4438193011d52d164aaec9fc0080391cc32953
  for:
  - notes
- id: executor
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: EXECUTOR()(address)
  is: '0x45151a8e9a1c4cd168ea4139434fb5baacec2ff6'
  says: the permit's executor must be 0x45151a8e9a1c4cd168ea4139434fb5baacec2ff6
  for:
  - notes
- id: lifetime
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: MAX_PERMIT_LIFETIME()(uint256)
  is: 600
  says: a permit's deadline must fall within 600 seconds of the block
  for:
  - notes
- id: accept
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: isValidSafeSignature(address,address,bytes32,bytes32,bytes32,bytes,bytes)(bytes4)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '0x30355d6e3fd2cd1cf079d4dd4763953d5efd1add6e343c791a9a0b318c4e3f32'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  - '0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766'
  - '0x43e5cbf5f32c5424fa50b4aedc41f04f9051702acf11d153f927271512dcfcd400000000000000000000000045151a8e9a1c4cd168ea4139434fb5baacec2ff60000000000000000000000000000000000000000000000000000006af4fcc351000000000000000000000000000000000000000000000000000000006afa4391'
  - '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000411e6d5696d362987c145b06c1c4b933752012f08fd9999b9deb9e09ca361858507a1910d0eeba0ab7188e44e17455b192d11ed3d491662234a39c8998dd9db08e1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26423735
  is: '0x1626ba7e'
  says: the contract accepts the real permit's policy signature at the block of the replay
  for:
  - evidence-1
  - evidence-2
  - what
- id: reject
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: isValidSafeSignature(address,address,bytes32,bytes32,bytes32,bytes,bytes)(bytes4)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '0x30355d6e3fd2cd1cf079d4dd4763953d5efd1add6e343c791a9a0b318c4e3f32'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  - '0xfcf35f5ac6a2c28868dc44c302166470266239195f02b0ee408334829333b766'
  - '0x43e5cbf5f32c5424fa50b4aedc41f04f9051702acf11d153f927271512dcfcd400000000000000000000000045151a8e9a1c4cd168ea4139434fb5baacec2ff60000000000000000000000000000000000000000000000000000006af4fcc351000000000000000000000000000000000000000000000000000000006afa4391'
  - '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000000411e6d5696d362987c145b06c1c4b933752012f08fd9999b9deb9e09ca361858507a1910d0eeba0ab7188e44e17455b192d11ed3d491662234a39c8998dd9db01b1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26423735
  reverts_with: '0x32c15fc2'
  says: the same permit with one signature byte changed recovers another address and is refused
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: setPolicySigner(address)
  says: the code has a function that replaces the stored policy signer
  for:
  - action
- id: caller-guard
  bytecode: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  has: 336001600160a01b037f000000000000000000000000fc4438193011d52d164aaec9fc0080391cc329531614
  says: the setter requires the caller to be the Safe 0xfc4438193011d52d164aaec9fc0080391cc32953
  for:
  - action
  - justification
- id: setter-notsafe
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: setPolicySigner(address)()
  args:
  - '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x9dc4246e'
  says: a call to the setter from any other account reverts NotSafe
  for:
  - notes
- id: setter-safe
  call: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  fn: setPolicySigner(address)()
  args:
  - '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  from: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: []
  says: a call to the setter from the Safe succeeds
  for:
  - action
  - justification
- id: safe-version
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: VERSION()(string)
  is: 1.5.0
  says: the Safe is a version 1.5.0 Safe
  for:
  - notes
- id: safe-threshold
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner's signature executes a Safe transaction
  for:
  - action
  - justification
- id: safe-owners
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: getOwners()(address[])
  is:
  - '0xF82Bc3c96407582ed7b562a1490B5d5Fd77eE3E7'
  - '0xC6c04B1b0E8B43Ec6B67DE93Eb4f0274dCD52eF5'
  says: the Safe has two owner accounts
  for:
  - action
- id: handler-now
  call: '0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  fn: domainVerifiers(address,bytes32)(address)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  is: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  says: at the block the Safe's handler maps the Permit2 domain to 0xd265d1de457308bd21271ba0bf048e9e2aeaa119
  for:
  - evidence-3
  - what
- id: handler-then
  call: '0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  fn: domainVerifiers(address,bytes32)(address)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  at: 26423736
  is: '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  says: at the replay's block the handler mapped the domain to this contract
  for:
  - evidence-2
  - what
- id: handler-setter
  selector: '0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  fn: setDomainVerifier(bytes32,address)
  says: the handler has a function that sets which verifier a domain uses
  for:
  - evidence-3
- id: handler-onlyself
  call: '0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3'
  fn: setDomainVerifier(bytes32,address)()
  args:
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  - '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: only safe can call this method
  says: only the Safe can set the handler's verifier
  for:
  - evidence-3
- id: setter-back
  call: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  fn: setDomainVerifier(bytes32,address)()
  args:
  - '0x866a5aba21966af95d6c7ab78eb2b2fc913915c28be3b9aa07cc04ff903e3f28'
  - '0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa'
  from: '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: []
  says: a Safe transaction to itself that points the Permit2 domain back at this contract succeeds
  for:
  - evidence-3
  - what
- id: exec-nosign
  bytecode: '0x45151a8e9a1c4cd168ea4139434fb5baacec2ff6'
  has: 83c8b1a4b4e9b4a6082825586f2f7cd52d29713d
  absent: true
  says: the executor's code does not contain the policy signer's address
  for:
  - notes
- id: tokenconfig
  selector: '0x45151a8e9a1c4cd168ea4139434fb5baacec2ff6'
  fn: tokenConfig(address)
  says: the executor answers the token-config read the verifier makes
  for:
  - notes
- id: signer-code
  code: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  is: empty
  says: the policy signer is an account, not a contract
  for:
  - notes
- id: signer-nonce
  nonce: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  is: 0
  says: the policy signer has never sent a transaction
  for:
  - notes
- id: successor-signer
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: policySigner()(address)
  is: '0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d'
  says: the verifier the Safe uses now holds the same policy signer
  for:
  - notes
- id: successor-exec
  call: '0xd265d1de457308bd21271ba0bf048e9e2aeaa119'
  fn: EXECUTOR()(address)
  is: '0x052216161d0a3c7a450b39fc69e5180fa76b7339'
  says: the verifier the Safe uses now serves a different executor
  for:
  - notes
- id: safe-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: 50004809
  says: the Safe holds 50.004809 USDC at the block
  for:
  - notes
- id: safe-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: 15399999999999999
  says: the Safe holds 0.0154 WETH at the block
  for:
  - notes
- id: safe-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc4438193011d52d164aaec9fc0080391cc32953'
  is: 20957524603150467
  says: the Safe holds 0.020957 ETH at the block
  for:
  - notes
- id: tx
  tx: '0xa52d44af18745b08c2470b6f3e7ddc1257117de3dca42a750fd4793e22372366'
  to: '0x45151a8e9a1c4cd168ea4139434fb5baacec2ff6'
  ok: true
  says: the replayed transaction called the executor and succeeded
  for:
  - evidence-2
- id: replay-ok
  replay: '0xa52d44af18745b08c2470b6f3e7ddc1257117de3dca42a750fd4793e22372366'
  run: eip8151
  ok: true
  says: under the change alone the transaction still succeeds
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xa52d44af18745b08c2470b6f3e7ddc1257117de3dca42a750fd4793e22372366'
  run: eip8151_signer_code
  ok: false
  says: with real code at the policy signer the transaction fails
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0xa52d44af18745b08c2470b6f3e7ddc1257117de3dca42a750fd4793e22372366'
  run: eip8151_signer_delegated
  ok: true
  says: with a 7702 delegation at the policy signer the transaction still succeeds
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3ba43ff, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Safe 0xfc4438193011d52d164aaec9fc0080391cc32953 no longer routes its Permit2 permits to this
    verifier: its fallback handler maps the Permit2 domain to 0xd265d1de at the block and to this address at 26,423,736,
    and a Safe self-call pointing it back succeeds (handler-now, handler-then, setter-back). While in use it accepts
    a permit only on one stored key''s ECDSA signature (ecrecover, slot 0 = 0x83c8b1a4), which the Safe can replace
    with setPolicySigner; the real permit returns 0x1626ba7e at that block and a one-byte change is refused. A key
    whose account takes real code stops signing until replaced, an EIP-7702 delegation still signs: PQ-17 migration
    notice, INFORMATIONAL rather than the study''s LOW. The refuter tried the dormancy and could not break it and
    agreed with no objection. The verifier the Safe uses now, 0xd265d1de, holds the same signer and got a row of
    its own. Card checked with tools/verify_card.py; unverified code, so it is a candidate.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the verifier recovers the policy signer with ecrecover and requires slot 0, the Safe can replace it, and the handler's mapping shows the path dormant and reopenable."
  claims: "5ee2682753587c16ec345f47c2d4b538db5243148442dab9d6239ce863f25155"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the verifier requires slot 0's signature (accept and one-byte-changed reject), the Safe can replace it and repoint the handler, and the real permit tx recovered the signer."
  claims: "5ee2682753587c16ec345f47c2d4b538db5243148442dab9d6239ce863f25155"
related: []
---

## What happens

The Safe no longer asks this contract to check its permits; its owners can point it back. It approves the executor's permit to move the Safe's tokens only on one stored key's ECDSA signature. A key whose account takes real code stops signing until replaced; an EIP-7702 delegation still signs.

## Evidence

- [The code](https://etherscan.io/address/0xc3ba43ff0a8e006c2aca1d9fd6443540b51372fa#code) recovers the policy signer with ECDSA, requires the stored address and rejects any other signature.
- [This transaction](https://etherscan.io/tx/0xa52d44af18745b08c2470b6f3e7ddc1257117de3dca42a750fd4793e22372366) carries the policy signer's permit and fails once that account holds real code.
- [The Safe's handler](https://etherscan.io/address/0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3#code) now maps the Permit2 domain to another verifier, and the Safe can map it back.

## Reviewer notes

### Mechanism

isValidSafeSignature, selector 0x53f00b14, is the Safe signature verifier for the Safe 0xfc4438193011d52d164aaec9fc0080391cc32953. It requires the safe to be that Safe, the sender to be Permit2 (0x000000000022d473030f116ddee9f6b43ac78ba3), the Permit2 domain separator (chain 1 and Permit2), its batch-permit type hash, the encoded executor to be 0x45151a8e9a1c4cd168ea4139434fb5baacec2ff6, and a deadline within 600 seconds of the block. It recomputes the EIP-712 digest and requires it to equal the hash, checks every permitted token against the executor's tokenConfig, calls ecrecover (precompile 1, all gas) and requires the recovered address to equal slot 0. setPolicySigner, selector 0xd5ee2fbe, requires caller == 0xfc4438193011d52d164aaec9fc0080391cc32953 and writes slot 0, which held 0x83c8b1a4b4e9b4a6082825586f2f7cd52d29713d at the block. The Safe's fallback handler 0x85a8ca358d388530ad0fb95d0cb89dd44fc242c3 mapped the Permit2 domain to this address at block 26,423,736 and to 0xd265d1de457308bd21271ba0bf048e9e2aeaa119 at block 26,438,999; its setDomainVerifier is onlySelf, and a Safe self-call setting the domain back to this address succeeds. The same policy signer is the successor verifier's signer, with the new executor 0x052216161d0a3c7a450b39fc69e5180fa76b7339.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for the signer: the only external calls are tokenConfig on the executor and the recovery precompile (checks ecrecover, tokenconfig), so a signer with real code is never asked another way.
- Ruled out: a fixed gas amount at the recovery: the precompile gets all gas (check ecrecover), so nothing here fails for gas alone.
- Ruled out: the path closed for good: the handler points at another verifier at the block, but a Safe self-call to setDomainVerifier restores this one (checks handler-now, handler-then, handler-setter, handler-onlyself, setter-back, safe-threshold): dormant, not closed.
- Ruled out: another check of the same signer in the replayed transaction: the executor's code does not contain the signer's address (check exec-nosign) and the Safe's owners are two accounts (check safe-owners), so the failure is this contract's.
- Ruled out: a dead key: the policy signer has no code and has never sent a transaction (checks signer-code, signer-nonce), so it is presumed live.
- Ruled out: funds here: the contract holds nothing; the Safe it serves holds 50.004809 USDC, 0.0154 WETH and 0.020957 ETH (checks safe-usdc, safe-weth, safe-eth).
- Ruled out: the verifier the Safe uses now: 0xd265d1de457308bd21271ba0bf048e9e2aeaa119 holds the same policy signer but the new executor 0x052216161d0a3c7a450b39fc69e5180fa76b7339 (checks successor-signer, successor-exec); that is a card of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
