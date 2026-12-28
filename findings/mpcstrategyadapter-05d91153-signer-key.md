---
id: mpcstrategyadapter-05d91153-signer-key
format: 2
title: "XAUSD adapter accepts large changes on ECDSA keys one account holds"
status: confirmed
severity: LOW
justification: "One forged key passes both checks, but the vault books nothing on it alone and the admin Safes can replace the account."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x05d911538a95d955376b589a666578cb046d3307"
  name: "MpcStrategyAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05d911538a95d955376b589a666578cb046d3307#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Give both roles to post-quantum accounts, revoke all present holders, and put post-quantum owners on the two admin Safes."
evidence_level: source
checks:
- id: "threshold"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "60c88b02908b820460c81417156105b25761271090041061044f57"
  says: "a change larger than 200/10000 of the stored value jumps to the signature branch"
  for:
  - evidence-1
  - what
- id: "guardian-check"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "5b5f805160206117e88339815191525f9081528086528781206001600160a01b0390921681529085528681205460ff1615"
  says: "the recovered address is looked up in the role at code offset 0x17e8"
  for:
  - evidence-1
  - what
- id: "recover"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "60015afa"
  says: "the signature is recovered by the ecrecover precompile with all remaining gas"
  for:
  - evidence-1
  - what
- id: "vault-name"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "name()(string)"
  is: "XAUSD"
  says: "the vault this adapter serves is XAUSD"
  for:
  - evidence-2
- id: "vault-debt"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "currentDebt(address)(uint256)"
  args: ["0x05d911538a95d955376b589a666578cb046d3307"]
  is: 72877260000
  says: "the vault counts 72,877.26 USDT as lent to this adapter"
  for:
  - evidence-2
- id: "reporter-check"
  bytecode: "0x05d911538a95d955376b589a666578cb046d3307"
  has: "6117c883398151915293845f526020945f8652875f20335f52865260ff885f20541615"
  says: "the signed update first reads the role at code offset 0x17c8 (NAV_REPORTER_ROLE) for the caller"
  for:
  - justification
  - action
- id: "role-admin"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the guardian role is managed by DEFAULT_ADMIN_ROLE"
  for:
  - justification
  - action
- id: "nav-set"
  storage: "0x05d911538a95d955376b589a666578cb046d3307"
  slot: "5"
  is: "0x00000000000000000000000000000000000000000000000000000010f7d2bce0"
  says: "the stored value is set, so changes above 2% take the signature branch"
  for:
  - notes
  - justification
- id: "guardian-d373"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"]
  is: true
  says: "0xd373f360 holds the guardian role"
  for:
  - notes
  - justification
- id: "d373-eoa"
  code: "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"
  is: "empty"
  says: "the guardian 0xd373f360 has no code today"
  for:
  - notes
  - justification
- id: "d373-live"
  nonce: "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"
  min: 1
  says: "the guardian key has sent transactions"
  for:
  - notes
  - justification
- id: "admin-8795"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "the Safe 0x8795c32b holds DEFAULT_ADMIN_ROLE"
  for:
  - notes
  - justification
- id: "admin-aefb"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"]
  is: true
  says: "the Safe 0xaefb371f holds DEFAULT_ADMIN_ROLE"
  for:
  - notes
  - justification
- id: "reporter-8795"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a", "0x8795c32b32664f96a5e87e5b5e199f847c2373be"]
  is: true
  says: "the Safe 0x8795c32b holds NAV_REPORTER_ROLE"
  for:
  - notes
  - justification
- id: "d373-owner"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  fn: "isOwner(address)(bool)"
  args: ["0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"]
  is: true
  says: "the guardian key is an owner of the admin Safe, so the team holds it"
  for:
  - notes
  - justification
- id: "src-setnav"
  source: "0x05d911538a95d955376b589a666578cb046d3307"
  file: "src/adapters/MpcStrategyAdapter.sol"
  lines: [156, 168]
  has: "_verifyGuardianSig(prev, newNav, navWriteNonce, guardianDeadline, guardianSig);"
  says: "setNav needs the reporter role, and a change above the bound a guardian's signature"
  for:
  - what
  - evidence-1
  - justification
