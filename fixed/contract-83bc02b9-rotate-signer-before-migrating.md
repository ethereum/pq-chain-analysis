---
id: contract-83bc02b9-rotate-signer-before-migrating
format: 2
title: Paymaster signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Once the signer's account takes real code, its signatures stop counting until the deployer or a manager
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  code: bytecode
  code_url: https://etherscan.io/address/0x83bc02b92cf932e75b1cb6c580893472b2f4ced6#code
  copies: 2
  family: cd48411fbb9ce710bafa7e8ea456d94a
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a replacement signer with addSigner and remove the retiring key with removeSigner before that signing
  account takes real code.
evidence_level: executed
checks:
- id: code
  code: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  is: contract
  bytes: 9864
  says: this address runs 9,864 bytes of deployed code, no delegation
  for:
  - evidence-1
- id: hasep
  bytecode: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  has: 47e48183b6ddd407c5013d54b3e684b49088fd92
  says: the entry point address is fixed in the code
  for:
  - notes
- id: hassender
  bytecode: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  has: 53656e646572206e6f7420456e747279506f696e74
  says: the code reverts Sender not EntryPoint for any other caller
  for:
  - notes
- id: hasmgr
  bytecode: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  has: 241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08
  says: the manager role guards the signer-set writes
  for:
  - notes
- id: hassep
  bytecode: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  has: 47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24
  says: adding a signer emits the signer-added event
  for:
  - notes
- id: hasset
  bytecode: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  has: 60ff60408d2054
  says: the signature path reads the signer-set mapping at the recovered address
  for:
  - evidence-1
  - what
- id: entrypoint
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: entryPoint()(address)
  is: '0x47e48183b6ddD407c5013d54B3E684B49088fd92'
  says: the paymaster serves the entry point at 0x47e48183...fd92
  for:
  - notes
- id: deposit
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: getDeposit()(uint256)
  is: 8710012985041880
  says: the paymaster holds 0.00871 ETH deposited at the entry point
  for:
  - whose
- id: stake
  call: '0x47e48183b6ddd407c5013d54b3e684b49088fd92'
  data: '0x5287ce1200000000000000000000000083bc02b92cf932e75b1cb6c580893472b2f4ced6'
  is: '0x000000000000000000000000000000000000000000000000001ef1b5edf663d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the entry point holds the deposit unstaked: stake and delays are zero'
  for:
  - notes
- id: signerstate
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: signers(address)(bool)
  args:
  - '0xb3deAB7cd39bCB244dA0c88bd75D771fC054b1F6'
  is: true
  says: the deployer is a stored signer at the block
  for:
  - action
  - evidence-2
  - what
- id: managerrole
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xb3deAB7cd39bCB244dA0c88bd75D771fC054b1F6'
  is: true
  says: the deployer holds the manager role
  for:
  - action
  - evidence-2
  - what
- id: adminrole
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb3deAB7cd39bCB244dA0c88bd75D771fC054b1F6'
  is: true
  says: the deployer holds the default admin role
  for:
  - notes
- id: rotation
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xe2517d3f'
  says: addSigner from an outside account reverts naming the manager role
  for:
  - action
- id: sigcheck
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aaaa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008283bc02b92cf932e75b1cb6c580893472b2f4ced6000000000000000000000000000000000000000000000000000000000000000001ffffffffffff00000000000011111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x47e48183b6ddd407c5013d54b3e684b49088fd92'
  reverts_with: '0xf645eedf'
  says: an operation whose tail signature does not recover reverts with an invalid-signature error
  for:
  - what
- id: notmember
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: signers(address)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: false
  says: the test signature's signer is not in the stored set
  for:
  - what
- id: nonsigner
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aaaa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008283bc02b92cf932e75b1cb6c580893472b2f4ced6000000000000000000000000000000000000000000000000000000000000000001ffffffffffff000000000000077b3e719d86d1df3ad914199ebb6cf99984855e8cccf866db9c75729668c51b15994c53b0ce15e531c9838a33fbc0d76ee21300fe3efaeccfb375b8e6949a851c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x47e48183b6ddd407c5013d54b3e684b49088fd92'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000ffffffffffff00000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: a valid signature from that non-member returns a failed validation word, not an approval
  for:
  - evidence-1
  - what
- id: gethash
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  data: '0x63b241aa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000aaaa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008283bc02b92cf932e75b1cb6c580893472b2f4ced6000000000000000000000000000000000000000000000000000000000000000001ffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: '0x210866932dacf41aa71ca38cbe649f96fceb4bb2146ae3975c062236878df954'
  says: getHash returns the digest the operator signs over this operation
  for:
  - notes
- id: creation
  tx: '0x172be936d440d3e911887920808096d85115ae4096a9af39a7404d1b84b8d7cb'
  ok: true
  says: the deployment transaction succeeded; its constructor arguments add the deployer as the first signer
  for:
  - evidence-2
- id: eoa
  code: '0xb3deab7cd39bcb244da0c88bd75d771fc054b1f6'
  is: empty
  says: the signer key today is an externally owned account
  for:
  - notes
- id: livekey
  nonce: '0xb3deab7cd39bcb244da0c88bd75d771fc054b1f6'
  is: 143
  says: that account has sent 143 transactions, a live key
  for:
  - notes
- id: mgr-can-add
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xb3deab7cd39bcb244da0c88bd75d771fc054b1f6'
  is: null
  says: addSigner from the manager (the deployer) passes the guard at the block
  for:
  - justification
  - what
- id: signer-cant-add
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xe2517d3f'
  says: addSigner from an outsider holding neither role reverts the manager-role error at the block
  for:
  - justification
  - what
