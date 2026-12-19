---
id: propserc721a-df48fad6-rotate-signer-before-migrating
format: 2
title: RSTLSS PPM's signed mint trusts one key its owner can replace
status: candidate
severity: INFORMATIONAL
justification: The signed mint stops if the signer account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  name: PropsERC721A
  label: RSTLSS PPM
  code: bytecode
  code_url: https://etherscan.io/address/0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4#code
  proxy_of: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf343ee85419fcbf388d506eb41ac68c92a2cf38d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signature verifier key with setSignatureVerifier before the signer account takes real code.
evidence_level: bytecode
checks:
- id: impl
  code: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  is: contract
  bytes: 21835
  says: the code behind the proxy is a 21,835-byte contract at the block
  for:
  - notes
- id: impl-slot
  storage: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  says: the proxy's EIP-1967 implementation slot names that code
  for:
  - notes
- id: mint-sel
  selector: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  fn: mintWithSignature(((string,uint256,uint256,uint256,uint256,uint256,bytes)[],address,address,address,bytes,uint256))
  says: the code exposes mintWithSignature, the function the real mint called
  for:
  - what
- id: setter-sel
  selector: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  fn: setSignatureVerifier(address)
  says: the code exposes setSignatureVerifier
  for:
  - notes
- id: ecrecover
  bytecode: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all gas
  for:
  - evidence-1
  - what
- id: no-1271-final
  bytecode: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x63d316836e9fe1049f6ac47bbe3c952bd58819c8'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - what
- id: signer-code
  code: '0x325f12c17f6586177b25662c32a2ac4b0dc820ae'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - evidence-3
  - what
- id: signer-slot
  storage: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  slot: '0x00000000000000000000000000000000000000000000000000000000000001a1'
  is: '0x325f12c17f6586177b25662c32a2ac4b0dc820ae'
  says: storage slot 417 of the proxy holds the stored signer
  for:
  - evidence-3
  - what
- id: signer-get
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  fn: signatureVerifier()(address)
  is: '0x325f12c17f6586177b25662c32a2ac4b0dc820ae'
  says: signatureVerifier() returns that address
  for:
  - what
- id: mint-sig-ok
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  data: '0x4ca9f09b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000070c60c84f90424f4fbe4d1115ea6b2571d23a51b00000000000000000000000070c60c84f90424f4fbe4d1115ea6b2571d23a51b00000000000000000000000070c60c84f90424f4fbe4d1115ea6b2571d23a51b00000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000672e772d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001118f178fb48000000000000000000000000000000000000000000000000000000000000098968000000000000000000000000000000000000000000000000000000000672e772d00000000000000000000000000000000000000000000000000000000009896800000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002464393366316436392d376337302d346565322d623930662d64333238373235323830363400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004192de6e51f9a11eb51a8b82ac38ec97ab96e18053f3beab34d0a56264e59a6aef7abbbf70d20b9ee0bee6c8cfeb7a020c90c725dab11cb31ff101989e80f6c5311c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419cf55e08f2c7d1183bcb1e4924426c9c54016908538c000f2c3fa632f7e679da316620d971bde4c988002cf2d8dc10ddd593e5efea2134c88ef831ce1056f2921c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70c60c84f90424f4fbe4d1115ea6b2571d23a51b'
  at: 21095248
  reverts_with: '0x356680b7'
  says: with the stored signer the real mint passes the signature check and stops at InsufficientFunds
  for:
  - what
- id: mint-sig-bad
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  data: '0x4ca9f09b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000070c60c84f90424f4fbe4d1115ea6b2571d23a51b00000000000000000000000070c60c84f90424f4fbe4d1115ea6b2571d23a51b00000000000000000000000070c60c84f90424f4fbe4d1115ea6b2571d23a51b00000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000000000000672e772d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000001118f178fb48000000000000000000000000000000000000000000000000000000000000098968000000000000000000000000000000000000000000000000000000000672e772d00000000000000000000000000000000000000000000000000000000009896800000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002464393366316436392d376337302d346565322d623930662d64333238373235323830363400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004192de6e51f9a11eb51a8b82ac38ec97ab96e18053f3beab34d0a56264e59a6aef7abbbf70d20b9ee0bee6c8cfeb7a020c90c725dab11cb31ff101989e80f6c5311c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419cf55e08f2c7d1183bcb1e4924426c9c54016908538c000f2c3fa632f7e679da316620d971bde4c988002cf2d8dc10ddd593e5efea2134c88ef831ce1056f2921c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x70c60c84f90424f4fbe4d1115ea6b2571d23a51b'
  at: 21095248
  override:
    '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000001a1': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x8baa579f'
  says: with slot 417 set to another address the same call reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  fn: owner()(address)
  is: '0x029d54f2a569bd15c148b841e24a3e7a78639511'
  says: owner() is that account
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x029d54f2a569bd15c148b841e24a3e7a78639511'
  is: 384
  says: the owner account has sent 384 transactions by the block
  for:
  - notes
