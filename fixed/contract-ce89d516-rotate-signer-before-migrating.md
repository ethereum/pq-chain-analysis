---
id: contract-ce89d516-rotate-signer-before-migrating
format: 2
title: Accounts must rotate this validator's signer before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can hand over ownership and countersign
  a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  code: bytecode
  code_url: https://etherscan.io/address/0xce89d5165ea702558fafc61f4cebb2bda7de9ef4#code
  proxy_of: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6c1031337897d2aa8cef2dbda9f7b938337997a5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the owner's account takes real code, transfer ownership to a new key and countersign a new signer
  for each account using it.
evidence_level: executed
checks:
- id: runs
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  fn: getImplementation()(address)
  is: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  says: the proxy runs the validator implementation at 0x3427832b
  for:
  - what
- id: moduletype
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  fn: getModuleType()(uint256)
  is: 1
  says: the module reports ERC-7579 type 1, a validator
  for:
  - what
- id: install
  selector: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  fn: onInstall(bytes)
  says: the implementation exposes the install entry point that registers an account's signer
  for:
  - notes
- id: uninstall
  selector: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  fn: onUninstall(bytes)
  says: the implementation exposes the uninstall entry point that clears an account's signer
  for:
  - action
- id: halforder
  bytecode: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation carries the secp256k1 half-order malleability bound, the signature of ECDSA recovery
  for:
  - evidence-1
  - what
