---
id: nftave721-v02-8eff1fb4-rotate-signer-before-migrating
format: 2
title: NFT minting by signature stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code, and the signer can rotate its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  name: NFTAVE721_V02
  code: verified
  code_url: https://etherscan.io/address/0x8eff1fb4c8614afedf0594eca1942f62abc389ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0ec4dac36924e3ea77f3bf757629898f1ece24dd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call changeSigner from the signer's account to install a new key before that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  file: contracts/NFTAVE721.sol
  lines:
  - 235
  - 248
  has: ecrecover(
  says: verifySign requires ecrecover of the signed hash to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-src
  source: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  file: contracts/NFTAVE721.sol
  lines:
  - 111
  - 128
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint checks and spends the nonce, then verifies the signature for the caller
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  file: contracts/NFTAVE721.sol
  lines:
  - 87
  - 99
  has: onlyRole("SIGNER_ROLE")
  says: changeSigner, open to the signer role, stores a new signer and grants it the role
  for:
  - action
  - evidence-1
  - what
- id: mat-src
  source: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  file: contracts/NFTAVE721.sol
  line: 137
  has: onlyRole("OPERATOR_ROLE")
  says: mintAndTransfer is open to the operator role and takes no signature
  for:
  - evidence-3
  - what
- id: signer
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: signer()(address)
  is: '0xa6d0033467185dee52330880de2ab126845575ee'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xa6d0033467185dee52330880de2ab126845575ee'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xa6d0033467185dee52330880de2ab126845575ee'
  is: 0
  says: the signer's account has sent no transaction by the block
  for:
  - evidence-2
- id: supply
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: bad-sig
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xa41870e100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000030390000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Owner sign verification failed
  says: a mint whose signature does not recover the signer passes the nonce check and reverts at the signature
  for:
  - what
- id: sig-rotates
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: changeSigner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xa6d0033467185dee52330880de2ab126845575ee'
  is: 'true'
  says: a changeSigner call from the signer's account succeeds
  for:
  - action
  - justification
  - what
- id: owner-cs
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: changeSigner(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0ec4dac36924e3ea77f3bf757629898f1ece24dd'
  reverts: true
  says: 'a changeSigner call from the owner reverts: it lacks the signer role'
  for:
  - evidence-1
  - what
- id: owner-grant
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: grantRole(bytes32,address)()
  args:
  - '0x5349474e45525f524f4c45000000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dead'
  from: '0x0ec4dac36924e3ea77f3bf757629898f1ece24dd'
  reverts: true
  says: the owner's attempt to grant the signer role reverts
  for:
  - what
- id: owner-default-admin
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0ec4dac36924e3ea77f3bf757629898f1ece24dd'
  is: 'false'
  says: the owner does not hold the default admin role
  for:
  - notes
- id: role-admin
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5349474e45525f524f4c45000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - notes
- id: signer-role
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5349474e45525f524f4c45000000000000000000000000000000000000000000'
  - '0xa6d0033467185dee52330880de2ab126845575ee'
  is: 'true'
  says: the stored signer holds the signer role
  for:
  - notes
- id: op-role
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f50455241544f525f524f4c4500000000000000000000000000000000000000'
  - '0xec504e4c52c62c627560b56e56ce80e9d87268fc'
  is: 'true'
  says: the operator address holds the operator role
  for:
  - evidence-3
  - what
- id: op-mint
  call: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  from: '0xec504e4c52c62c627560b56e56ce80e9d87268fc'
  data: '0x887f59fe000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000ec4dac36924e3ea77f3bf757629898f1ece24dd00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a mintAndTransfer call from the operator, with no signature, mints token 1
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x8eff1fb4c8614afedf0594eca1942f62abc389ed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 entry for a signer with real code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8eff1fb4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only signed mint, open but never used; the signer can rotate itself with changeSigner,
    a caller check that survives migration, and no account holds the default admin role. PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs ecrecover to equal the stored signer (NFTAVE721.sol:235-248), live at the block per bad-sig; signer's changeSigner succeeds, owner's changeSigner and grantRole revert"
  claims: "6e778c82d694165ea002c905631db3aa30f920a6704c7451da43ba4c41ba1cdc"
related: []
---

## What happens

A caller holding the stored signer's ECDSA signature can mint an NFT here; mint has no pause or cap, and no token exists at the block. If the signer's account takes real code, such mints fail until the signer calls changeSigner; the owner cannot. The operator mints without a signature.

## Evidence

- [mint](https://etherscan.io/address/0x8eff1fb4c8614afedf0594eca1942f62abc389ed#code) needs ecrecover to return the stored signer; changeSigner needs the signer role, which the owner lacks.
- The [signer](https://etherscan.io/address/0xa6d0033467185dee52330880de2ab126845575ee) has no code and has sent no transaction at the block.
- The [operator](https://etherscan.io/address/0xec504e4c52c62c627560b56e56ce80e9d87268fc) holds the operator role, which mints through mintAndTransfer with no signature.

## Reviewer notes

### Mechanism

mint checks that the nonce is unused, marks it used, then verifySign hashes this contract, the caller, the token URI and the nonce and requires ecrecover of the signed-message hash to equal the stored signer (lines 119-121, 235-248). A signature that does not recover the signer reverts with 'Owner sign verification failed'. changeSigner (lines 87-99) is guarded by SIGNER_ROLE, which the current signer holds; it revokes the old signer's role, stores the new signer and grants it the role. The admin of SIGNER_ROLE is the default admin role, which the owner does not hold. mintAndTransfer (line 137) is guarded by OPERATOR_ROLE, held by the operator, and mints without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: the owner replacing the signer: changeSigner and grantRole of the signer role, called from the owner, both revert.
- Ruled out: the owner holding the default admin role that administers the signer role: hasRole returns false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
