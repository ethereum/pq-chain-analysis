---
id: contract-f577c8b3-signed-shortcut-lost
format: 2
title: Staging Agora permit stops working for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way to approve, by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  code: bytecode
  code_url: https://etherscan.io/address/0xf577c8b3e22a34153fcc570f98104d4914bccff7#code
  proxy_of: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  copies: 1
  upgradeable: 'yes'
  admin: '0x929b81baa889afaf8105506aa7cd47df40c9a08c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that they can still approve by calling
  approve from the account.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  is: contract
  bytes: 1134
  says: this address runs 1,134 bytes of contract code at the block
  for:
  - evidence-1
- id: impl-slot
  storage: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  says: the proxy names this implementation in its EIP-1967 slot
  for:
  - evidence-1
- id: impl-code
  code: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  is: contract
  bytes: 7309
  says: the implementation holds 7,309 bytes of contract code at the block
  for:
  - evidence-1
- id: permit-fn
  selector: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code carries the ERC-2612 permit selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  fn: approve(address,uint256)
  says: the code carries a direct approve selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: typehash
  bytecode: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 permit type hash is in the runtime code
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: a staticcall to precompile 0x01 given all remaining gas
  for:
  - evidence-1
  - what
- id: erc1271
  bytecode: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  has: '0x1626ba7e'
  says: the code builds the ERC-1271 isValidSignature selector for signers that have code
  for:
  - notes
- id: permit-ok
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4f37b317389048bb6a3ff2ac5f0e112462186223'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 28
  - '0xd4ac4fbb3b55d055cd956371377c64f19a8db38c18696de85cfd00c43e557b54'
  - '0x256702da1dff512052227fae77e7592151e08e30f3f98e95c379ed35f82fd39f'
  is: null
  says: a valid permit signature for the holder is accepted
  for:
  - evidence-1
  - what
- id: permit-code-owner
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4f37b317389048bb6a3ff2ac5f0e112462186223'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 28
  - '0xd4ac4fbb3b55d055cd956371377c64f19a8db38c18696de85cfd00c43e557b54'
  - '0x256702da1dff512052227fae77e7592151e08e30f3f98e95c379ed35f82fd39f'
  override:
    '0x4f37b317389048bb6a3ff2ac5f0e112462186223':
      code: '0x00'
  is: null
  says: the same permit is accepted today with code at the holder's account
  for:
  - evidence-2
  - justification
  - what
- id: permit-wrong-owner
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 28
  - '0xd4ac4fbb3b55d055cd956371377c64f19a8db38c18696de85cfd00c43e557b54'
  - '0x256702da1dff512052227fae77e7592151e08e30f3f98e95c379ed35f82fd39f'
  reverts_with: '0x4b800e46'
  says: the recovered address is compared with the holder argument and a mismatch is refused
  for:
  - evidence-1
  - what
- id: permit-stub
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x1111111111111111111111111111111111111111'
  - 12345
  - 2000000000
  - 28
  - '0xd4ac4fbb3b55d055cd956371377c64f19a8db38c18696de85cfd00c43e557b54'
  - '0x256702da1dff512052227fae77e7592151e08e30f3f98e95c379ed35f82fd39f'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts_with: '0x4b800e46'
  says: permit is refused even when the holder's code answers ERC-1271, so it never asks the account
  for:
  - notes
- id: approve-direct
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 777
  from: '0x93d2176155f28e9b4233249a3dcb2c1595a9ff31'
  is: true
  says: an account that has code sets its own allowance by calling approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cancel-stub
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: cancelAuthorization(address,bytes32,bytes)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x631626ba7e60e01b5f5260205ff3'
  is: null
  says: an authorization is accepted on the account's ERC-1271 answer alone
  for:
  - notes
- id: cancel-nocode
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: cancelAuthorization(address,bytes32,bytes)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xe24f24e4'
  says: the same authorization is refused without that code, so an account with no code is recovered
  for:
  - notes