- id: signer-cant-remove
  call: '0x83bc02b92cf932e75b1cb6c580893472b2f4ced6'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xe2517d3f'
  says: removeSigner from an outsider holding neither role reverts the manager-role error at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x83bc02b92cf932e75b1cb6c580893472b2f4ced6"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0xb3deab7cd39bcb244da0c88bd75d771fc054b1f6"
  is: "0x"
  says: the admin replaces the signer by a direct call (addSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x83bc02b92cf932e75b1cb6c580893472b2f4ced6"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-83bc02b9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: only the manager can change the signer set - with a storage override making 0x...1234
    a stored signer but not a manager, addSigner and removeSigner both revert AccessControlUnauthorizedAccount(caller,
    MANAGER_ROLE); the card should drop ''a stored signer or'' and say the manager role alone; justification: same
    overstatement - replacement is manager-only (''until the manager replaces it''); a signer who is not the manager
    cannot replace its own key (the card was edited after this answer)'
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-4337 paymaster (bytecode evidence, card stays a candidate): the signed validation modes accept
    an operation only when its tail signature recovers to an address in the stored signers set (mapping slot 1,
    read beside keccak256(recovered,1)); the set is changed by the deployer or a MANAGER_ROLE holder — the write
    guard reads the default-admin and manager role records and never the signers mapping (both disassemblies; the
    re-check executed the runtime in a local interpreter), the deployer-manager passes addSigner at the block, and
    a caller without either role reverts the manager-role error. Reader corrections across three settle rounds:
    the draft''s ''a stored signer or the manager role can change that set'' was narrowed on the refuter''s objection,
    the re-checks then rejected ''only the manager'' (the guard also admits the default admin, which the deployer
    holds) and exposed that the gateway strips eth_call state overrides so the refuter''s override-based probes
    never took effect (replaced with plain outsider-revert checks), and the mechanism note was rewritten to the
    same guard. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — a signer key whose account takes real code
    stops counting until the deployer or a manager installs a replacement (add then remove); an EIP-7702 delegation
    keeps working. State: the deployer is the initial signer (creation tx) holding MANAGER_ROLE and DEFAULT_ADMIN_ROLE
    (call-backed), so the path is open; signer set membership beyond the deployer and the withdrawal/stake role
    holders are log-only questions; 0.00871 ETH deposited at the entry point but unstaked, and whether sponsored
    operations currently flow is unsettled (the 90-day counts disagree). The refuter agreed with the notice itself.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is check-backed: a non-member's valid signature fails validation, signer writes are role-guarded, the deployer is signer and manager with a live EOA key; no other card covers this address."
  claims: "3eea9fde95c1d58d78cc4a018225be86dceca0d75a80f05260f7eecfbe282acd"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer-set member in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "fc15401da4e57f014d5f900d2d3ad26812e504962482090d7ad04196bee4a226"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "bc7bb7b7a72d1f7219a428174c979ad55fa2af4dc0940fb05d3c05d16b713c6f"
related: []
---

## What happens

The paymaster accepts an operation's signature only when it recovers to an address in its stored signer set; the deployer or a MANAGER_ROLE holder changes it. If a signer's account takes real code it stops counting until a replacement is installed; no vouch can be set in the bundler's validation.

## Evidence

- The deployed code ([Etherscan](https://etherscan.io/address/0x83bc02b92cf932e75b1cb6c580893472b2f4ced6#code)) recovers each signature and reads the signer set at the recovered address.
- The [deployment transaction](https://etherscan.io/tx/0x172be936d440d3e911887920808096d85115ae4096a9af39a7404d1b84b8d7cb) added the deployer as the first signer and granted it the manager role.

## Reviewer notes

### Mechanism

Only the entry point can reach the validation; any other caller reverts. validatePaymasterUserOp reads a mode byte from the tail of the operation's paymasterAndData, after two 16-byte gas words. Mode 1 requires a 65-byte ECDSA signature carried in that tail over the digest getHash(0, operation) computes with the signature region zeroed; The code calls the precompile with all remaining gas, then reads the stored signer set at keccak256(recovered, 1), the mapping the signers(address) getter reads, and combines it with the tail's validUntil and validAfter window; a valid signature from an address outside the set returns a failed validation word instead of an approval. addSigner and removeSigner write that mapping, gated on the default-admin or the manager role record; a caller with neither reverts, and a stored signer without either role cannot change the set. The constructor added the deployer as the first signer and granted it both roles.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: the validation calls no recovered address; its only external calls go to the entry point, to a token in the token mode, and to the precompile.
- Ruled out: A fixed recovery gas stipend: the precompile call forwards all remaining gas, so this is not the fixed-gas pattern.
- Ruled out: A proxy or delegation: the code has no delegatecall and no EIP-7702 indicator; the scaffold read it as a plain 9,864-byte contract.
- Ruled out: An empty signer set closing the path for good: the deployer is a stored signer and holds the manager role at the block, so a live key can still populate the set.
- Ruled out: A stored signer rotating its own key: the write guard reads the default-admin and manager role records and never the signers mapping (disassembly), and a caller without either role reverts (executed).
- Covered: the admin 0xb3de…b1f6 replaces the signer by addSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Which addresses sit in the signer set beside the deployer is readable only from the signer-added and signer-removed event logs, which this review cannot scan.
- Who holds the withdrawal and stake roles that guard withdrawTo, withdrawStake and addStake is readable only from role-granted logs; the deployer holds neither.
- Whether sponsored operations currently flow through this paymaster is not settled: the deposit sits unstaked and the 90-day counts disagree between the study's row data and the scaffold.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live admin replaces the signer by a direct call.
