---
id: contract-04014208-signed-shortcut-lost
format: 2
title: Project Demo-Ethereum holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit stops working once a holder's account has real code, but approve grants the same allowance,
  so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x040142086338908254d70b15848c5074c7d0bdc1'
  code: bytecode
  code_url: https://etherscan.io/address/0x040142086338908254d70b15848c5074c7d0bdc1#code
  proxy_of: '0xc157d0a87f425ddcdddc39a0d31bf20f0dc11929'
  copies: 4
  family: d3ffbce245702c95dbaa6aa487db9c3a
  upgradeable: 'yes'
  admin: '0x74575921da35834e4e9b610ee0df68fdc84eaa80'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x040142086338908254d70b15848c5074c7d0bdc1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd9409dEffcA74150958C5B5b3A111672121Da19e'
  - '0x000000000000000000000000000000000000dEaD'
  - 7
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x8c75dc6dd7549c6decf29118d6062cfe8c112e52ba4b03936d1f6d815a177800'
  - '0x10cd5158fd002465279819456173f4a55a9dac84cad7277c044ac589ca1f6c77'
  is: 0x
  says: a permit signed by the holder's key over this token's digest is accepted at this address
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x040142086338908254d70b15848c5074c7d0bdc1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that does not recover to the holder is refused with this reason
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x040142086338908254d70b15848c5074c7d0bdc1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xc157d0a87f425ddcdddc39a0d31bf20f0dc11929'
  is: true
  says: approve returns true for a caller that has code, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0xc157d0a87f425ddcdddc39a0d31bf20f0dc11929'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point for a holder whose account has real code
  for:
  - evidence-2
- id: ecdsa
  bytecode: '0xc157d0a87f425ddcdddc39a0d31bf20f0dc11929'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery path carries the secp256k1 half-order check of ECDSA recovery
  for:
  - what
- id: name
  call: '0x040142086338908254d70b15848c5074c7d0bdc1'
  fn: name()(string)
  is: Project Demo-Ethereum
  says: the token's own name, read from the proxy
  for:
  - what
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04014208, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy over a token whose ERC-2612 permit checks signer == owner, next to approve, which grants
    the same allowance from the caller with no signature. PQ-19 migration notice: a holder whose account takes real
    code loses the permit and keeps approve; the severity moves from the study''s LOW to INFORMATIONAL. The code
    has no verified source, so the card rests on bytecode and two calls at the block (a permit built over this token''s
    own digest is accepted, and one that recovers another address reverts); its EIP-712 domain has empty name and
    version hashes because the constructor wrote them in the implementation''s storage, which is a compatibility
    wart and not a fund-taking fault. No corrections; the refuter re-ran the permit and the direct approve.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a permit over this token's digest is accepted and one recovering another address reverts, while approve returns true from a caller with code and no ERC-1271 selector exists"
  claims: "e996e76c6f409ceb28bdc0c63161abc89cbe9fe94cfbb6de8bab3158745d4806"
related: []
---

## What happens

Project Demo-Ethereum's permit lets a holder grant an allowance with an off-chain ECDSA signature. It accepts the signature only when it recovers to the holder. Under EIP-8151 a holder whose account has real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- A permit signed over this token's digest is accepted at this address; one that does not recover to the holder reverts with ERC20Permit: invalid signature ([the token](https://etherscan.io/address/0x040142086338908254d70b15848c5074c7d0bdc1#code)).
- The code behind it has no ERC-1271 entry point, so a holder with real code is never asked; an EIP-7702 delegation still recovers ([implementation](https://etherscan.io/address/0xc157d0a87f425ddcdddc39a0d31bf20f0dc11929#code)).
- approve returns true for a caller with code and takes the allowance from the caller alone ([the token](https://etherscan.io/address/0x040142086338908254d70b15848c5074c7d0bdc1#code)).

## Reviewer notes

### Mechanism

The permit body at 0x2135 rejects a past deadline ("ERC20Permit: expired deadline"), consumes the owner's next nonce (0x30b5: _nonces[owner] in slot 0x25c, read, incremented, stored), builds the EIP-712 digest with PERMIT_TYPEHASH 0x6e71edae... (separator at 0x3b95 from the EIP712Domain typehash, the two name/version hashes in slots 0x228 and 0x229, chain id and address(this)), recovers through the ECDSA helper at 0x3c10 (s checked against the secp256k1 half order, then a staticcall to precompile 0x01 with the 0x80-byte input) and requires the recovered address to equal the owner (0x221f), else reverts "ERC20Permit: invalid signature"; on success it calls _approve (0x250f) with (owner, spender, value). approve (body at 0x09d2) takes _msgSender() (0x2506 to 0x31a8, the ERC-2771-aware sender) and calls the same _approve with only the zero-address checks, then returns true. Slots 0x228 and 0x229 are zero at the proxy (the implementation's constructor wrote them in its own storage), so the domain's name and version hashes are empty and a valid permit has to be signed over that digest; the separator still binds chain id and this address, which is how the accepted signature was built. The implementation's dispatch holds no 0x1626ba7e. The proxy delegates to 0xc157d0a8..., and both the permit and the approve calls above were made on the proxy itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: no recovery on the path: the permit entry point is live on the proxy, and a signature that does not recover to the holder is refused with the contract's own reason (permit-bad).
- Ruled out: a holder with real code asked through ERC-1271: the implementation has no isValidSignature selector (no-1271), and the permit compares the recovered address only.
- Ruled out: no direct alternative for the same act: approve takes the allowance from the caller alone and returns true for a caller that has code (approve-direct).
- Ruled out: an address that is not in use: this proxy is in use, with 4 transactions in the 90 days to the block (the tool's activity read); three other addresses run the same implementation and are rows of their own.
- Ruled out: a permit already dead for everyone: a permit signed over this token's own digest is accepted at the block (permit-ok), so the signed shortcut works today and only the recovery rule of the change removes it for a holder with real code.
- Ruled out: a relayed call through the ERC-2771 trusted forwarder: _msgSender() reads the sender from the forwarder's calldata, so that path does not go through this contract's recovery and is not what this card is about.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