- id: token-name
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: name()(string)
  is: Staging Agora USD
  says: the token at this address is Staging Agora USD
  for:
  - what
- id: supply
  call: '0xf577c8b3e22a34153fcc570f98104d4914bccff7'
  fn: totalSupply()(uint256)
  is: 14395902299999
  says: the token has a supply of 14,395,902.999999 at the block
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f577c8b3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy 0xf577c8b3 (1,134 bytes, EIP-1967 to an unverified implementation, the address in use with
    a live supply): permit recovers with ECDSA over the ERC-2612 digest and compares the recovered address with
    the holder argument, reverting with the token''s own invalid-signer error otherwise, while approve sets the
    allowance directly and works from a code-bearing caller; no ERC-1271 path exists. Kept PQ-19, INFORMATIONAL,
    bytecode: a holder whose account takes real code loses only the signed shortcut. Fix: call approve directly
    after migrating. The refuter agreed.'
- who: "reader-70"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation slot, permit's selector and its digest and comparison, a permit accepted for its holder and refused under another, a permit refused with an ERC-1271 stub at the holder, a direct approve from a code-bearing caller, the zero-recovery revert, and the supply read at the proxy. PQ-19 INFORMATIONAL follows: only the signed shortcut is lost, by the holder's own migration."
  claims: "3b1b5fc42774409016127f6d3b096edd95d290b37986621df1047d62c82bc2d0"
related: []
---

## What happens

A holder approves a spender with a signed permit, which recovers the holder's address and requires it to match the holder named in the call. An account with real code makes that recovery come back empty, so permit stops; approve called from the account still works, and a delegation keeps permit.

## Evidence

- [The token](https://etherscan.io/address/0xf577c8b3e22a34153fcc570f98104d4914bccff7#code) runs 0x93d21761's code, whose permit recovers the holder's signature with ECDSA and compares it with the holder argument.
- [The same code](https://etherscan.io/address/0x93d2176155f28e9b4233249a3dcb2c1595a9ff31#code) accepts a valid permit today even when the holder's account has code, which is what the change stops.
- [approve](https://etherscan.io/address/0xf577c8b3e22a34153fcc570f98104d4914bccff7#code) returns true when called from an account that has code, so the direct path stays open.

## Reviewer notes

### Mechanism

The code is unverified, so this reads the runtime bytecode behind the proxy. permit (0xd505accf) builds the EIP-2612 struct with the permit type hash in the code and the domain separator the token reports, takes the holder's nonce, hashes the struct and calls an ECDSA recover helper that staticcalls ecrecover with all remaining gas; the recovered address is compared with the holder argument and a mismatch reverts with ERC2612InvalidSigner. approve (0x095ea7b3) sets the caller's allowance with no signature. The EIP-3009 functions (transferWithAuthorization 0xcf092995, receiveWithAuthorization 0x88b7ab63, cancelAuthorization 0xb7b72899) check the signature through a helper that branches on the signer's EXTCODESIZE: an account with code is asked through ERC-1271 (0x1626ba7e) and only an account without code is recovered, so those paths do not depend on the change. Under EIP-8151 the precompile returns nothing for a recovered account whose raw code is not a delegation indicator, so permit fails for that holder; an account with a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for permit: a call with the holder's account replaced by code that answers ERC-1271 is still refused (permit-stub), so permit never asks the holder's code.
- Ruled out: The token's EIP-3009 authorization functions: they ask a signer that has code through ERC-1271, so a garbage signature is accepted with that code in place (cancel-stub) and refused without it (cancel-nocode); only permit recovers unconditionally.
- Ruled out: A fixed gas amount on the recovery: the staticcall to ecrecover is given all remaining gas (recover), so the higher recovery price cannot make it fail.
- Ruled out: A signature another party relies on and the contract checks later: permit is checked in the call that uses it and the token keeps no signature for a later check.
- Ruled out: An unused address: the proxy is the token in use, with the name Staging Agora USD and a supply of 14,395,902.999999 at the block (token-name, supply); the implementation 0x93d21761 was never set up on its own and is a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