- id: exec-match
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  fn: isValidSignatureWithSender(address,bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
  - '0x4b86c31357ff29b165ea47c3d31f4184fdda62791080e50d9dc811af3f08487858be52074236988b15665e6d645f5b3d82269c12164cf2a6715ea68f180f019a1c'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4':
      stateDiff:
        '0xcc26b05409b3553034caa366f544c52419bf7415c1206fdbd70b0ee1bffb3701': '0x0000000000000000000000006c95f9478a01a4a7cbffe80ec6250b20c1f5698d'
  is: '0x1626ba7e'
  says: with the account's signer slot set to a test key, a signature by that key over the hash returns the ERC-1271
    magic value
  for:
  - evidence-1
  - justification
  - what
- id: exec-nomatch
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  fn: isValidSignatureWithSender(address,bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
  - '0x4b86c31357ff29b165ea47c3d31f4184fdda62791080e50d9dc811af3f08487858be52074236988b15665e6d645f5b3d82269c12164cf2a6715ea68f180f019a1c'
  from: '0x1111111111111111111111111111111111111111'
  is: '0xffffffff'
  says: with no registered signer the same signature is rejected, so the magic value depends on recovering the stored
    signer
  for:
  - evidence-1
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: install-empty
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  data: '0x6d61fe7000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: an account installs the module with empty data without the owner's signature
  for:
  - evidence-2
  - what
- id: default-owner
  bytecode: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  has: 50506001600160a01b037f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c19930054166108f756
  says: with empty install data the code loads the module owner from its owner slot as the signer to store
  for:
  - evidence-2
  - what
- id: install-unsigned
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  data: '0x6d61fe70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000006c95f9478a01a4a7cbffe80ec6250b20c1f5698d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d120ed8cb9ab8b77a381a5bdd6d14c65d4d636cff09187081ed7be47d51ff667793881795c7318f835c7af967dad25183a1922488bd22440e7be12a2126f1d691c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x30526e76'
  says: an install naming another signer, countersigned by that signer instead of the owner, reverts
  for:
  - evidence-2
  - what
- id: install-owner-signed
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  data: '0x6d61fe70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000006c95f9478a01a4a7cbffe80ec6250b20c1f5698d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d120ed8cb9ab8b77a381a5bdd6d14c65d4d636cff09187081ed7be47d51ff667793881795c7318f835c7af967dad25183a1922488bd22440e7be12a2126f1d691c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4':
      stateDiff:
        '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300': '0x0000000000000000000000006c95f9478a01a4a7cbffe80ec6250b20c1f5698d'
  is: 0x
  says: the same install passes when the countersigning key is the module owner, so another signer needs the owner's
    countersignature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xce89d5165ea702558fafc61f4cebb2bda7de9ef4'
  fn: owner()(address)
  is: '0x6c1031337897d2aa8cef2dbda9f7b938337997a5'
  says: the module owner, which countersigns installs and is the default signer
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x6c1031337897d2aa8cef2dbda9f7b938337997a5'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
- id: transfer
  selector: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  fn: transferOwnership(address)
  says: the implementation lets the owner hand ownership to another key
  for:
  - action
  - justification
- id: validate-sel
  bytecode: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  has: '97003203'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  selector: '0x3427832bd55bc8a3d7b3930bdfe79e2013272669'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: "validateUserOp takes the operation format of EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ce89d516, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-2: an account does not register its own signer: empty install stores the module
    owner 0x6c103133, any other signer needs the owner''s ECDSA countersignature over (chainid, module, signer);
    action/justification: rotation by reinstall needs the module owner''s countersignature; the action should also
    tell the module owner (default signer and countersigner for every account) to rotate its key via transferOwnership
    before migrating; what/justification: the card should state the dormanc (the card was edited after this answer)'
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-7579 validator EIP-1967 proxy (added for removed implementation 0x3427832b, unverified):
    validates each installing account against a stored per-account ECDSA signer (no ERC-1271 forwarding); that signer
    is the module owner by default, or another key only with the owner''s countersignature, so the owner must transferOwnership
    before its own account takes code. Re-rated LOW to INFORMATIONAL (migration notice). Refuter objected that accounts
    do not choose their signer; the author corrected what, evidence, justification and action, with checks; resubmitted
    and accepted. Stays a candidate: no install was seen after deployment (author and refuter, log windows), but
    no single check backs it yet.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: per-account ECDSA signer, owner default or countersigned, owner live. Candidate PQ-17 INFORMATIONAL fits."
  claims: "fbfde93c49c3f024d7d687cd413279d0c00ec3ede70c8eab2d61d9e32c4d683e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers its stored ECDSA signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "e05b78e8f4e96f359d0e248c7bb223befbcca03cb8edd630ba83706e92e3a57a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "dcf444bfd39a2d018b4bcf1727c3e211e9339517df7e2bfde172eb5ac520990a"
related: []
---

## What happens

Accounts that install this validator pass signature checks for one stored ECDSA signer: the module owner by default, or a key the owner countersigns. If that signer's account takes real code, it can send the operation to EntryPoint v0.7 itself, so its wallet runs first and vouches.

## Evidence

- The module returns the ERC-1271 magic value for a signature by the account's registered ECDSA signer and 0xffffffff otherwise ([code](https://etherscan.io/address/0xce89d5165ea702558fafc61f4cebb2bda7de9ef4#code)).
- An install with empty data stores the owner as signer; an install naming another signer reverts unless the owner countersigns it ([code](https://etherscan.io/address/0x3427832bd55bc8a3d7b3930bdfe79e2013272669#code)).

## Reviewer notes

### Mechanism

0xce89d5 is an EIP-1967 proxy whose getImplementation() returns 0x3427832b (runs check), an unverified ERC-7579 validator module (getModuleType()==1). A smart account installs it through onInstall (0x6d61fe70), which reverts if already installed and stores one signer per account (mapping base 0x90fb3697...059300): with empty data the owner (slot 0x9016d09d); with abi.encode(signer, sig), the signer only if ECDSA-recover of the eth-signed keccak(chainid, this, signer) equals the owner, else revert 0x30526e76. onUninstall (0x8a91b0e3) clears it. isValidSignatureWithSender(address,bytes32,bytes) (0xf551e2ee) and validateUserOp recover the signature with ECDSA (the secp256k1 half-order malleability bound 0x7fff...20a0 is in the impl code) and compare the recovered address to the account's registered signer. An override call at the block, with slot keccak256(abi.encode(account, base)) set to a test key, returns 0x1626ba7e for that key's signature over the raw hash and 0xffffffff with the slot unset. Under EIP-8151 ecrecover yields nothing once the registered signer's account holds real code, so the magic value is no longer returned (an EIP-7702 delegation still recovers). An account changes its signer by onUninstall then onInstall with a new owner-countersigned signer. The owner 0x6c1031 (no code) is the default signer, countersigns other signers, can transferOwnership and can upgrade the proxy (upgradeToAndCall 0x4f1ef286).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: It is not an ERC-1271 forwarder: it recovers ECDSA directly and compares to the stored signer, with no sub-call to the signer's own code, so a signer that takes real code is not asked another way (override call returns 0xffffffff when the stored signer is unset).
- Ruled out: The proxy holds no ETH (Multicall3 getEthBalance == 0) and no priced tokens (value 0).
- Ruled out: A refuter and this author each read the proxy's logs in 2,000-block windows from 24,197,152 to 26,438,999 and found none after the deployment transaction; the range is too long for a re-runnable check through the gateway, so the card does not state it (see Questions).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Has any account installed this validator? Two readings of the proxy's logs in 2,000-block windows from deployment (24,197,152) to 26,438,999 found no event after the deployment transaction; a reader with a log check over that range can confirm the module is unused and state it on the card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
