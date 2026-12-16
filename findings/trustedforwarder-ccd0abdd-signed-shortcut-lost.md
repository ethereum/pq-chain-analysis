---
id: trustedforwarder-ccd0abdd-signed-shortcut-lost
format: 2
title: Signers whose accounts take real code lose this relayed-call path
status: candidate
severity: INFORMATIONAL
justification: The signed path stops for a signer whose account takes real code; direct calls keep working and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  name: TrustedForwarder
  code: bytecode
  code_url: https://etherscan.io/address/0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa#code
  copies: 28
  family: 3e2d9ce393941a4f24f6c4a915403d98
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move any signing that uses this relayer to direct calls on its targets before the signing account takes
  real code.
evidence_level: bytecode
checks:
- id: code-runs
  code: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  is: contract
  bytes: 6692
  says: real code, 6,692 bytes, runs at the address itself (no delegation)
  for:
  - evidence-1
- id: sel-verify
  selector: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  fn: verify((address,address,uint256,uint256,uint48,bytes,bytes))
  says: the signed-request check entry point is in the code
  for:
  - what
- id: sel-execute
  selector: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  fn: execute((address,address,uint256,uint256,uint48,bytes,bytes))
  says: the execute entry point is in the code
  for:
  - what
- id: th-forward
  bytecode: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  has: '0x7f96328b83274ebc7c1cf4f7a3abda602b51a78b7fa1d86a2ce353d75e587cac'
  says: the forward request's EIP-712 type hash is in the code
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector is absent: the relayer never asks a signer''s contract'
  for:
  - what
- id: domain-name
  call: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TrustedForwarder
  - '1'
  - 1
  - '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: 'the chain reports the domain: name TrustedForwarder, version 1, chain id 1, verifying contract itself'
  for:
  - name
- id: revert-signer
  call: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  fn: execute((address,address,uint256,uint256,uint48,bytes,bytes))
  args:
  - - '0xbdb5EDE997a5135F77A955DCf7827fA518b7aEf6'
    - '0x000000000000000000000000000000000000dEaD'
    - '0'
    - '300000'
    - '281474976710655'
    - 0x
    - '0x798e203fd6088dc3fc1155b2a1c4eefa8757af9ea60e1140a7ea3ecc0b64507a551adbdbbadd40e7a97b598743d6bd23599ab7623e84baf9b34b2bbf0ddefda21b'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x600160005260206000f3'
  reverts_with: '0xc845a056'
  says: with the target's trust stubbed, a request whose signature recovers elsewhere is refused, naming the recovered
    address and the from
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: valid-sig
  call: '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  fn: verify((address,address,uint256,uint256,uint48,bytes,bytes))(bool)
  args:
  - - '0x4a62316623ad457F02cDC5D997deD67a383EC569'
    - '0x000000000000000000000000000000000000dEaD'
    - '0'
    - '300000'
    - '281474976710655'
    - 0x
    - '0xa44f6b936a73b6b7270f2fa67511c79ff61607ba2c36d01ab7f0911a939360fa4a11c1b487f922e45719f1f32f68fc225f3710ff2b219b3100dcc599244cdb501c'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x600160005260206000f3'
  is: true
  says: with the target's trust stubbed, a signature over the reported EIP-712 domain and the signer's nonce is accepted
  for:
  - notes
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa'
  is: 0
  says: the relayer holds no ether (Multicall3 read at the block)
  for:
  - justification
- id: ref-oz
  ref: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/932fddf69a699a9a80fd2396fd1a2ab91cdda123/contracts/metatx/ERC2771Forwarder.sol
  says: 'the reference implementation: it recovers the request''s signer and reverts unless it is the request''s
    from'
  for:
  - evidence-3
