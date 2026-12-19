---
id: contract-1c4a02fe-signed-shortcut-lost
format: 2
title: Vault operators whose accounts take real code can no longer sign for it
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator moves its account to real code; it can still act for the vault by direct
  calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c4a02fec7bc0c17cbc4084b362b192e12171196'
  code: bytecode
  code_url: https://etherscan.io/address/0x1c4a02fec7bc0c17cbc4084b362b192e12171196#code
  proxy_of: '0xcc8e49cbaa10032a03952c6eefa2a219bccfb166'
  copies: 7
  family: f90e718bd6246ee3666e5cb98b6fd850
  upgradeable: 'yes'
  admin: '0x504880a43b14ca0a9536e758adcc330566776768'
value:
  usd: 5336
  basis: held
activity:
  txs_90d: 245
impact: liveness
action: Move operator work from signed vault messages to direct calls before an operator account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xcc8e49cbaa10032a03952c6eefa2a219bccfb166'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a083111561270957505f90506003612788565b604080515f8082526020820180845289905260ff881692820192909252606081018690526080810185905260019060a0016020604051602081039080840390855afa
  says: the implementation recovers a signer with the ecrecover precompile (address 1), forwarding all gas, after
    a low-s check
  for:
  - evidence-1
  - justification
  - what
- id: sigrole
  bytecode: '0xcc8e49cbaa10032a03952c6eefa2a219bccfb166'
  has: 5b5f805f6103d88585611912565b90925090505f8160048111156103f0576103f061376b565b1461040857506001600160e01b031991506104439050565b61041982630b135d3f60e11b611954565b61043657604051630782484160e21b815260040160405180910390fd5b50630b135d3f60e11b9150505b9291505056
  says: isValidSignature returns the ERC-1271 magic value only if the recovered signer is allowed selector 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: direct
  bytecode: '0xcc8e49cbaa10032a03952c6eefa2a219bccfb166'
  has: 612084336346217ad560e11b611954
  says: function 0x8c42f5aa checks the caller (CALLER) with the same permission routine
  for:
  - action
  - justification
  - what
- id: scheme
  call: '0x1c4a02fec7bc0c17cbc4084b362b192e12171196'
  fn: securitySchemeAddress()(address)
  args: []
  is: '0x0618275Ceadd535c315ebA326a8Cde50aa1f3382'
  says: the vault's security contract that holds roles and permissions
  for:
  - what
- id: oprole
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab028000000000000000000000000f0778f2b067f8dcb1d565f688ac301a82f1b7ba20000000000000000000000001c4a02fec7bc0c17cbc4084b362b192e12171196'
  is: '0x58a2f38e536ecd7c11fa95ec51a6dcb82a8c1f4c8a2cf276329c31b548fdde9b'
  says: the operator 0xf0778f2b... holds a role on this vault
  for:
  - evidence-2
  - justification
  - what
- id: permsig
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x0250e65e58a2f38e536ecd7c11fa95ec51a6dcb82a8c1f4c8a2cf276329c31b548fdde9b0000000000000000000000001c4a02fec7bc0c17cbc4084b362b192e121711961626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000001c4a02fec7bc0c17cbc4084b362b192e12171196'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that role may sign for the vault (selector 0x1626ba7e)
  for:
  - justification
  - what
- id: permdirect
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x0250e65e58a2f38e536ecd7c11fa95ec51a6dcb82a8c1f4c8a2cf276329c31b548fdde9b0000000000000000000000001c4a02fec7bc0c17cbc4084b362b192e121711968c42f5aa000000000000000000000000000000000000000000000000000000000000000000000000000000001c4a02fec7bc0c17cbc4084b362b192e12171196'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same role may call 0x8c42f5aa directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opcode
  code: '0xf0778f2b067f8dcb1d565f688ac301a82f1b7ba2'
  is: empty
  says: the operator account has no code at the block
  for:
  - justification
- id: optx
  tx: '0xe56df737afcb134070b8dbfbd62de0cf45e3886cf090d57d8f62f960d0d2b02d'
  to: '0x1c4a02fec7bc0c17cbc4084b362b192e12171196'
  ok: true
  says: the operator called 0x8c42f5aa on the vault directly and it succeeded
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1c4a02fe-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate on bytecode. The vault proxy (implementation
    0xcc8e49cb) answers ERC-1271 for itself by recovering a 65-byte ECDSA signature and checking the signer''s role
    in its registry 0x0618...3382, never asking a signer with code; the operator 0xf0778f2b (no code) may also call
    0x8c42f5aa directly to run a batch from the vault, and did (tx 0xe56df737). The rotate-signer row of this address
    is covered by this one. Team and whose stay open. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers with ecrecover then requires the signer's role to allow 0x1626ba7e (recover, sigrole); the same role may call batched 0x8c42f5aa directly (permdirect, optx)"
  claims: "d932766f6fa4599dae98a2e403760862cc57d84bf9a851aee48a218e09269e70"
related: []
---

## What happens

This vault answers other contracts' signature checks by recovering an ECDSA signer and checking that it holds a role allowed to sign. An operator whose account takes real code stops counting (an EIP-7702 delegation still works); it can still act by direct calls.

## Evidence

- The vault's [code](https://etherscan.io/address/0xcc8e49cbaa10032a03952c6eefa2a219bccfb166#code) is unverified; its signature check recovers an ECDSA signer and checks that signer's role.
- The operator that holds the signing role also calls the vault directly, as in [this transaction](https://etherscan.io/tx/0xe56df737afcb134070b8dbfbd62de0cf45e3886cf090d57d8f62f960d0d2b02d).

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 proxy. isValidSignature(bytes32,bytes) (handler at 0x3cb) runs an OpenZeppelin-style tryRecover on the raw hash (65-byte signature, low-s check, precompile 0x01 called with all gas, at 0x26d4), returns 0xffffffff when recovery fails, then calls the permission routine at 0x1954 with the recovered address and selector 0x1626ba7e; it reverts unless permitted and returns the ERC-1271 magic value. The routine asks the security contract stored in slot 6 (securitySchemeAddress) for the account's role for this vault (selector 0x918ab028(account, this)), falls back to a global role (account, 0), then asks 0x0250e65e(role, this, selector, this). The same routine is called with CALLER in the direct functions, including 0x8c42f5aa (handler at 0x2074), which the operator uses to run batched actions. At the block the EOA 0xf0778f2b067f8dcb1d565f688ac301a82f1b7ba2 holds role 0x58a2f38e... on this vault, which is allowed both 0x1626ba7e and 0x8c42f5aa. The owner 0xca51d2cd... is a contract and could never be recovered.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the signer: the signature handler goes straight from recovery to the role check (bytes at 0x3cb-0x449).
- Ruled out: a fixed gas amount: the precompile call passes GAS (bytes at 0x2709-0x274b), so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: an unused address: the operator called it 245 times in the 90 days to the block, the latest in the cited transaction.
- Ruled out: a key that is already a contract: the operator 0xf0778f2b... has no code at the block.

### Questions

- Which team runs this vault and its security contract 0x0618275ceadd535c315eba326a8cde50aa1f3382? Nothing verified names it.
- Whose money the vault's USDC is (the owner 0xca51d2cd..., a contract, or users behind it) is not established.
- Whether any outside protocol relied on this vault's signatures in practice is not established; the latest three transactions made no recovery here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
