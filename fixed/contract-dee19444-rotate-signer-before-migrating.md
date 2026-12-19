---
id: contract-dee19444-rotate-signer-before-migrating
format: 2
title: Mint and sale signatures stop if the signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Mints and sales need the stored signer's signature; they stop if that key takes real code; the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  code: bytecode
  code_url: https://etherscan.io/address/0xdee19444440358a4a459b6d1cb89ad508cdf298d#code
  proxy_of: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd3372657d5a897052c57a25d085f2328d4a6c10b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with the owner-only setter (0xd555b80d) before moving the signer's account to
  real code.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000082c39610e56224fd7085cb25d4ac2ecdbd938114'
  says: the proxy's EIP-1967 implementation slot names 0x82c39610…8114
  for:
  - notes
- id: proxy-code
  code: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  is: contract
  bytes: 12525
  says: the proxy holds 12,525 bytes of runtime code
  for:
  - notes
- id: proxy-delegatecall
  bytecode: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  has: 7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc543660008037600080366000845af43d6000803e8060008114610145573d6000f35b600080fd
  says: the proxy's fallback loads the implementation slot and delegatecalls to it
  for:
  - notes
- id: impl-code
  code: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  is: contract
  bytes: 17386
  says: the implementation holds 17,386 bytes of runtime code
  for:
  - notes
- id: ecrecover
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 600060018288888860405160008152602001604052604051611c6994939291906134bc565b6020604051602081039080840390855afa
  says: the ECDSA helper calls ecrecover with all remaining gas
  for:
  - evidence-1
  - what
- id: eth-prefix
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the helper applies the Ethereum signed-message prefix before recovery
  for:
  - evidence-1
  - what
- id: compare-slot4
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the code loads slot 4 and compares it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: mint-selector
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 63cd3974e3
  says: the implementation's dispatch has selector 0xcd3974e3 (mint)
  for:
  - what
- id: sale-selector
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 63ed26d480
  says: the implementation's dispatch has selector 0xed26d480 (sale)
  for:
  - what
- id: transfer-single
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 7fc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62
  says: the code logs the ERC-1155 TransferSingle event
  for:
  - what
- id: setter-selector
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 63d555b80d
  says: the implementation's dispatch has selector 0xd555b80d (setter)
  for:
  - evidence-2
- id: signer-slot
  storage: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  slot: '0x4'
  is: '0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b'
  says: slot 4 holds the signer 0xd337…6c10b at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  slot: '0x3'
  is: '0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b'
  says: slot 3 holds the owner 0xd337…6c10b at the block
  for:
  - evidence-2
- id: owner
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  fn: owner()(address)
  is: '0xd3372657d5a897052c57a25d085f2328d4a6c10b'
  says: owner() returns 0xd337…6c10b
  for:
  - action
  - evidence-2
  - what
- id: paused
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  fn: paused()(bool)
  is: false
  says: paused() is false at the block
  for:
  - notes
- id: admin
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  fn: admin()(address)
  is: '0xd3372657d5a897052c57a25d085f2328d4a6c10b'
  says: admin() returns 0xd337…6c10b
  for:
  - notes
- id: supports-erc1155
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0xd9b67a26'
  is: true
  says: the proxy reports the ERC-1155 interface
  for:
  - what
- id: signer-code
  code: '0xd3372657d5a897052c57a25d085f2328d4a6c10b'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xd3372657d5a897052c57a25d085f2328d4a6c10b'
  is: 3
  says: the signer and owner account has sent 3 transactions
  for:
  - notes
- id: setter-owner
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  data: '0xd555b80d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xd3372657d5a897052c57a25d085f2328d4a6c10b'
  is: 0x
  says: the owner can call the signer setter 0xd555b80d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  data: '0xd555b80d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the signer setter reverts for any other caller
  for:
  - action
  - evidence-2
  - what