- id: "src-guardian"
  source: "0x05d911538a95d955376b589a666578cb046d3307"
  file: "src/adapters/MpcStrategyAdapter.sol"
  lines: [183, 186]
  has: "if (err != ECDSA.RecoverError.NoError || !hasRole(GUARDIAN_ROLE, signer)) {"
  says: "the recovered signer must hold GUARDIAN_ROLE"
  for:
  - what
  - evidence-1
- id: "one-key-guardian"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xa8d731c5367db90bd481ba0476fd196100bc72c8"]
  is: true
  says: "0xa8d731c5 holds the guardian role"
  for: [what, justification, notes]
- id: "one-key-reporter"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a", "0xa8d731c5367db90bd481ba0476fd196100bc72c8"]
  is: true
  says: "the same account holds the reporter role"
  for: [what, justification, notes]
- id: "one-key-code"
  code: "0xa8d731c5367db90bd481ba0476fd196100bc72c8"
  is: delegation
  says: "it is an account with an EIP-7702 delegation, which keeps its ECDSA key"
  for: [justification, notes]
- id: "forged-report"
  call: "0xa8d731c5367db90bd481ba0476fd196100bc72c8"
  data: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000200000000000000000000000005d911538a95d955376b589a666578cb046d330700000000000000000000000005d911538a95d955376b589a666578cb046d330700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000e4d676463100000000000000000000000000000000000000000000000000000021efa579c000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041091117014092303f5212596a1863fdc95f3381733f8f86b7ee067932a8d3360b783d84e2340f231bc0a400f4839ed46410f76ce61f4a9e26553d5c97c15e667f1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004c333858000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x05d911538a95d955376b589a666578cb046d3307":
      stateDiff:
        "0xc56f4bc4764c6eb9f3a754754eb7d892f54894d1732a1d3768a442aa0c0c446a": "0x0000000000000000000000000000000000000000000000000000000000000001"
    "0xa8d731c5367db90bd481ba0476fd196100bc72c8":
      code: "0x60806040525f36606082806100148482610226565b915091505f5b82518110156100c7575f838281518110610036576100366102f4565b60200260200101516001600160a01b0316838381518110610059576100596102f4565b602002602001015160405161006e9190610308565b5f604051808303815f865af19150503d805f81146100a7576040519150601f19603f3d011682016040523d82523d5f602084013e6100ac565b606091505b5095509050806100be57845160208601fd5b5060010161001a565b505050915050805190602001f35b634e487b7160e01b5f52604160045260245ffd5b604051601f8201601f191681016001600160401b0381118282101715610111576101116100d5565b604052919050565b5f6001600160401b03821115610131576101316100d5565b5060051b60200190565b5f82601f83011261014a575f5ffd5b813561015d61015882610119565b6100e9565b8082825260208201915060208360051b86010192508583111561017e575f5ffd5b602085015b8381101561021c5780356001600160401b038111156101a0575f5ffd5b8601603f810188136101b0575f5ffd5b60208101356001600160401b038111156101cc576101cc6100d5565b6101df601f8201601f19166020016100e9565b8181526040838301018a10156101f3575f5ffd5b816040840160208301375f60208383010152808652505050602083019250602081019050610183565b5095945050505050565b5f5f60408385031215610237575f5ffd5b82356001600160401b0381111561024c575f5ffd5b8301601f8101851361025c575f5ffd5b803561026a61015882610119565b8082825260208201915060208360051b85010192508783111561028b575f5ffd5b6020840193505b828410156102c15783356001600160a01b03811681146102b0575f5ffd5b825260209384019390910190610292565b945050505060208301356001600160401b038111156102de575f5ffd5b6102ea8582860161013b565b9150509250929050565b634e487b7160e01b5f52603260045260245ffd5b5f82518060208501845e5f92019182525091905056"
  is: "0x00000000000000000000000000000000000000000000000000000021efa579c0"
  says: "with a test key as guardian, a report sent from that account records 145,754.52 USDT, twice the stored value"
  for: [what, justification, notes]
- id: "vault-reporter"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a", "0xa8d731c5367db90bd481ba0476fd196100bc72c8"]
  is: false
  says: "that account lacks the vault's reporter role"
  for: [what, justification, notes]
