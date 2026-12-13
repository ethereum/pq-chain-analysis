---
id: contract-5c49429f-signed-shortcut-lost
format: 2
title: Signature check passes only for stored role holders
status: candidate
severity: INFORMATIONAL
justification: A role holder's signature stops passing once its account takes code; the role can go to another key.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa09a3d03eea014da947b5638fb675c36abc095a1#code
  proxy_of: "0xa09a3d03eea014da947b5638fb675c36abc095a1"
  copies: 1
  family: "0x295e8851127796a78c17b37be307f81a50fc601e2d579480b90fce9704cf03d8"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Grant the signing role to a new key before a holder's account takes code.
evidence_level: bytecode
checks:
- id: impl-constant
  bytecode: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  has: "73a09a3d03eea014da947b5638fb675c36abc095a15af4"
  says: the proxy runtime embeds its implementation address as a constant (PUSH20, GAS, DELEGATECALL)
  for:
  - proxy_of
  - upgradeable
- id: eip712
  bytecode: "0xa09a3d03eea014da947b5638fb675c36abc095a1"
  has: "60015afa"
  says: the code staticcalls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL)
  for: [what, evidence-1]
- id: signature-refused
  call: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  fn: "isValidSignature(bytes32,bytes)(bytes4)"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111", "0xc4179116b168f71c38d60ef1f2bfc36e0a0aa9832b34e3e32efb1b7278f05bab5e6e479a8b284c664c544d37709556096baab0e63c2fd2edfdbf4a7ba0544acc1c"]
  is: "0xffffffff"
  says: a valid signature by a key that holds no role is refused with the invalid value
  for: [what, evidence-2]
- id: signature-accepted-for-holder
  call: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  fn: "isValidSignature(bytes32,bytes)(bytes4)"
  args: ["0x1111111111111111111111111111111111111111111111111111111111111111", "0xc4179116b168f71c38d60ef1f2bfc36e0a0aa9832b34e3e32efb1b7278f05bab5e6e479a8b284c664c544d37709556096baab0e63c2fd2edfdbf4a7ba0544acc1c"]
  is: "0x1626ba7e"
  override:
    "0x5c49429f319364dd63a8210d4d1e67043b792b6f":
      stateDiff:
        "0x566cd842c224d7200805fb7a1f014b4149debfe46dbd6f9c7324e63058b7e84c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the same signature is accepted once storage marks its signer as holding the role
  for: [what, evidence-2, justification]
- id: role-of-signer-unset
  call: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", "0x744f255cf5d4fd2aa969f0ddf6f06372369e85d8"]
  is: "false"
  says: the signer of the refused signature holds that role nowhere in storage
  for: [what, notes]
- id: role-grant-selector
  selector: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  fn: "grantRole(bytes32,address)"
  says: the contract has a function to grant a role to another address
  for: [action]
- id: direct-calls-gated-by-caller
  call: "0x5c49429f319364dd63a8210d4d1e67043b792b6f"
  fn: "withdrawToUser(bytes32,address,bool,address,uint256,bytes)"
  args: ["0x2222222222222222222222222222222222222222222222222222222222222222", "0x744f255cf5d4fd2aa969f0ddf6f06372369e85d8", "true", "0x0000000000000000000000000000000000000000", "1", "0xc4179116b168f71c38d60ef1f2bfc36e0a0aa9832b34e3e32efb1b7278f05bab5e6e479a8b284c664c544d37709556096baab0e63c2fd2edfdbf4a7ba0544acc1c"]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "AccessControl: account 0x1111111111111111111111111111111111111111 is missing role 0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"
  says: this entry is gated on the caller holding that role, not on a signature
  for: [notes]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews: []
related: []
---

## What happens

Its isValidSignature accepts a signature only when the recovered address holds a role kept in storage. If a holder's account takes real code, its signatures stop passing until the role is granted to another key.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0xa09a3d03eea014da947b5638fb675c36abc095a1#code) carries the ecrecover precompile call.
- The [proxy](https://etherscan.io/address/0x5c49429f319364dd63a8210d4d1e67043b792b6f#code) accepts a signature only once its signer is marked as a role holder in storage.

## Reviewer notes

### Mechanism

The address runs its own dispatcher (an escrow with roles) and delegatecalls 0xa09a3d03, whose recoverSigner(bytes32,bytes) (0x97aba7f9) is a pure ECDSA helper. The proxy has one call site of that helper, inside isValidSignature(bytes32,bytes) (0x1626ba7e). It returns the magic value when the recovered address holds role 0x97667070...9b929 (the constant is keccak("OPERATOR_ROLE")), read from the role-member mapping at base slot 0xfb, and 0xffffffff otherwise.

withdrawToUser and approveAndExecute never call recoverSigner: both revert unless msg.sender holds that same role (the bytes argument is passed on to another library call, no ecrecover ran). So the earlier signed-shortcut reading was wrong; the compared value is a stored role holder (pattern PQ-17). Who consumes isValidSignature is not read; the role holders are not read (no log scan).

### Checks

- Header facts: the family counts 1 address at block 26,590,000; it holds nothing.
- Differential on the local fork: a throwaway key's signature gives 0xffffffff; with the throwaway address's role-member slot (keccak(address . keccak(role . 0xfb))) set to 1 it gives 0x1626ba7e. Trace: delegatecall to recoverSigner, one ecrecover, then one SLOAD of that slot.
- withdrawToUser and approveAndExecute traced with and without the role granted to the caller: the only library call is 0x36c768d7; no ecrecover. Static reachability over the library bytecode: only the recoverSigner entry reaches the ecrecover call.
- The dispatcher lists upgradeTo selectors; the upgradeable field is the earlier reading, not re-checked.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-10: read the recoverSigner getter, the length check, the fill entry dispatch and slot 0 at the block; the compare target is the fill entry's helper chain. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): runtime read from the node at the block and matched; compare target and guard traced in the disassembly; question narrowed.
- 2026-12-11: rebased on #1563's reading; this reading keeps the escrow-with-library reading; the compare target stays open.
- 2026-12-11: #1841: traced on a local fork: recoverSigner is called only from isValidSignature and compared with a stored role holder; withdrawToUser and approveAndExecute are caller-role gated and never recover. Pattern moved PQ-19 to PQ-17; severity stays INFORMATIONAL (rubric: migrating key holder only).

### Questions

- Is this address in use alone? Its ERC-1967 implementation and admin slots are empty, slot 0 is 0xff (initializers disabled), proxiableUUID() answers and the dispatcher lists upgradeTo selectors: it reads as a bare upgradeable implementation, whose code runs at proxies not yet found. Which proxy runs this code?