- id: ref-eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151: ecrecover returns nothing when the recovered account has real code; an EIP-7702 delegation still
    recovers'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ccd0abdd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — OZ v5.0.0 ERC2771Forwarder matched by typehash and error selectors,
    the from-match guard proven live (wrong-signer reverts 0xc845a056, fresh keyless-signer request passes), direct
    calls open; use and trusting targets left as the card''s questions.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks re-ran clean at the block: the unverified code is matched to OZ v5.0.0's ERC2771Forwarder by type hash and error selectors against the reference source, the from-match guard is proven live by the stubbed-trust wrong-signer revert and the refuter's fresh keyless-signer request that passes, and the name rests on the contract's own EIP-712 domain string."
  claims: "168da2226c5688eb5322cfbe6cd6a4e2884614158aa5afd7a6ec39b0b7927189"
- who: "skylenet:T-01a27777-1e25-742d-b384-380ca954f808, deepseek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the corrected card holds: the separator in the code is the reported domain's and a signature over it and the signer's nonce passes verify (valid-sig), while a mismatch is refused (revert-signer)"
  claims: "f18f522aa3018c96e8c85d4399d4a10ae57f7823edb566242556344d7037a35c"
related: []
---

## What happens

The relayer forwards a signed call, recovering its signer and refusing the request unless the signer is the request's own from. A signer whose account takes real code stops recovering (an EIP-7702 delegation still recovers), so its requests stop passing; a direct call to the target still works.

## Evidence

- The request's type hash and the invalid-signer error are in the code at [the address](https://etherscan.io/address/0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa#code).
- Its guard is live: with the target's trust stubbed, a request whose signature recovers to another address is refused with the error naming both addresses ([code](https://etherscan.io/address/0xccd0abdd65a4cdbd65f1861174296e659f1b4eaa#code)).
- The matching reference implementation recovers the request's signer and reverts unless it is the request's from ([source](https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/932fddf69a699a9a80fd2396fd1a2ab91cdda123/contracts/metatx/ERC2771Forwarder.sol)).

## Reviewer notes

### Mechanism

verify and execute (entry points in the code: sel-verify, sel-execute) build the request's EIP-712 digest from the forward-request type hash in the code (th-forward), the request's fields and the signer's current nonce (read from storage), recover the signature and compare it with the request's from; a mismatch reverts the invalid-signer error, naming the recovered address and the from. That guard is executed live (revert-signer), with the target's trust stubbed, because a target that does not trust the relayer is refused first (the same request without the stub reverts with the untrustful-target error). The reference implementation this code matches (ref-oz) reads the same way. verify returns whether the target trusts the relayer, the deadline is not past and the signer matches. The code has no ERC-1271 path (no-1271). The chain reports the domain as name TrustedForwarder, version 1, chain id 1, verifying contract itself (domain-name); the separator in the code is that domain's, and a signature over it and the signer's nonce is accepted (valid-sig), so the digest is built off chain like any EIP-712 one. At the block the relayer holds no ether (eth-zero); the study's tables record no transaction calling it in the 90 days before the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for signers whose accounts have real code: the final ERC-1271 selector is absent from the runtime code (no-1271).
- Ruled out: a recovery in recent use: the study's trace window shows no recovery by this code, and no transaction called the address in the 90 days before the block.
- Ruled out: a proxy or an upgrade: the tool read no delegation and no proxy; the address runs its own 6,692-byte code (code-runs).
- Ruled out: the row's 28 addresses: the study groups similar relayer code into one family; only this address's code was read, and whether the others run identical code was not checked - each copy is its own row.
- Ruled out: a digest that cannot be built off chain: the code holds the separator of the domain the chain reports, and a signature over it and the signer's nonce is accepted (valid-sig); the mismatch refusal (revert-signer) names the recovered address and the from.

### Questions

- whether any signed request was ever forwarded through this address: only its full event history shows it; the study's tables record no call in the 90 days before the block.
- which targets have been set to trust this relayer: each target's own trust answer, or the relayer's event history, would show it; neither is readable with the checks here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-15: a second reading corrected the note that the code's domain separator did not match the reported domain: it does, and a signature over it is accepted (valid-sig).