- id: "vault-strategy"
  call: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x928286c473ded01ff8bf61a1986f14a0579066072fa8261442d9fea514d93a4c", "0xa8d731c5367db90bd481ba0476fd196100bc72c8"]
  is: false
  says: "that account lacks the vault's strategy role"
  for: [what, justification, notes]
- id: "vault-harvest"
  source: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  file: "src/StablecoinVault.sol"
  line: 348
  has: "function harvest(address adapter) external onlyRole(STRATEGY_ROLE)"
  says: "the vault books an adapter's result only for its strategy role"
  for: [what, justification, notes]
- id: "vault-setnav"
  source: "0xd3dcb074c007deb82b511e263d15966a05e6ef92"
  file: "src/StablecoinVault.sol"
  line: 573
  has: ") external onlyRole(NAV_REPORTER_ROLE) {"
  says: "the vault takes a new value only from its own reporter role"
  for: [what, justification, notes]
- id: "grant-reporter"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0x2f2ff15d5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "the admin Safe can give the reporter role to a new account"
  for: [justification, action, notes]
- id: "revoke-reporter"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0xd547741f5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a000000000000000000000000a8d731c5367db90bd481ba0476fd196100bc72c8"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "and take it from 0xa8d731c5"
  for: [justification, action, notes]
- id: "guardian-aefb"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041", "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"]
  is: true
  says: "the Safe 0xaefb371f holds the guardian role too"
  for: [justification, action, notes]
- id: "reporter-aefb"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a", "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"]
  is: true
  says: "the Safe 0xaefb371f holds the reporter role too"
  for: [justification, action, notes]
- id: "guardian-grants"
  logs: "0x05d911538a95d955376b589a666578cb046d3307"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041"]
  from: 25802758
  to: 26700000
  count: 3
  says: "the guardian role was granted three times since the deployment, so the three holders named are all"
  for: [action, notes]
- id: "reporter-grants"
  logs: "0x05d911538a95d955376b589a666578cb046d3307"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a"]
  from: 25802758
  to: 26700000
  count: 3
  says: "the reporter role was granted three times since the deployment, so the three holders named are all"
  for: [action, notes]
- id: "grant-guardian"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0x2f2ff15d55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "the admin Safe can give the guardian role to a new account"
  for: [justification, action, notes]
- id: "revoke-guardian-a8d7"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0xd547741f55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041000000000000000000000000a8d731c5367db90bd481ba0476fd196100bc72c8"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "the admin Safe can take the guardian role from 0xa8d731c5"
  for: [action, notes]
- id: "revoke-guardian-d373"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0xd547741f55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041000000000000000000000000d373f360c5b46eeb8784376fca397d1cba2cfbdc"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "the admin Safe can take the guardian role from 0xd373f360"
  for: [action, notes]
- id: "revoke-guardian-aefb"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0xd547741f55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041000000000000000000000000aefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "the admin Safe can take the guardian role from the Safe 0xaefb371f"
  for: [action, notes]
- id: "revoke-reporter-8795"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0xd547741f5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a0000000000000000000000008795c32b32664f96a5e87e5b5e199f847c2373be"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "the admin Safe can take the reporter role from the Safe 0x8795c32b"
  for: [action, notes]
- id: "revoke-reporter-aefb"
  call: "0x05d911538a95d955376b589a666578cb046d3307"
  data: "0xd547741f5ade8b8c7670b4a83071a21c72397e89c8ab5a5015ee1f0f64e87e849f75553a000000000000000000000000aefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"
  from: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  is: "0x"
  says: "the admin Safe can take the reporter role from the Safe 0xaefb371f"
  for: [action, notes]
- id: "safe-8795-owners"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  fn: "getOwners()(address[])"
  is: ["0xd373f360c5b46eeb8784376fca397d1cba2cfbdc", "0xa8d731c5367db90bd481ba0476fd196100bc72c8", "0x118750142e8291270ab31aae367cbbbf9275c2e4"]
  says: "the owners of the Safe 0x8795c32b: both guardian keys and one more"
  for: [action, notes]
- id: "safe-8795-threshold"
  call: "0x8795c32b32664f96a5e87e5b5e199f847c2373be"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs two of them"
  for: [action, notes]