- id: setter-store
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 80600460006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: the setter writes its argument into slot 4
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-ok
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  data: '0xcd3974e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d200adaac931831bd660bc36c919055105e5d0d91e75712fee67787bed925d7a000000000000000000000000000000000000000000000000000000000000001b9515d214b783a9feaa3d4ca1a78b7b43cd384036ac31f0797c44d5f8ba6904c308960fdadcb51ec649943c89c402801195823e00b1684dbce01e4458fcf43513'
  from: '0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  override:
    '0xdee19444440358a4a459b6d1cb89ad508cdf298d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  is: 0x
  says: a mint signed by the key in slot 4 succeeds when slot 4 is set to that key
  for:
  - evidence-3
  - what
- id: mint-bad
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  data: '0xcd3974e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d200adaac931831bd660bc36c919055105e5d0d91e75712fee67787bed925d7a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  override:
    '0xdee19444440358a4a459b6d1cb89ad508cdf298d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  reverts: true
  says: the same mint with an invalid signature reverts
  for:
  - evidence-3
- id: mint-wrong
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  data: '0xcd3974e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007093f66f7c43e9233b5dee025665ff3329bdcf5bda7fddd92688e96a2451ac86000000000000000000000000000000000000000000000000000000000000001bce12e71c79fba35a9b29d2e6a3553d80db14ed20c6451fb3b5b9b72bcd053a326def5b1a9b84b4b0ab87d3d72f86c0a5e8087bb16b5608287ebd421f7b08bff2'
  from: '0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  reverts: true
  says: a mint signed by another key reverts against the real signer in slot 4
  for:
  - evidence-3
- id: sale-ok
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  data: '0xed26d4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007bcaa91285d26acdcfc91df4072de801bdc53498770776f39868519620586cf66000000000000000000000000000000000000000000000000000000000000001b524a917700bbfaf5fc6969a9cc6371a7677f7b7b86b2414ac4c69d012fb1d2403057c95e2b6993affb4e3ce2b7c0141b408e114eef8536b02f873c8c3d815748'
  from: '0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  override:
    '0xdee19444440358a4a459b6d1cb89ad508cdf298d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
        '0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb517ed00febedc60d5c13cb4125ceb8fc0b2f1a7dd995a963acfbb3623a05950': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a sale signed by the key in slot 4 succeeds when slot 4 is set to that key
  for:
  - what
- id: sale-bad
  call: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  data: '0xed26d4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007bcaa91285d26acdcfc91df4072de801bdc53498770776f39868519620586cf66000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  override:
    '0xdee19444440358a4a459b6d1cb89ad508cdf298d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
        '0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb517ed00febedc60d5c13cb4125ceb8fc0b2f1a7dd995a963acfbb3623a05950': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same sale with an invalid signature reverts
  for:
  - notes
- id: sale-wrong
  call: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  data: '0xed26d4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007164ac55903c5add67a7dcf1c74875f2f021bfb400b574a1693b27de0af5c8ed6000000000000000000000000000000000000000000000000000000000000001b1149c9cd2d437c3642b1c6fa66ae4fc0b15810888611b2f0b1fe19b65498eab105985e2a37ffe8f5e02479c069b16d4a3e8f8600ea10ec2530ad43328de51067'
  from: '0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0'
  override:
    '0x82c39610e56224fd7085cb25d4ac2ecdbd938114':
      stateDiff:
        '0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: hash not verify
  says: a sale signed by another key stops at the signature check against the real signer
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-3
- id: no-1271-legacy
  bytecode: '0x82c39610e56224fd7085cb25d4ac2ecdbd938114'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: proxy-no-mint
  bytecode: '0xdee19444440358a4a459b6d1cb89ad508cdf298d'
  has: 63cd3974e3
  absent: true
  says: the proxy's own dispatch has no mint selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dee19444-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy 0xdee19444 (12,525 bytes unverified, EIP-1967 implementation 0x82c39610e56224fd7085cb25d4ac2ecdbd938114,
    admin 0xd3372657d5a897052c57a25d085f2328d4a6c10b): in the implementation slot 3 is owner and slot 4 signer,
    both 0xd3372657d5a897052c57a25d085f2328d4a6c10b (EOA, no code, nonce 3); mint (0xcd3974e3) and sale (0xed26d480)
    recover an eth-prefixed digest with ecrecover (all gas) and compare with slot 4; override probes: a mint signed
    by another key succeeds when slot 4 is set to it and reverts against the real signer; owner-only setter 0xd555b80d
    writes slot 4, succeeds from owner, reverts from another caller; no ERC-1271; paused false; 0 ETH. Candidate
    (bytecode evidence); PQ-17 migration notice INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the 12,525-byte proxy delegates via the EIP-1967 slot to unverified implementation 0x82c39610 (17,386 bytes). In the implementation, slot 3 is owner and slot 4 signer, both 0xd3372657d5a897052c57a25d085f2328d4a6c10b (EOA, no code, nonce 3); mint (0xcd3974e3) and sale (0xed26d480) each recover an eth-prefixed digest with ecrecover forwarding all gas and compare with slot 4; override probes: a mint signed by a different key succeeds when slot 4 is set to it and reverts against the real signer; the owner-only setter 0xd555b80d writes slot 4, succeeds from the owner and reverts from another caller; no ERC-1271 selectors; paused() false; 0 ETH. PQ-17 migration notice INFORMATIONAL fits; candidate status is right (bytecode evidence); no other finding for this address."
  claims: "74a4686c8560392d6129586cf214e7906db2d98473001333c8cccf66539be762"
