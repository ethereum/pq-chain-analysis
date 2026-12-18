---
id: contract-b2a33a9b-rotate-signer-before-migrating
format: 2
title: Verifier key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the verifier's account takes real code, and an admin account can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the contract's admin call setVerifier with a new key before the verifier's account takes real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  has: ffffffffffffffffffffffffffffffffffffffff806002541691160361115a57
  says: the recovered address is compared with the low 20 bytes of storage slot 2 and a mismatch jumps away from
    the success path
  for:
  - evidence-1
  - justification
  - what
- id: eip191
  bytecode: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332000000005f52
  says: the signed hash is wrapped with the Ethereum signed message prefix
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  has: 5260015afa15
  says: a staticcall to address 1 (ecrecover) forwards all gas
  for:
  - evidence-1
  - what
- id: wrong
  bytecode: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  has: 57726f6e67207369676e6174757265
  says: the code holds the revert text "Wrong signature"
  for:
  - evidence-1
  - what
- id: verifier
  call: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  fn: verifier()(address)
  is: '0x95a67a1d281adf03c3a121db95113a2536103687'
  says: the stored verifier key
  for:
  - evidence-1
  - what
- id: verifier-eoa
  code: '0x95a67a1d281adf03c3a121db95113a2536103687'
  is: empty
  says: the verifier is an account with no code
  for:
  - what
- id: setver
  selector: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  fn: setVerifier(address)
  says: the contract has setVerifier(address)
  for:
  - action
  - evidence-2
  - justification
- id: setter-admin
  call: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  data: '0x5437988d00000000000000000000000095a67a1d281adf03c3a121db95113a2536103687'
  from: '0x2fe55cd240e5b4ac7697c6b05bf025977340c280'
  is: 0x
  says: a call to setVerifier from the admin account succeeds
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  data: '0x5437988d00000000000000000000000095a67a1d281adf03c3a121db95113a2536103687'
  from: '0x6d9bf10f4b33f93970e1ec046fa56035597ed8b2'
  reverts_with: '0xe2517d3f'
  says: a call to setVerifier from another account reverts with the access-control error
  for:
  - action
  - evidence-2
  - justification
- id: admin-role
  call: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2fe55cd240e5b4ac7697c6b05bf025977340c280'
  is: true
  says: 0x2fe5... holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: treasury-eoa
  nonce: '0x2fe55cd240e5b4ac7697c6b05bf025977340c280'
  is: 4
  says: the admin account has sent 4 transactions
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: tx
  tx: '0x282029f6718315c71a9ac4dc647600d5476229e5663cd12d3f7051519e71cd28'
  to: '0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2'
  ok: true
  says: a call to the entry function succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b2a33a9b, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verifier key must be replaced before its account takes real code. Its entry function reverts unless
    an ECDSA signature recovers to the stored verifier key. If the verifier''s account takes real code, no signature
    passes; an EIP-7702 delegation keeps working. The contract is not paused and holds no ETH. Have the contract''s
    admin call setVerifier with a new key before the verifier''s account takes real code. INFORMATIONAL PQ-17 (candidate),
    kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its entry function reverts unless an ECDSA signature recovers to the stored verifier key. If the verifier's account takes real code, no signature passes; an EIP-7702 delegation keeps working. The contract is not paused and holds no ETH.

## Evidence

- [The bytecode](https://etherscan.io/address/0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2#code) recovers the signer with ECDSA, compares it to the stored verifier and reverts with "Wrong signature".
- [setVerifier](https://etherscan.io/address/0xb2a33a9b640d8e2283c2fc3dced400f07ed347a2#code) replaces the key. An admin account that has sent transactions can call it; other callers revert.
- [This transaction](https://etherscan.io/tx/0x282029f6718315c71a9ac4dc647600d5476229e5663cd12d3f7051519e71cd28) called the entry function and succeeded.

## Reviewer notes

### Mechanism

From the bytecode (disassembled; the code is not verified). The entry function (selector 0x23240621) hashes its arguments, wraps the hash with the Ethereum signed message prefix and calls the ecrecover precompile (address 1, all gas forwarded) through an OpenZeppelin-style tryRecover. The result is compared with the low 20 bytes of storage slot 2, the verifier; a mismatch jumps to the revert with "Wrong signature". Nothing asks the signer for ERC-1271: the only other staticcall goes to the hard-coded Uniswap V2 router. setVerifier(address) (0x5437988d) writes slot 2 and requires DEFAULT_ADMIN_ROLE (AccessControl members mapping at the standard slot). At the block the verifier is 0x95a6..., an account with no code and no sent transactions; 0x2fe5... (the treasury) is an EOA with 4 transactions and holds DEFAULT_ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with real code: isValidSignature(bytes32,bytes) is absent from the code, and the only staticcalls go to the router and to the ecrecover precompile (disassembly read).
- Ruled out: a fixed gas amount at the recovery: the staticcall to address 1 passes GAS (all gas), so this is not a fixed-gas row.
- Ruled out: the setter being unreachable: an admin account with 4 transactions holds the admin role and a call from it to setVerifier succeeds; a call from another account reverts with the access-control error. Other holders of the role are not known (needs RoleGranted logs).
- Ruled out: key state: the verifier is not a contract and has sent nothing at the block; a key that has never sent is presumed live. Who holds it is not shown.
- Ruled out: a dormant or closed path: not paused at the block (paused() false); 1 call in the 90 days to the block. The contract holds no ETH, so nothing is at stake in the contract itself.
- Ruled out: an unsigned route to the entry function's work: none seen in the dispatch table (disassembly read, not re-runnable).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