- id: "safe-aefb-owners"
  call: "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"
  fn: "getOwners()(address[])"
  is: ["0xa8d731c5367db90bd481ba0476fd196100bc72c8", "0x118750142e8291270ab31aae367cbbbf9275c2e4", "0xd373f360c5b46eeb8784376fca397d1cba2cfbdc"]
  says: "the owners of the Safe 0xaefb371f: both guardian keys and one more"
  for: [action, notes]
- id: "safe-aefb-threshold"
  call: "0xaefb371fd1709c7f72ec8ad6efa1a580bbd2ab44"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs two of them"
  for: [action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setNav (MpcStrategyAdapter.sol 156-186) needs the reporter role and, above 2%, a GUARDIAN_ROLE signer; value set, codeless guardian, admin Safes"
  claims: "88d61f997d43472de29763838364351efb44060e8458d596581c9a771ad61963"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: one account holds guardian and reporter roles (one-key-*), but the vault books values only via roles it lacks (vault-harvest, vault-setnav); the admin Safe regrants in one call"
  claims: "9d6aae6971571b79b2bfdad0368df1dd000d7311ed7fcbe1b9b50a685b295e40"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW: three grants per role match the named holders (guardian-grants, reporter-grants); the admin Safe revokes each, and the Safes' owners, guardian keys, move too."
  claims: "408dd728a735a7cbbc9f8bd6d667b364a45632f2199e66db7b41eb8e60167e7e"
related:
- contract-05d91153-rotate-signer-before-migrating
---

## What happens

This adapter of the XAUSD vault records a value its reporter sends. A change above 2% also needs a guardian's ECDSA signature. One account holds both roles, so whoever derives its key can record any value. The vault books it only through roles that account lacks.

## Evidence

- The adapter's [code](https://etherscan.io/address/0x05d911538a95d955376b589a666578cb046d3307#code) accepts a value change above 2% only with a signature that recovers to a guardian.
- The [XAUSD vault](https://etherscan.io/address/0xd3dcb074c007deb82b511e263d15966a05e6ef92) counts 72,877 USDT as lent to this adapter.

## Reviewer notes

### Mechanism

setNav (MpcStrategyAdapter.sol 156-175, selector 0xd6764631) first requires the caller to hold NAV_REPORTER_ROLE. If the stored value (slot 5) is zero, or the change is at most 200/10000 of it (0x42e-0x456), the value is stored with no signature. Otherwise the deadline must be in the future, an EIP-712 digest is built over the new value, the old value, the deadline and a counter (slot 7, typehash pushed at 0x462), the 65-byte signature is recovered through the precompile with all remaining gas (60015afa at 0x1752), and the recovered address must hold GUARDIAN_ROLE. All roles have DEFAULT_ADMIN_ROLE as admin, held by two Safe 1.4.1 multisigs (2 of 3) at 0x8795c32b and 0xaefb371f. Guardians: 0xd373f360 (an EOA), 0xa8d731c5 and the Safe 0xaefb371f, whose own signature this check cannot take. Reporters: 0xa8d731c5 and both Safes. The account 0xa8d731c5 (EIP-7702 delegated) holds both roles, so its one key sends and signs a report: with a test key as guardian, a call from it records 145,754 USDT over 72,877. The vault's harvest and setNav are open only to its own strategy and reporter roles, which that account lacks. Rated LOW (exposure rubric): one team's Safes can give both roles to post-quantum accounts and revoke all present holders. Both guardian keys are also owners of both Safes, so whoever forges the two can undo that: the Safes need new owners too, before those keys can be forged. The path is live at the block: a value is stored, so a change above 2% takes the signature branch, and both guardian keys hold their role.

### Checks

- eth_getCode at block 26,700,000: 6,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x05d911538a95d955376b589a666578cb046d3307: verified, name MpcStrategyAdapter
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: its source is now verified and matches the bytecode reading; the stored value, the guardian and the admin Safes read at the block; LOW kept (exposure rubric, step 3: the signature is a second check on a report only the reporter sends).
- 2026-12-28: reason corrected for #5908: the reporter's account was called a second lock, but one ECDSA account holds both roles; LOW kept, since the admin Safes can replace it by a call and the vault books nothing on it alone.
- 2026-12-28: the card missed a holder of both roles, the Safe 0xaefb371f, and its fix left the old holders in place (#5908); LOW kept.
