---
id: tandemereum-cd9ea992-signed-shortcut-lost
format: 2
title: Tandemereum holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  name: tandemereum
  code: bytecode
  code_url: https://etherscan.io/address/0xcd9ea992803c5501dc771e12e0ff0259fc0d4666#code
  copies: 3
  family: f76698eaa46ea187bc5d7288b8c04753
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 213
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: code
  code: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  is: contract
  bytes: 3378
  says: the address runs its own 3,378 bytes of code, not a proxy
  for:
  - notes
- id: name
  call: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  fn: name()(string)
  is: tandemereum
  says: the token calls itself tandemereum
  for:
  - name
  - what
- id: symbol
  call: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  fn: symbol()(string)
  is: TANDEM
  says: the token's symbol is TANDEM
  for:
  - what
- id: supply
  call: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has its whole supply issued at this address
  for:
  - what
- id: permit-fn
  selector: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  has: 82805260015afa156103a657
  says: the code calls the ecrecover precompile at address 1 and forwards all remaining gas
  for:
  - evidence-1
  - what
- id: owner-eq
  bytecode: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  has: 5b508281146102f756
  says: the recovered address is compared with the owner argument and only an equal result goes on
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  has: 494e56414c49445f5349474e4552
  says: a failed match reverts with the INVALID_SIGNER error
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-ok
  call: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  data: '0xd505accf000000000000000000000000c6ed64addc4d82f24f54fa315666caa0ef65cb1700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000001cbfcd0b6f4ff98785b7d0124a1875a2d59aaf1ef2edf0cae54e526818bd5ba2873674e1b80f6c2adaa60911a43f9af6e2bf7b53fc419f09a973c5b3d5db0a8860'
  from: '0x0000000000000000000000000000000000000003'
  is: 0x
  says: a signature by one address for itself is accepted when another address sends it
  for:
  - evidence-1
  - what
- id: permit-allowance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000cd9ea992803c5501dc771e12e0ff0259fc0d46660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e4d505accf000000000000000000000000c6ed64addc4d82f24f54fa315666caa0ef65cb1700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000001cbfcd0b6f4ff98785b7d0124a1875a2d59aaf1ef2edf0cae54e526818bd5ba2873674e1b80f6c2adaa60911a43f9af6e2bf7b53fc419f09a973c5b3d5db0a886000000000000000000000000000000000000000000000000000000000000000000000000000000000cd9ea992803c5501dc771e12e0ff0259fc0d4666000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000c6ed64addc4d82f24f54fa315666caa0ef65cb17000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000de0b6b3a7640000'
  says: in one call, the permit sets the signer's allowance for the spender to the signed amount
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000000000001cbfcd0b6f4ff98785b7d0124a1875a2d59aaf1ef2edf0cae54e526818bd5ba2873674e1b80f6c2adaa60911a43f9af6e2bf7b53fc419f09a973c5b3d5db0a8860'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: INVALID_SIGNER
  says: the same signature is refused when the holder named in the call is another address
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0xcd9ea992803c5501dc771e12e0ff0259fc0d4666'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 7
  from: '0xC6Ed64aDdC4d82f24F54FA315666cAa0eF65CB17'
  is: true
  says: the holder's own direct approve call succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000120000000000000000000000000cd9ea992803c5501dc771e12e0ff0259fc0d4666000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044095ea7b30000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000000000000000cd9ea992803c5501dc771e12e0ff0259fc0d4666000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000007'
  says: in one call, approve sets the caller's own allowance to the given amount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the spec at the study''s pinned commit: ecrecover returns nothing once the recovered account has real code'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd9ea992, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: tandemereum (TANDEM), unverified code so the card is a candidate on bytecode evidence: permit compares
    ecrecover''s result with the owner argument, an empty recovery reverts INVALID_SIGNER, there is no ERC-1271
    selector and no second signed function, while approve is a genuine direct path, so a holder whose account takes
    real code loses only the permit. A permit signed by a fresh key is accepted at block 26,438,999 and the same
    signature for another holder reverts INVALID_SIGNER; one multicall showed permit then approve writing the allowance.
    Holders are shown, not enumerated: the Uniswap v4 PoolManager holds 999,343.74 TANDEM (99.93%) and one EOA holds
    23.645 TANDEM, and a full list would need the Transfer log from deployment, beyond the gateway''s 2,000-block
    scans. The EIP-8151 behaviour is the pinned spec, not a replay. The refuter agreed. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover's result with the owner argument and reverts INVALID_SIGNER on an empty recovery, no ERC-1271 selector or second signed function exists, and a direct approve sets the allowance."
  claims: "3a2e8444c01d5138deffa558232e32d265ae26286191012feed93b001ce33b82"