related: []
---

## What happens

The contract mints ERC-1155 tokens and transfers them in a second function; both require an ECDSA signature recovering to the signer key it stores. If the signer's account takes real code, recovery returns nothing and both stop; the owner can replace it first; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation](https://etherscan.io/address/0x82c39610e56224fd7085cb25d4ac2ecdbd938114#code) calls ecrecover with all gas and compares the recovered address with the signer stored in slot 4.
- The [proxy](https://etherscan.io/address/0xdee19444440358a4a459b6d1cb89ad508cdf298d#code) stores signer and owner [0xd337…6c10b](https://etherscan.io/address/0xd3372657d5a897052c57a25d085f2328d4a6c10b) in slots 4 and 3; the owner-only setter 0xd555b80d writes slot 4.
- A mint signed by a different key succeeds when slot 4 is set to that key and reverts against the real signer; [the code](https://etherscan.io/address/0x82c39610e56224fd7085cb25d4ac2ecdbd938114#code) has no ERC-1271 selector.

## Reviewer notes

### Mechanism

No verified source. The address is an EIP-1967 proxy: its fallback loads the implementation slot and delegatecalls 0x82c39610…8114 (17,386 bytes). In the implementation, slot 3 is the owner and slot 4 the signer, both 0xd337…6c10b at the block. Selector 0xcd3974e3 (mint) reads slot 4, requires isApprovedForAll(signer, arg2) or arg2 == signer, checks keccak256(abi.encode(arg1..arg5)) == arg6, then calls the ECDSA helper at 0x1bdc: it applies the Ethereum signed-message prefix to arg6, calls ecrecover with all gas (STATICCALL to 0x01) and compares the recovered address with slot 4; a mismatch reverts "hash not verified". Selector 0xed26d480 (sale) runs the same helper after checking keccak256(abi.encode(arg1..arg7)) == arg8 and that slot 5 marks the token minted. Selector 0xd555b80d is owner-gated and writes its argument into slot 4 (bytecode 0x0e5f-0x0e9f). Neither ERC-1271 selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; the recovered address is compared only with slot 4.
- Ruled out: a closed path: paused() is false, the owner and signer slots are set, and a mint with a valid signature and slot 4 overridden to the signing key succeeds.
- Ruled out: a direct unsigned path to the same effect: the mint function checks the signature before minting, and the proxy's own dispatch has no mint selector.
- Ruled out: a fixed gas cap on the recovery: the precompile call forwards all remaining gas (GAS then STATICCALL), so this is not a fixed-gas failure.
- Ruled out: this address unused: it is the proxy the implementation runs behind; the implementation 0x82c39610…8114 is not used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