- id: setter-owner
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  fn: setSignatureVerifier(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x029d54f2a569bd15c148b841e24a3e7a78639511'
  is: 0x
  says: the owner can set a new signature verifier
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  fn: setSignatureVerifier(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: any other account calling setSignatureVerifier reverts
  for:
  - action
  - what
- id: paused
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: mint-tx
  tx: '0xa5a20f8642e0d440915b1ad89bc6430957bdd43d836177bd1e17e6b58cfe1a0e'
  to: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  ok: true
  says: the signed mint at block 21,095,249 went to the proxy and succeeded
  for:
  - evidence-2
  - what
- id: admin-owner
  call: '0xf343ee85419fcbf388d506eb41ac68c92a2cf38d'
  fn: owner()(address)
  is: '0x029d54f2a569bd15c148b841e24a3e7a78639511'
  says: the proxy admin's owner() is the same account
  for:
  - notes
- id: contract-type
  call: '0xdf48fad6bef4e94aabc2d479c17b4788f5cf10d4'
  data: '0xcb2ef6f7'
  is: '0x50726f7073455243373231410000000000000000000000000000000000000000'
  says: contractType() returns PropsERC721A, the code's contract type
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-df48fad6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RSTLSS PPM transparent proxy 0xdf48fad6 (unverified 21,835-byte implementation 0x63d31683): mintWithSignature
    recovers with ECDSA and compares storage slot 417 with the stored signature verifier 0x325f12c1; the owner 0x029d54f2
    can replace it with setSignatureVerifier, and the same account owns the ProxyAdmin. Live: a real 2024 mint passes
    the signature check (replayed at block 21,095,248), the path is unused since 1 Nov 2024, and the pause flag
    does not gate the mint. PQ-17 INFORMATIONAL candidate at bytecode level: rotate the key before the signer''s
    account takes real code. Correction: what-5 now says the path is live (the lesson''s word) instead of implying
    the pause state matters. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature recovers with ecrecover and compares slot 0x1a1; the same call passes with the stored key and reverts InvalidSignature with the slot stubbed; setSignatureVerifier is owner-only."
  claims: "a7905b42da307d284d51a499b4e38dcf68ce01f1c8ba68ec5b35dd8e5f51768d"
related: []
---

## What happens

RSTLSS PPM mints NFTs from an ECDSA-signed request. It compares the recovered signer with a stored key; the owner can replace it. If the key's account takes real code, recovery fails and minting stops until the key is replaced. The signed mint is live: a real mint call passes the signature check.

## Evidence

- [The implementation's code](https://etherscan.io/address/0x63d316836e9fe1049f6ac47bbe3c952bd58819c8#code) recovers the signer with ecrecover and rejects a mismatch with InvalidSignature.
- [A signed mint](https://etherscan.io/tx/0xa5a20f8642e0d440915b1ad89bc6430957bdd43d836177bd1e17e6b58cfe1a0e) succeeded through the proxy on 1 November 2024.
- [The stored key](https://etherscan.io/address/0x325f12c17f6586177b25662c32a2ac4b0dc820ae) is an account with no code.

## Reviewer notes

### Mechanism

mintWithSignature (0x4ca9f09b) builds a digest from the recipient, two further addresses and a nonce (keccak256(abi.encodePacked(to, a1, a2, nonce)) with the Ethereum signed-message prefix; recovering it off chain from the real mint gives 0x325f12c1, the stored key), calls the ecrecover precompile with all gas (staticcall to address 1) and requires the recovered address to equal storage slot 0x1a1. On a mismatch it reverts with InvalidSignature (0x8baa579f); with the stored key the same call passes the signature check and reverts later at the payment check with InsufficientFunds (0x356680b7). signatureVerifier() (0xfde919f6) reads slot 0x1a1. setSignatureVerifier(address) (0xe08a6605) is owner-gated and writes slot 0x1a1. owner() is 0x029d54f2, an EOA with nonce 384 at the block; the proxy admin 0xf343ee85 is a ProxyAdmin whose owner() is the same account. The code has neither ERC-1271 selector, so a signer with real code is never asked for its own signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 fallback: 0x1626ba7e and 0x20c13b0b are absent from the implementation, and the only signature check is the ecrecover staticcall.
- Ruled out: The key is set and the path is not closed: slot 0x1a1 holds 0x325f12c1 and the getter returns it. The pause flag does not gate the mint; the path is open but unused since 1 November 2024 (the explorer's 500 most recent calls to the proxy hold no later signed mint).
- Ruled out: The proxy is in use: a signed mint at block 21,095,249 succeeded.
- Ruled out: A direct path for the same act: the other mint entry point, mintTo (0x44ac1498), rejects an unapproved relay with Invalid Relay and also takes a signature; no unsigned mint is exposed.
- Ruled out: The implementation's own address was removed from the registry as never initialized; this card is about the proxy in use, whose storage holds the key and the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
