---
id: contract-ed2a9b73-rotate-signer-before-migrating
format: 2
title: "Paymaster accepts only a signer key fixed in its code"
status: confirmed
severity: INFORMATIONAL
justification: "A signer key fixed in code validates sponsorship; if that account takes real code, sponsorship stops."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xed2a9b7345ed6ff99f5b1087ffcf281b4a015069"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/adcdfc29a9ca6e12d098cae4add65c9f7821b7c675e92cc544968a221e544813.sol
  proxy_of:
  copies: 1
  family: 
  upgradeable: "no"
  admin: "0x6974b7f66594617db65801ec1cb29119e0167fc2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: "Deploy a new paymaster with a new signer key before the signer's account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0xed2a9b7345ed6ff99f5b1087ffcf281b4a015069"
  fn: "validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(bytes,uint256)"
  says: "the code has validatePaymasterUserOp"
  for: [what, evidence-1]
- id: key-code
  bytecode: "0xed2a9b7345ed6ff99f5b1087ffcf281b4a015069"
  has: "918792ed78e1b18a6a27f2159b8eb6e60ebc00e9"
  says: "the runtime code carries the signer address 918792ed78e1b18a6a27f2159b8eb6e60ebc00e9"
  for: [what, evidence-2, justification, action]
- id: key-getter
  call: "0xed2a9b7345ed6ff99f5b1087ffcf281b4a015069"
  data: "0xf413bdb3"
  is: "0x000000000000000000000000918792ed78e1b18a6a27f2159b8eb6e60ebc00e9"
  says: "quoteSigner() returns the signer key at the block"
  for: [what, evidence-2]
- id: signer-code
  code: "0x918792ed78e1b18a6a27f2159b8eb6e60ebc00e9"
  is: empty
  says: "the signer account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the runtime code embeds the quote signer quoteSigner() returns and the signer has no code; sponsored users submit its quotes and cannot make it vouch: third-party holds"
  claims: "12b3b9019f024c1c038a2bed9dba05d6cbabbd28e08ca8053eeb1f36453a4fc7"
related: []
---

## What happens

An ERC-4337 paymaster: validatePaymasterUserOp recovers the signature with ECDSA and accepts sponsorship only when it equals the signer key fixed in its code. If that signer's account takes real code, the paymaster refuses every operation.

## Evidence

- [validatePaymasterUserOp](code/adcdfc29a9ca6e12d098cae4add65c9f7821b7c675e92cc544968a221e544813.sol) recovers the signature with ecrecover and compares it with the signer key fixed in the code.
- quoteSigner() returns the fixed key [0x9187…00e9](https://etherscan.io/address/0x918792ed78e1b18a6a27f2159b8eb6e60ebc00e9) at the block.
- [The signer account](https://etherscan.io/address/0x918792ed78e1b18a6a27f2159b8eb6e60ebc00e9) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validatePaymasterUserOp at selector 0x52b7512c reaches the ecrecover precompile and compares the recovered address with the signer key 0x918792ed78e1b18a6a27f2159b8eb6e60ebc00e9 embedded in the runtime code; quoteSigner() returns the same address. The key is written into the runtime code, so only a new deployment replaces it. Under EIP-8151 the recovery returns no address once the signer's account has real code, so every operation is refused. The users whose operations it sponsors lose: they submit the signer's quote signature and cannot make the signer's account vouch.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block; the key address appears in the code and the getter returns it on chain.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
- 2026-12-20: #3851: confirmed.
