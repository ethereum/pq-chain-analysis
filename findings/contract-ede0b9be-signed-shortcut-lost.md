---
id: contract-ede0b9be-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; a direct approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  code: bytecode
  code_url: https://etherscan.io/address/0xede0b9bedb5c81347f23e071fb5357144230edb6#code
  copies: 2
  family: 49aa3b6c3888638433603923965929fb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that permit stops for accounts that take real code, and that a direct approve keeps working.
evidence_level: bytecode
checks:
- id: runs
  code: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  is: contract
  bytes: 3571
  says: the address runs 3,571 bytes of real code, not a delegation
  for:
  - evidence-1
- id: permit
  selector: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - justification
  - what
- id: typehash
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit(owner,spender,value,nonce,deadline) typehash
  for:
  - what
- id: approve
  selector: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  fn: approve(address,uint256)
  says: the code dispatches approve, the direct call for the same allowance
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: deadline
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 84421161024f57
  says: permit jumps to its expiry revert when the block time is past the deadline
  for:
  - notes
- id: expired
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 5b8463313c898160e11b5f5260045260245ffd
  says: that revert is ERC2612ExpiredSignature(deadline)
  for:
  - notes
- id: nonce
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 875f52600760205260405f2090815491600183019055
  says: permit reads the owner's nonce at mapping slot 7 and stores it plus one
  for:
  - notes
- id: recover
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 5b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411610d3e579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15610d33575f516001600160a01b03811615610d2957905f905f9056
  says: the recovery bounds s, calls precompile 1 with all gas and flags a zero result
  for:
  - what
- id: zero
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 5b60018103610d725763f645eedf60e01b5f5260045ffd
  says: a zero recovery reverts with ECDSAInvalidSignature
  for:
  - notes
- id: compare
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 5b6001600160a01b031684810361023857506102369350610aa4565b005b84906325c0072360e11b5f5260045260245260445ffd
  says: permit approves only if the recovered address equals the owner, else ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 5b34610119576040366003190112610119576102cc6106b961089f565b6024359033610aa456
  says: approve calls the same internal approve with the caller as owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-guards
  bytecode: '0xede0b9bedb5c81347f23e071fb5357144230edb6'
  has: 5b6001600160a01b031690811561060e576001600160a01b03169182156105fb5760207f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b92591835f526001825260405f20855f5282528060405f2055604051908152a356
  says: internal approve checks only nonzero owner and spender, then sets the allowance
  for:
  - action
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ede0b9be, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: permit reverts unless the recovered signer is the named
    holder, with no ERC-1271 path and no pause, beside approve for the caller. Re-rated from LOW to INFORMATIONAL
    (PQ-19), a migration notice; a candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts unless the recovered signer is the named holder, no ERC-1271 (compare, no1271); approve sets the allowance for the caller with only zero-address guards (approve-call, approve-guards)"
  claims: "d51407a82043e884a191a3c23c95fe0bd7cfcfbd057198552bae05b4f3ca8906"
related: []
---

## What happens

This token lets a holder set an allowance by an ECDSA-signed permit or by calling approve directly. Permit requires the signer to be the holder named in the call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- The [unverified code](https://etherscan.io/address/0xede0b9bedb5c81347f23e071fb5357144230edb6#code) reverts permit unless the recovered signer is the named holder; approve sets it for the caller.

## Reviewer notes

### Mechanism

permit (0xd505accf) is non-payable and reverts with ERC2612ExpiredSignature when the block time is past the deadline. It reads the owner's nonce from the mapping at slot 7 and stores it plus one, hashes the standard EIP-2612 Permit struct, and builds the EIP-712 digest from a domain separator held in immutables, with no storage read. The recovery rejects an s above half the curve order, calls the precompile with all remaining gas and turns a zero result into ECDSAInvalidSignature. The recovered address is masked and subtracted from the owner argument; any difference reverts with ERC2612InvalidSigner(signer, owner), otherwise the shared internal approve runs. That internal approve reverts only when the owner or the spender is the zero address, writes the allowance mapping at slot 1 and emits Approval. approve (0x095ea7b3) is non-payable and calls the same internal approve with the caller as owner. Neither path reads a pause, blacklist or owner flag: the only storage they touch is the nonce and the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner, while approve sent from the owner's own account still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount given to the precompile: the recovery passes all remaining gas (GAS before STATICCALL to address 1).
- Ruled out: a stateful guard on permit or approve (pause, blacklist, owner switch): the permit and approve bodies read only the nonce and write only the nonce and the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