related: []
---

## What happens

tandemereum is an ERC-20 token: a holder sets a spender's allowance with an ECDSA permit anyone can send, or with its own approve call. Only the named holder's signature counts. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xcd9ea992803c5501dc771e12e0ff0259fc0d4666#code) recovers the signer with ecrecover and takes it only for the holder named in the call: one holder's signature sets its allowance, the same signature for another holder reverts.
- [approve](https://etherscan.io/address/0xcd9ea992803c5501dc771e12e0ff0259fc0d4666#code) sets the caller's own allowance without a signature.
- [The code](https://etherscan.io/address/0xcd9ea992803c5501dc771e12e0ff0259fc0d4666#code) has neither ERC-1271 signature check, so a holder with real code has no other way to sign.

## Reviewer notes

### Mechanism

Unverified code, 3,378 bytes, read from its disassembly and from calls at the block; it is not a proxy and the dispatcher has 15 selectors. permit (0xd505accf) decodes owner, spender, value, deadline, v, r and s, reverts PERMIT_DEADLINE_EXPIRED when the deadline is before the block timestamp, and builds the EIP-2612 digest from PERMIT_TYPEHASH 0x6e71edae and the contract's DOMAIN_SEPARATOR. The code's only external call is a STATICCALL to the ecrecover precompile at address 1 that forwards all remaining gas. It masks the result to an address and reverts INVALID_SIGNER when the result is zero or differs from the owner argument; otherwise it stores allowance[owner][spender] and emits Approval. approve (0x095ea7b3) stores allowance[msg.sender][spender] and returns true. Neither ERC-1271 selector is present, so a holder with real code has no contract-signature path here: under EIP-8151 the recovery returns nothing for such an account, while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither isValidSignature selector is in the runtime code, and permit takes only v, r and s.
- Ruled out: a fixed gas amount on the recovery: the only call instruction is the ecrecover STATICCALL, which forwards all remaining gas, so nothing fails for everyone at activation.
- Ruled out: another signed function: permit is the only function that recovers a signature; the code has one STATICCALL and no CALL, DELEGATECALL, CREATE or SELFDESTRUCT.
- Ruled out: a proxy or an implementation used alone: the address runs its own 3,378 bytes, the token's supply is issued here, and the dossier's 90-day read counts 213 calls, the last in block 26,093,952.
- Ruled out: a rated finding instead of a notice: the permit is checked in the same call that uses it, and the holder keeps approve, so nothing is locked.
- Ruled out: a signature another party checks later: permit is used in the same call, so it is not a voucher, a channel state or a fraud proof.
- Ruled out: a sender-gas-limits issue: the dossier holds no replay of a real transaction, and the code fixes no gas amount.
- Ruled out: the other two addresses that run this code: this card is this address's own; their state was not read here.
- Ruled out: project: nothing read names who runs this token; left empty.
- Ruled out: a real permit or approve transaction to cite: none was found without logs, so the path is shown by read-only calls at the block.

### Questions

- Who holds the token's supply, and does any holder's account already have real code? Listing holders needs event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
