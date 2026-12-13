---
id: contract-499d1a5a-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: candidate
severity: INFORMATIONAL
justification: Works until a holder moves to real code; that holder loses only permit and can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x499d1a5a953b4c517483fa8c6172e6bc621ffdba'
  code: bytecode
  code_url: https://etherscan.io/address/0x499d1a5a953b4c517483fa8c6172e6bc621ffdba#code
  proxy_of: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  copies: 2
  family: 0412a3bfbd255cbbef86d0a804e64b73
  upgradeable: 'yes'
  admin: '0xb8f5a331a284055e8ecb33e909f9007363f7f197'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve still works for them.
evidence_level: bytecode
checks:
- id: permit-entry
  bytecode: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  has: 63d505accf146109d357
  says: the dispatcher sends permit(address,address,uint256,uint256,uint8,bytes32,bytes32) to its code at 0x09d3
  for:
  - evidence-1
  - what
- id: permit-ecdsa
  bytecode: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  has: 5b8342111561263e5760405163313c898160e11b815260048101859052602401610d09565b5f7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c988888861266c8c6132ff565b6040805160208101969096526001600160a01b0394851690860152929091166060840152608083015260a082015260c0810186905260e0016040516020818303038152906040528051906020012090505f6126c682613330565b90505f6126d58287878761335c565b9050896001600160a01b0316816001600160a01b03161461271c576040516325c0072360e11b81526001600160a01b0380831660048301528b166024820152604401610d09565b6127278a8a8a6128e656
  says: permit checks the deadline and nonce, recovers the signer with ECDSA, reverts unless it is the owner, then
    approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-entry
  bytecode: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  has: 63095ea7b31461049657
  says: the dispatcher sends approve(address,uint256) to its code at 0x0496
  for:
  - evidence-2
  - what
- id: approve-direct
  bytecode: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  has: 5b5f33610ca18185856128e6565b506001939250505056
  says: approve calls the same internal approve as permit, with the caller as owner and no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip3009-1271
  bytecode: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  has: 5b5f836001600160a01b03163b5f03613c6e575f80613c2e8585613fb456
  says: the EIP-3009 signature checker recovers with ECDSA only when the signer has no code, and otherwise jumps
    to its ERC-1271 call
  for:
  - notes
- id: erc1271-call
  bytecode: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  has: 630b135d3f60e11b17
  says: the code builds the ERC-1271 isValidSignature selector (0x1626ba7e, stored shifted) for that call
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128'
  has: 60019060a0016020604051602081039080840390855afa
  says: the call to the recovery precompile (address 1) passes all remaining gas
  for:
  - notes
- id: supply
  call: '0x499d1a5a953b4c517483fa8c6172e6bc621ffdba'
  fn: totalSupply()(uint256)
  is: 250001000000
  says: the token has a non-zero supply at the block, so it has holders who can use permit
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-499d1a5a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code behind an upgradeable proxy, read from its bytes: permit recovers with ECDSA
    only and reverts unless the owner, beside approve for the caller; its transfer authorizations ask signers with
    code through ERC-1271. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a candidate at bytecode
    level. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless owner (permit-ecdsa); approve calls the same internal approve for the caller (approve-direct); supply nonzero (supply)"
  claims: "e0af28686a668b666ffc437abb90dade28ed4d51354eaf840ccc2ea021529ae9"
related: []
---

## What happens

This token lets a holder approve a spender with a signed permit, checked with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128#code) recovers the signer with ECDSA and reverts unless it is the owner; it asks no contract.
- [approve](https://etherscan.io/address/0x8cf1770b77b64cc150e98c3e3127dc0b44c4f128#code) sets the caller's allowance through the same internal step as permit, with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code 0x8cf1...f128; offsets below are in that code. permit (0xd505accf, entry 0x09d3 -> 0x261a) reverts when the deadline has passed, builds the EIP-2612 struct hash (OpenZeppelin permit typehash) with the owner's nonce, which it increments (0x32ff), takes the EIP-712 digest (0x3330) and calls ECDSA.recover(digest, v, r, s) (0x335c), which calls the precompile at 0x38fd with all remaining gas and reverts on a failed recovery. The result must equal the owner argument, else it reverts with ERC2612InvalidSigner; it then calls the internal approve at 0x28e6. No flag, pause or blocklist guards this path; the deadline and the nonce are its only guards. approve (0x095ea7b3, entry 0x0496 -> 0x0c94) calls the same 0x28e6 with the caller as owner. The precompile has one other caller (0x3fd9), reached only from the signature checker at 0x3c10, which runs ECDSA only when the signer has no code and otherwise calls isValidSignature (ERC-1271) on the signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the only call to the precompile passes all remaining gas.
- Ruled out: the EIP-3009 functions (transfer, receive and cancel by authorization, in both signature forms): their checker asks a signer that has code through ERC-1271, so EIP-8151 does not change them.
- Ruled out: an ERC-1271 path in permit: its recovery is the only caller of the reverting ECDSA routine, and nothing checks the owner's code.

### Questions

- Whose money is at stake: who holds this token's supply at the block, users or the operator?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
